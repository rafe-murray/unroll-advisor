//===- UnrollAdvisor.cpp - Passes for the throughput-model unroll advisor -===//
//
// Three passes, driven by the Python package in ../unroll_advisor:
//
//   unroll-advisor-tag    Give every innermost loop a stable ID by adding
//                         !{!"unroll-advisor.id", i32 N} to its loop metadata.
//                         Run once on frontend output; the IDs then travel with
//                         the IR through every variant, so they never need to
//                         be recomputed. Writes the loop list to
//                         -unroll-advisor-list.
//   unroll-advisor-apply  (Function pass.) Set llvm.loop.unroll.count on tagged
//                         loops, either from -unroll-advisor-decisions (lines
//                         "<id> <U>") or to -unroll-advisor-all=U for every
//                         tagged loop. The driver splices it into the -O3
//                         pipeline right before loop-unroll: earlier, the
//                         metadata would also change the vectorizer's
//                         interleave count, and the full unroller's choices.
//   unroll-advisor-retag  (Function pass.) Run right after loop-unroll. When a
//                         constant trip count is not a multiple of U, the
//                         unroller moves the exit into the unrolled body and
//                         rebuilds the loop ID from scratch, dropping the tag.
//                         The header survives, so apply records each tagged
//                         header and this pass puts the tag back.
//   unroll-advisor-mark   Run after the -O3 pipeline. Rename the blocks of each
//                         surviving tagged loop to ua<id>_<instance>_<n> (n = 0
//                         is the header) so llc's verbose assembly shows them,
//                         and write a JSON report of the instances to
//                         -unroll-advisor-report. A source loop can have several
//                         instances (vector body, vector epilogue, scalar
//                         remainder, inlined copies).
//
//===----------------------------------------------------------------------===//

#include "llvm/ADT/DenseMap.h"
#include "llvm/Analysis/BlockFrequencyInfo.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/IR/DebugInfoMetadata.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/IR/ValueHandle.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Plugins/PassPlugin.h"
#include "llvm/Support/CommandLine.h"
#include "llvm/Support/FormatVariadic.h"
#include "llvm/Support/JSON.h"
#include "llvm/Support/LineIterator.h"
#include "llvm/Support/MemoryBuffer.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/LoopUtils.h"

using namespace llvm;

static cl::opt<std::string>
    ListFile("unroll-advisor-list",
             cl::desc("unroll-advisor-tag: write tagged loops as JSON here"));
static cl::opt<std::string> DecisionsFile(
    "unroll-advisor-decisions",
    cl::desc("unroll-advisor-apply: file of '<id> <U>' lines"));
static cl::opt<unsigned>
    AllCount("unroll-advisor-all", cl::init(0),
             cl::desc("unroll-advisor-apply: set every tagged loop to this U"));
static cl::opt<std::string> ReportFile(
    "unroll-advisor-report",
    cl::desc("unroll-advisor-mark: write loop instances as JSON here"));

static constexpr const char *IDKey = "unroll-advisor.id";

static std::optional<int> getAdvisorID(const Loop *L) {
  return getOptionalIntLoopAttribute(L, IDKey);
}

static void writeJSON(StringRef Path, json::Array Arr) {
  if (Path.empty())
    return;
  std::error_code EC;
  raw_fd_ostream OS(Path, EC);
  if (EC)
    report_fatal_error(Twine("unroll-advisor: cannot write ") + Path + ": " +
                       EC.message());
  OS << formatv("{0:2}", json::Value(std::move(Arr))) << "\n";
}

static json::Value locationOf(const Loop *L) {
  DebugLoc DL = L->getStartLoc();
  if (!DL)
    return nullptr;
  return json::Object{{"file", DL->getFilename()}, {"line", DL.getLine()}};
}

namespace {

// Headers of the tagged loops in the function being optimized, recorded by
// apply and consumed by retag; the two run back to back in one function
// pipeline. WeakVH goes null if the unroller deletes a header.
static SmallVector<std::pair<WeakVH, int>> TaggedHeaders;

struct TagPass : PassInfoMixin<TagPass> {
  PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {
    auto &FAM =
        MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();
    json::Array Loops;
    int NextID = 0;
    for (Function &F : M) {
      if (F.isDeclaration())
        continue;
      auto &LI = FAM.getResult<LoopAnalysis>(F);
      for (Loop *L : LI.getLoopsInPreorder()) {
        if (!L->isInnermost())
          continue;
        int ID = NextID++;
        addStringMetadataToLoop(L, IDKey, ID);
        Loops.push_back(json::Object{{"id", ID},
                                     {"function", F.getName().str()},
                                     {"loc", locationOf(L)},
                                     {"blocks", L->getNumBlocks()}});
      }
    }
    writeJSON(ListFile, std::move(Loops));
    // Only loop metadata changed; the CFG and every analysis are intact.
    return PreservedAnalyses::all();
  }
};

struct ApplyPass : PassInfoMixin<ApplyPass> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    static const DenseMap<int, unsigned> Decisions = readDecisions();
    TaggedHeaders.clear();
    for (Loop *L : FAM.getResult<LoopAnalysis>(F).getLoopsInPreorder()) {
      std::optional<int> ID = getAdvisorID(L);
      if (!ID)
        continue;
      TaggedHeaders.emplace_back(L->getHeader(), *ID);
      unsigned U = AllCount;
      if (auto It = Decisions.find(*ID); It != Decisions.end())
        U = It->second;
      // LoopUnrollPass reads a count of 1 as "do not unroll".
      if (U != 0)
        addStringMetadataToLoop(L, "llvm.loop.unroll.count", U);
    }
    return PreservedAnalyses::all();
  }

  static DenseMap<int, unsigned> readDecisions() {
    DenseMap<int, unsigned> Decisions;
    if (DecisionsFile.empty())
      return Decisions;
    auto Buf = MemoryBuffer::getFile(DecisionsFile);
    if (!Buf)
      report_fatal_error(Twine("unroll-advisor: cannot read ") +
                         DecisionsFile + ": " + Buf.getError().message());
    for (line_iterator I(**Buf, /*SkipBlanks=*/true, '#'); !I.is_at_end();
         ++I) {
      auto [IDStr, UStr] = I->trim().split(' ');
      int ID;
      unsigned U;
      if (IDStr.getAsInteger(10, ID) || UStr.trim().getAsInteger(10, U))
        report_fatal_error(Twine("unroll-advisor: bad decision line: ") + *I);
      Decisions[ID] = U;
    }
    return Decisions;
  }
};

