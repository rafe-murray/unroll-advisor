# Unroll advisor

The week-9 milestone of `../proposal.md`: plugin, variant generation, block
extraction and the `llvm-mca` and Ithemal advisors, end to end.

## How it works

1. **Frontend.** `clang -O3 -march=cascadelake -gline-tables-only` with
   `-disable-llvm-passes` emits IR for the advised sources, which are linked
   into one module. Support code such as `polybench.c` is compiled separately
   with plain `clang -O3`.
2. **Tag** (`unroll-advisor-tag`). Every innermost loop gets
   `!{!"unroll-advisor.id", i32 N}` in its loop metadata. The ID stays with the
   IR through every later variant, so it never has to be recomputed. The tag
   survives vectorization: the vector body, the vector epilogue and the scalar
   remainder all carry it, as *instances* of one loop.
3. **Variants.** `opt` runs the `-O3` pipeline (from `-print-pipeline-passes`)
   with `unroll-advisor-apply` spliced in right before `loop-unroll`. That pass
   sets `llvm.loop.unroll.count = U`. With no decisions, the output is
   bit-identical to `default<O3>`. The splice point matters: `LoopVectorize`
   drops interleaving on loops that already carry unroll metadata, so setting
   the count at the start of the pipeline would change the vectorizer as well
   as the unroller. `unroll-advisor-retag` runs right after `loop-unroll`:
   when a constant trip count is not a multiple of U, the unroller moves the
   exit into the unrolled body and rebuilds the loop ID from scratch, dropping
   the tag, so retag restores it from the loop header that apply recorded.
   One variant is compiled per U, with every loop set to that
   U. The models are block-local, so a loop's body does not depend on the
   other loops' factors.
4. **Mark** (`unroll-advisor-mark`). This pass runs at the end of `opt`. It
   renames each instance's blocks `ua<id>_<instance>_<n>` and writes
   `report.json`, which records which instance is vectorized, its IR size, and
   whether U was applied. The unroller replaces `unroll.count` with
   `unroll.disable` when it acts.
5. **Extract** (`asmblocks.py`). `llc`'s verbose assembly prints each machine
   block's IR name and the MachineLoopInfo nesting. The loop body is the
   innermost machine loop whose header is `ua<id>_<k>_0`. Two cross-checks are
   reported for each body:
   - `names_ok`: no block in the body comes from another IR loop.
   - `loc_ok`: the body's `.loc` lines span the loop's source line.

   The instance used for scoring is the main vector body (the largest vector
   instance), otherwise the scalar loop.
6. **Score.** Each body is scored as a BHive-style block, steady-state cycles
   per iteration, and normalized per original iteration as `T(B_U)/U`.
   `llvm-mca -mcpu=cascadelake` uses the slope between 100 and 600 iterations,
   so pipeline fill does not favour large U.
7. **Decide.** `U* = argmin T(B_U)/U + λ·bytes(B_U)`. Scores are rounded to
   0.01 cycles, so ties go to the smaller U. The result is written as
   `decisions-<model>.txt`, one `<loop id> <U>` line per loop.
8. **Build.** The same pipeline runs with the decisions file. `llc` and the
   link step follow, and `.text` size and compile times are reported.

## Build the plugin

```sh
cmake -S plugin -B plugin/build -G Ninja -DLLVM_DIR=<llvm>/lib/cmake/llvm -DCMAKE_BUILD_TYPE=Release
ninja -C plugin/build        # -> plugin/build/UnrollAdvisor.so
```

Tested locally against Homebrew LLVM 23.1.1, and on the UBC SSH server against
the LLVM 23.1.4 release archive. There, build with the system `g++` (cmake's
default): the release `clang++` picks GCC 14's install directory, which has no
`libstdc++`. The plugin then loads into the release `opt` as is; if
`opt -load-pass-plugin` ever fails with undefined LLVM symbols, reconfigure
with `-DUA_LINK_LLVM_DYLIB=ON`.

## Run

From this directory, with `LLVM_BIN` set to the LLVM `bin/` (or `opt` on `PATH`):

```sh
# PolyBench on the server: sweep U in {1,2,4,8,16}, decide with llvm-mca, build.
python3 -m unroll_advisor run --polybench /tmp/rmurra04/polybench-c-4.2.1-beta \
    --kernel gemm -o out/gemm -e out/gemm/gemm_mca
python3 -m unroll_advisor build out/gemm -e out/gemm/gemm_o3   # driver's own -O3

# The same steps one at a time; any C sources work.
python3 -m unroll_advisor sweep --src tests/loops.c -o out/loops
python3 -m unroll_advisor decide out/loops --model mca --lambda 0.01
python3 -m unroll_advisor build out/loops --decisions out/loops/decisions-mca-l0.01.txt -e out/loops/exe

python3 -m unittest discover tests   # parser tests, and end to end if LLVM is found
```

The default target is `x86_64-unknown-linux-gnu`. Sweeping works on any host,
but linking needs that target's sysroot; on a Mac, pass
`--target x86_64-apple-macos13` to build runnable (Rosetta) binaries.

Files written to the output directory:

