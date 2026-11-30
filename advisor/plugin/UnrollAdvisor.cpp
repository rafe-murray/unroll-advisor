//===- UnrollAdvisor.cpp - Passes for the throughput-model unroll advisor -===//
//
// Passes driven by the Python package in ../unroll_advisor. After
// vectorization a source loop can have several instances: the main vector
// body, a vector epilogue and a scalar remainder (and inlined copies). The
// advisor's U applies to the main instance only; the others keep -O3's
// choices.
//
//   unroll-advisor-tag    Give every innermost loop a stable ID by adding
//                         !{!"unroll-advisor.id", i32 N} to its loop metadata.
//                         Run once on frontend output; the IDs then travel with
//                         the IR through every variant, so they never need to
//                         be recomputed. Writes the loop list to
//                         -unroll-advisor-list.
//   unroll-advisor-trip   (Function pass.) Run right before loop-vectorize.
//                         Record each tagged loop's constant trip count and
//                         induction step, which the vectorizer copies to every
//                         instance, so the driver can split the trip count
//                         between them.
//   unroll-advisor-apply  (Function pass.) Run right before loop-unroll.
//                         Classify each tagged loop's instances (main: the
//                         largest induction step; the rest are epilogues or
//                         remainders) and set llvm.loop.unroll.count on the
//                         main ones, from -unroll-advisor-decisions (lines
//                         "<id> <U>") or -unroll-advisor-all=U. Earlier in the
//                         pipeline the metadata would also change the
//                         vectorizer's interleave count and the full unroller.
//   unroll-advisor-retag  (Function pass.) Run right after loop-unroll. Label
//                         each instance with its role and the factor it was
//                         actually unrolled by (its induction step after
//                         unrolling over its step before), and record the
//                         instances that were fully unrolled. When a constant
//                         trip count is not a multiple of U, the unroller moves
//                         the exit into the unrolled body and rebuilds the loop
//                         ID from scratch, dropping every attribute; the header
//                         survives, so this pass restores them from it.
//   unroll-advisor-mark   Run after the -O3 pipeline. Rename the blocks of each
//                         surviving tagged loop to ua<id>_<instance>_<n> (n = 0
//                         is the header) so llc's verbose assembly shows them,
//                         and write a JSON report of the instances, plus the
//                         fully unrolled ones, to -unroll-advisor-report.
//
//===----------------------------------------------------------------------===//

#include "llvm/ADT/DenseMap.h"
#include "llvm/Analysis/BlockFrequencyInfo.h"
#include "llvm/Analysis/LoopInfo.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/Analysis/ScalarEvolutionExpressions.h"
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
static constexpr const char *TripKey = "unroll-advisor.trip";
static constexpr const char *StepKey = "unroll-advisor.orig-step";
static constexpr const char *RoleKey = "unroll-advisor.role";
static constexpr const char *PreStepKey = "unroll-advisor.pre-step";
static constexpr const char *FactorKey = "unroll-advisor.factor";

enum Role : unsigned { Main, VectorEpilogue, ScalarRemainder, UnrollRemainder };
static const char *roleName(unsigned R) {
  static const char *Names[] = {"main", "vector-epilogue", "scalar-remainder",
                                "unroll-remainder"};
  return R <= UnrollRemainder ? Names[R] : "?";
}

static std::optional<int> getAdvisorID(const Loop *L) {
  return getOptionalIntLoopAttribute(L, IDKey);
}

static json::Value optionalAttr(const Loop *L, StringRef Key) {
  std::optional<int> V = getOptionalIntLoopAttribute(L, Key);
  return V ? json::Value(*V) : nullptr;
}

// Constant step of an affine induction PHI of L, or 0.
static int64_t ivStep(const Value *IV, const Loop *L, ScalarEvolution &SE) {
  if (!IV || !SE.isSCEVable(IV->getType()))
    return 0;
  auto *AR = dyn_cast<SCEVAddRecExpr>(SE.getSCEV(const_cast<Value *>(IV)));
  if (!AR || AR->getLoop() != L || !AR->isAffine())
    return 0;
  auto *C = dyn_cast<SCEVConstant>(AR->getStepRecurrence(SE));
  return C ? C->getAPInt().getSExtValue() : 0;
}

// The induction variable that counts L's iterations: the one in the latch
// compare if there is one (after unrolling with the exit moved into the body
// there is not), else the first integer header PHI with a constant step.
static PHINode *findIV(const Loop *L, ScalarEvolution &SE) {
  if (PHINode *IV = L->getInductionVariable(SE))
    return IV;
  for (PHINode &P : L->getHeader()->phis())
    if (P.getType()->isIntegerTy() && ivStep(&P, L, SE))
      return &P;
  return nullptr;
}

static bool hasVectorOps(const Loop *L) {
  for (BasicBlock *BB : L->blocks())
    for (Instruction &I : *BB)
      if (I.getType()->isVectorTy())
        return true;
  return false;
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

// The tagged loops of the function being optimized, recorded by apply and
// consumed by retag; the two run around loop-unroll in one function pipeline.
// WeakVH goes null if the unroller deletes the value.
struct Instance {
  WeakVH Header, IV;
  int ID;
  Role R;
  int64_t PreStep;          // induction step before unrolling, 0 if unknown
  std::optional<int> Trip;  // from unroll-advisor-trip
  std::optional<int> OrigStep;
};
static SmallVector<Instance> Recorded;
// Instances that retag found fully unrolled, reported by mark.
static json::Array FullyUnrolled;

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

struct TripPass : PassInfoMixin<TripPass> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
    for (Loop *L : FAM.getResult<LoopAnalysis>(F).getLoopsInPreorder()) {
      if (!getAdvisorID(L))
        continue;
      addStringMetadataToLoop(L, TripKey, SE.getSmallConstantTripCount(L));
      int64_t Step = ivStep(findIV(L, SE), L, SE);
      addStringMetadataToLoop(L, StepKey, unsigned(Step < 0 ? -Step : Step));
    }
    return PreservedAnalyses::all();
  }
};