struct RetagPass : PassInfoMixin<RetagPass> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    DenseMap<const Value *, int> IDOfHeader;
    for (auto &[Header, ID] : TaggedHeaders)
      if (Header)
        IDOfHeader[Header] = ID;
    TaggedHeaders.clear();
    for (Loop *L : FAM.getResult<LoopAnalysis>(F).getLoopsInPreorder())
      if (auto It = IDOfHeader.find(L->getHeader());
          It != IDOfHeader.end() && !getAdvisorID(L))
        addStringMetadataToLoop(L, IDKey, It->second);
    return PreservedAnalyses::all();
  }
};

struct MarkPass : PassInfoMixin<MarkPass> {
  PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {
    auto &FAM =
        MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();
    json::Array Instances;
    DenseMap<int, unsigned> NextInstance;
    for (Function &F : M) {
      if (F.isDeclaration())
        continue;
      auto &LI = FAM.getResult<LoopAnalysis>(F);
      auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
      auto &BFI = FAM.getResult<BlockFrequencyAnalysis>(F);
      for (Loop *L : LI.getLoopsInPreorder()) {
        std::optional<int> ID = getAdvisorID(L);
        if (!ID)
          continue;
        unsigned K = NextInstance[*ID]++;
        Instances.push_back(describe(*ID, K, F, L, SE, BFI));
        // Rename after describe() so the report keeps the original names.
        L->getHeader()->setName(formatv("ua{0}_{1}_0", *ID, K));
        unsigned N = 1;
        for (BasicBlock *BB : L->blocks())
          if (BB != L->getHeader())
            BB->setName(formatv("ua{0}_{1}_{2}", *ID, K, N++));
      }
    }
    writeJSON(ReportFile, std::move(Instances));
    return PreservedAnalyses::all();
  }

  static json::Object describe(int ID, unsigned K, Function &F, Loop *L,
                               ScalarEvolution &SE, BlockFrequencyInfo &BFI) {
    unsigned Insts = 0;
    bool VectorOps = false;
    for (BasicBlock *BB : L->blocks())
      for (Instruction &I : *BB) {
        ++Insts;
        VectorOps |= I.getType()->isVectorTy();
      }
    std::optional<int> CountLeft =
        getOptionalIntLoopAttribute(L, "llvm.loop.unroll.count");
    json::Object O{
        {"id", ID},
        {"instance", K},
        {"function", F.getName().str()},
        {"header", L->getHeader()->getName().str()},
        {"loc", locationOf(L)},
        {"blocks", L->getNumBlocks()},
        {"ir_insts", Insts},
        {"vector_ops", VectorOps},
        {"vectorized",
         findOptionMDForLoop(L, "llvm.loop.isvectorized") != nullptr},
        // The unroller swaps llvm.loop.unroll.count for .disable once it has
        // unrolled a loop, so a count still present means it was not applied.
        {"unroll_count_left", CountLeft ? json::Value(*CountLeft) : nullptr},
        {"unroll_disabled",
         findOptionMDForLoop(L, "llvm.loop.unroll.disable") != nullptr},
        {"trip_count", SE.getSmallConstantTripCount(L)},
        // Static estimate, relative to the function entry.
        {"header_freq", double(BFI.getBlockFreq(L->getHeader()).getFrequency()) /
                            double(BFI.getEntryFreq().getFrequency())},
    };
    return O;
  }
};

} // namespace

extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "UnrollAdvisor", "0.1", [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, ModulePassManager &MPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "unroll-advisor-tag")
                    MPM.addPass(TagPass());
                  else if (Name == "unroll-advisor-mark")
                    MPM.addPass(MarkPass());
                  else
                    return false;
                  return true;
                });
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "unroll-advisor-apply")
                    FPM.addPass(ApplyPass());
                  else if (Name == "unroll-advisor-retag")
                    FPM.addPass(RetagPass());
                  else
                    return false;
                  return true;
                });
          }};
}