| File | Contents |
| :-- | :-- |
| `config.json` | benchmark, target, CPU, factors |
| `loops.json` | tagged loops: ID, function, source line |
| `<variant>/` (`O3`, `U1`…`U16`) | `variant.s`, `report.json`, `remarks.yaml` (loop-unroll remarks), `blocks/L<id>.s` |
| `predictions.csv` | per loop, variant and model: cycles per iteration and per original iteration, instructions, bytes, block count, cross-checks, status (`ok`, `absent` = fully unrolled or deleted, `not-in-asm`, `unscored` = outside the model's coverage) |
| `timings.csv` | `opt`/`llc` time per variant |
| `decisions-*.txt` | the advisor's U* per loop |

For the `O3` variant, `applied_U` is inferred by matching the body's opcode
sequence against the U variants. It is blank when nothing matches, and it
feeds the decision-agreement metric.

## Ithemal

`--models mca,ithemal` also scores every body with Ithemal's BHive-trained
Skylake model through `../ithemal/predict.sh`, which needs the `ithemal:skl`
Docker image and the weights from `../ithemal/setup.sh`. The UBC servers have
no Docker, so sweep on the Mac and copy the output directory to the server for
`build` and the oracle runs. Sweeping, deciding and scoring are static; only
the executables need the server.

```sh
# Mac: blocks are scored as ELF whatever --target says.
python3 -m unroll_advisor sweep --target x86_64-apple-macos13 \
    --polybench ../third_party/polybench-c-4.2.1-beta --kernel gemm --models mca,ithemal -o out/gemm
python3 -m unroll_advisor decide out/gemm --model ithemal
```

- **Branches stripped.** BHive blocks contain no jumps, so a body's jumps are
  dropped and the rest is re-encoded before scoring. Predictions are divided
  by 100, since BHive reports cycles per 100 iterations.
- **One container run per sweep.** Starting the container under emulation
  dominates the cost, so all bodies go to `predict.sh` in a single batch.
- **Coverage.** Ithemal's tokenizer (DynamoRIO 7.0) cannot decode EVEX, so a
  body with AVX-512 instructions comes back `unscored`. `decide` leaves a loop
  that is unscored at any U out of the decisions file, so it keeps `-O3`'s
  choice, instead of picking U* among only the scored factors.
- **Saturation.** Ithemal's prediction levels off at about 22 cycles, whatever
  the block length: a dependent chain of 30, 60 or 100 `add`s gets 20.7, 21.7
  and 21.8 cycles. BHive blocks are short (median 15 bytes, p99 147), while
  U=8 and U=16 bodies run to 600–1900 bytes, so T(B_U)/U falls like 22/U and
  Ithemal favours the largest U. On gemm it picks U=16 for both kernel loops.

## Measured oracle

`oracle` finds the best U for each loop by timing, after a sweep. Each
(loop, U) config changes only that loop's factor and leaves every other loop
at `-O3`'s choice, so a loop's effect is measured in place. By default only
loops in `kernel_*` functions are swept, which is the part `POLYBENCH_TIME`
measures. The timing runs must happen on the UBC SSH server: the binaries use
AVX-512, which Rosetta cannot run.

```sh
python3 -m unroll_advisor sweep --polybench $PB --kernel gemm -o out/gemm
python3 -m unroll_advisor oracle build  out/gemm   # + O3 and nounroll (every loop at U=1)
python3 -m unroll_advisor oracle check  out/gemm   # MEDIUM + POLYBENCH_DUMP_ARRAYS vs -O0
python3 -m unroll_advisor oracle time   out/gemm --rounds 30 --cpu 3   # resumable
python3 -m unroll_advisor oracle report out/gemm [--max-load 8]
# The combined oracle, plus any advisor's decisions, in a session of its own:
python3 -m unroll_advisor oracle build  out/gemm --decisions out/gemm/decisions-oracle.txt out/gemm/decisions-mca.txt
python3 -m unroll_advisor oracle time   out/gemm --only '^(O3|nounroll|decisions-.*)$' --runs runs-final.csv
python3 -m unroll_advisor oracle report out/gemm --runs runs-final.csv
```

- **`time`.** Each round runs every config once, in a new random order, so
  load drift on the shared server affects all configs alike. Each run records
  the `POLYBENCH_TIME` kernel time, the wall time and the 1-minute load
  average. Rows are appended as they finish, and a rerun skips the
  (round, config) pairs that are already done.
- **Shared executables.** Configs that compile to identical assembly share
  one executable (the `same_as` column) and are timed once.
- **`report`.** For each config it gives the median time, and the ratio to
  `O3` with a 95% bootstrap CI. For each loop it shows the time at every U
  and picks the best U. A loop goes into `decisions-oracle.txt` only if its
  best config beats `O3` with the whole CI below 1; every other loop keeps
  `-O3`'s choice. Only the main session (`runs.csv`) produces this per-loop
  table and the decisions file; other sessions compare whole configs.

Files written under `<out>/oracle/`:

| File | Contents |
| :-- | :-- |
| `configs.csv` | config, loop, U, decisions file, executable, `.text` bytes, assembly hash, `same_as` |
| `check.csv` | config, whether its output matches `-O0`, exit code |
| `runs[-<session>].csv` | round, config, kernel seconds, wall seconds, load average, host, time |
| `summary[-<session>].csv` | per config: runs, median, ratio to `O3`, CI, `.text` bytes |

## Adding a model

Subclass `ThroughputModel` in `unroll_advisor/models.py` and register it in
`MODELS`. `predict(asm, encoding)` receives the body in two forms: AT&T text,
one instruction per line ending with the back-edge branch, and the same block
as x86-64 machine code. It returns steady-state cycles per iteration, or
`None` for a block the model cannot score. A sweep calls `predict_all` once
with every body; override it when the model has a per-call startup cost, as
`Ithemal` does. `check()` should raise `ModelUnavailable` when the model
cannot run on this machine.

## Known limitations

- Multi-block bodies are scored by concatenating their blocks in layout order,
  and `blocks > 1` in `predictions.csv` marks them. The proposal's
  frequency-weighted alternative is not implemented.
- Loops that `-O3` fully unrolls early, at a small constant trip count, are
  `absent` in every variant. The advisor does not touch `loop-full-unroll`.
- When a function is inlined into several callers, every copy shares the tag
  and gets the same U.