struct ApplyPass : PassInfoMixin<ApplyPass> {
  PreservedAnalyses run(Function &F, FunctionAnalysisManager &FAM) {
    static const DenseMap<int, unsigned> Decisions = readDecisions();
    auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
    Recorded.clear();
    // Main instances have the largest |step| (the vector body covers VF x IC
    // iterations per trip), ties going to the one with vector ops.
    DenseMap<int, std::pair<int64_t, bool>> Best;
    SmallVector<std::pair<Loop *, bool>> Loops;
    for (Loop *L : FAM.getResult<LoopAnalysis>(F).getLoopsInPreorder()) {
      std::optional<int> ID = getAdvisorID(L);
      if (!ID)
        continue;
      PHINode *IV = findIV(L, SE);
      int64_t Step = ivStep(IV, L, SE);
      bool Vec = hasVectorOps(L);
      Recorded.push_back({L->getHeader(), IV, *ID, Main, Step,
                          getOptionalIntLoopAttribute(L, TripKey),
                          getOptionalIntLoopAttribute(L, StepKey)});
      Loops.push_back({L, Vec});
      std::pair<int64_t, bool> Key{Step < 0 ? -Step : Step, Vec};
      auto [It, New] = Best.try_emplace(*ID, Key);
      if (!New && Key > It->second)
        It->second = Key;
    }
    for (auto [I, LV] : enumerate(Loops)) {
      auto [L, Vec] = LV;
      Instance &Inst = Recorded[I];
      std::pair<int64_t, bool> Key{Inst.PreStep < 0 ? -Inst.PreStep : Inst.PreStep, Vec};
      if (Key != Best[Inst.ID]) {
        Inst.R = Vec ? VectorEpilogue : ScalarRemainder;
        continue;
      }
      unsigned U = AllCount;
      if (auto It = Decisions.find(Inst.ID); It != Decisions.end())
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
    auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
    DenseMap<const Value *, const Instance *> ByHeader;
    for (const Instance &Inst : Recorded)
      if (Inst.Header)
        ByHeader[Inst.Header] = &Inst;
    SmallPtrSet<const Instance *, 8> StillLoops;
    for (Loop *L : FAM.getResult<LoopAnalysis>(F).getLoopsInPreorder()) {
      auto It = ByHeader.find(L->getHeader());
      if (It == ByHeader.end()) {
        // A loop the unroller made, e.g. a runtime remainder of a main body.
        if (getAdvisorID(L))
          addStringMetadataToLoop(L, RoleKey, UnrollRemainder);
        continue;
      }
      const Instance &Inst = *It->second;
      StillLoops.insert(&Inst);
      addStringMetadataToLoop(L, IDKey, Inst.ID);
      addStringMetadataToLoop(L, RoleKey, Inst.R);
      if (Inst.Trip)
        addStringMetadataToLoop(L, TripKey, *Inst.Trip);
      if (Inst.OrigStep)
        addStringMetadataToLoop(L, StepKey, *Inst.OrigStep);
      int64_t Post = ivStep(Inst.IV, L, SE);
      if (Inst.PreStep)
        addStringMetadataToLoop(L, PreStepKey,
                                unsigned(Inst.PreStep < 0 ? -Inst.PreStep : Inst.PreStep));
      if (Inst.PreStep && Post && Post % Inst.PreStep == 0)
        addStringMetadataToLoop(L, FactorKey, unsigned(Post / Inst.PreStep));
    }
    for (const Instance &Inst : Recorded)
      if (!StillLoops.contains(&Inst))
        FullyUnrolled.push_back(json::Object{
            {"id", Inst.ID},
            {"instance", nullptr},
            {"function", F.getName().str()},
            {"role", roleName(Inst.R)},
            {"fully_unrolled", true},
            {"trip", Inst.Trip ? json::Value(*Inst.Trip) : nullptr},
            {"orig_step", Inst.OrigStep ? json::Value(*Inst.OrigStep) : nullptr},
            {"pre_step", Inst.PreStep < 0 ? -Inst.PreStep : Inst.PreStep},
        });
    Recorded.clear();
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
    for (json::Value &V : FullyUnrolled)
      Instances.push_back(std::move(V));
    FullyUnrolled.clear();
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
        {"role", [&]() -> json::Value {
           std::optional<int> R = getOptionalIntLoopAttribute(L, RoleKey);
           return R ? json::Value(roleName(*R)) : nullptr;
         }()},
        {"fully_unrolled", false},
        // The source loop's constant trip count and step, before vectorizing;
        // this instance's step before unrolling (iterations per trip) and the
        // factor it was unrolled by.
        {"trip", optionalAttr(L, TripKey)},
        {"orig_step", optionalAttr(L, StepKey)},
        {"pre_step", optionalAttr(L, PreStepKey)},
        {"factor", optionalAttr(L, FactorKey)},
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
                  if (Name == "unroll-advisor-trip")
                    FPM.addPass(TripPass());
                  else if (Name == "unroll-advisor-apply")
                    FPM.addPass(ApplyPass());
                  else if (Name == "unroll-advisor-retag")
                    FPM.addPass(RetagPass());
                  else
                    return false;
                  return true;
                });
          }};
}
