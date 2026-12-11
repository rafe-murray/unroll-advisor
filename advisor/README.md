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
   with three passes spliced in. With no decisions, the output is
   bit-identical to `default<O3>`.
   - `unroll-advisor-trip`, right before `loop-vectorize`, records each loop's
     constant trip count and induction step. The vectorizer copies them to
     every instance.
   - `unroll-advisor-apply`, right before `loop-unroll`, gives each instance a
     role. The *main* instance has the largest induction step: the vector body
     covers VF × IC source iterations per trip. The others are a
     `vector-epilogue` (vector ops) or a `scalar-remainder`. Apply sets
     `llvm.loop.unroll.count = U` on the main instance only, so epilogues and
     remainders keep `-O3`'s own choices in every variant. The splice point
     matters: `LoopVectorize` drops interleaving on loops that already carry
     unroll metadata, so setting the count at the start of the pipeline would
     change the vectorizer as well as the unroller.
   - `unroll-advisor-retag`, right after `loop-unroll`, labels each instance
     with its role and the factor it was actually unrolled by: its induction
     step after unrolling divided by its step before. This works for `-O3`'s
     own choices as well as forced ones. It also notes instances that were
     fully unrolled. When a constant trip count is not a multiple of U, the
     unroller moves the exit into the unrolled body and rebuilds the loop ID
     from scratch, dropping every attribute; retag restores them from the
     loop header, which survives.

   One variant is compiled per U, with every loop's main instance set to that
   U. The models are block-local, so a loop's body does not depend on the
   other loops' factors.
4. **Mark** (`unroll-advisor-mark`). This pass runs at the end of `opt`. It
   renames each instance's blocks `ua<id>_<instance>_<n>` and writes
   `report.json`: each instance's role, unroll factor, trip count and steps,
   and whether it is vectorized, plus the fully unrolled instances.
5. **Extract** (`asmblocks.py`). `llc`'s verbose assembly prints each machine
   block's IR name and the MachineLoopInfo nesting. The loop body is the
   innermost machine loop whose header is `ua<id>_<k>_0`. Two cross-checks are
   reported for each body:
   - `names_ok`: no block in the body comes from another IR loop.
   - `loc_ok`: the body's `.loc` lines span the loop's source line.

   An unconditional `jmp` out of the loop, such as the jump to the exit after
   the backedge's `jne`, is dropped from the body: it runs once, not every
   iteration. Every instance in the main instance's function is extracted.
6. **Score.** Each body is scored as a BHive-style block, steady-state cycles
   per iteration, and divided by the source iterations one trip covers
   (`pre_step` × factor) to give `cycles_per_orig_iter`. `llvm-mca
   -mcpu=cascadelake` uses the slope between 100 and 600 iterations, so
   pipeline fill does not favour large U.

   With a constant trip count N and a source step of 1, the trip count is
   split between the instances. The main body takes the whole multiples of
   its pre-unroll step, then the vector epilogue does the same with what is
   left, and the scalar remainder takes the rest. The main row's
   `weighted_cycles_per_orig_iter` is Σ cycles × trips ÷ Σ source iterations
   over the instances that are still loops. `coverage` is the share of N those
   instances cover. Fully unrolled instances run once and are not steady-state
   loops, so they are left out. On gemm, the fully unrolled 12-iteration vector
   epilogue gives a coverage of 1088/1100.
7. **Decide.** `U* = argmin cost(U) + λ·bytes(main body)`. The cost is the
   weighted one if every candidate U has one, otherwise the main body's
   `cycles_per_orig_iter`; the two are never mixed. Scores within 0.25% of the
   best count as ties, and ties go to the smaller U. The result is written as
   `decisions-<model>.txt`, one `<loop id> <U>` line per loop.
8. **Build.** The same pipeline runs with the decisions file. `llc` and the
   link step follow, and `.text` size and compile times are reported.

## Build the plugin

`../setup.sh` does this, and fetches PolyBench, Ithemal and uiCA, on the
development machine; `../server/setup.sh` does the same on a UBC server. By hand:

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

# The same steps one at a time; any C sources work (--name sets the benchmark name).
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
| `<variant>/` (`O3`, `U1`…`U16`) | `variant.s`, `report.json`, `remarks.yaml` (loop-unroll remarks), `blocks/L<id>.s` (main body) and `blocks/L<id>-<role>.s` |
| `predictions.csv` | per loop, variant, instance and model: role, applied factor, pre-unroll step, source iterations and trips, cycles per iteration and per source iteration, the weighted cost and coverage (main rows), instructions, bytes, block count, the instructions and bytes with jumps stripped (`bhive_insts`, `bhive_bytes`: the block as BHive measures it), EVEX-encoded instructions (`evex`), cross-checks, status (`ok`, `absent` = no main instance left, `fully-unrolled`, `not-in-asm`, `unscored` = outside the model's coverage, `out-of-range` = left out by design) |
| `coverage.csv` | from `coverage`: per model and BHive size class, bodies scored, unscored with and without EVEX, out of range, and saturated |
| `timings.csv` | `opt`/`llc` time per variant |
| `model_timings.csv` | seconds each model took to score the sweep's bodies (`ithemal-147` reuses `ithemal`'s cache) |
| `decisions-*.txt` | the advisor's U* per loop |

`applied_U` is the factor retag measured, so the `O3` variant's main rows give
`-O3`'s own choice for the decision-agreement metric. `-O3` can choose factors
outside {1, 2, 4, 8, 16}, such as ×5 for gemm's scalar remainder, which
divides that remainder's trip count.

`agree` turns those into the confusion matrix, pooled over any number of sweep
directories: rows are `-O3`'s factor, columns the U* in `decisions-<model>.txt`.
Row `absent` holds loops `-O3` left with no main body, and column `kept` holds
loops with no line in the decisions file, which keep `-O3`'s choice.

```sh
python3 -m unroll_advisor agree ../results/2026-11-30-polybench-9c0cc32/*/ \
    --model mca [--lambda 0.01] [--functions '^kernel_'] [--csv agree.csv]
```

`--o3-from <root>` takes `-O3`'s factors from `<root>/<bench>/predictions.csv`
instead, e.g. from the linux2 sweep whose executables were timed when the
decisions came from a Mac sweep. `tau --timings <root>` likewise reads
`<root>/<bench>/summary.csv`. Both exit unless the two `loops.json` name the
same loops.

## Ithemal

`--models mca,ithemal` also scores every body with Ithemal's BHive-trained
Skylake model through `../ithemal/predict.sh`, which needs the `ithemal:skl`
Docker image and the weights from `../ithemal/setup.sh`. The UBC servers have
no Docker, so sweep on the Mac and copy the output directory to the server for
`build` and the oracle runs. Sweeping, deciding and scoring are static; only
the executables need the server. On the Mac, PolyBench is the
`../third_party/polybench-c-4.2.1-beta` submodule, a git mirror identical to
the release tarball (`git submodule update --init third_party/polybench-c-4.2.1-beta`).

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
  body with AVX-512 instructions comes back `unscored`. So does any block with a
  `call` (BHive has none), such as `print_array`'s `fprintf` loop. `decide` leaves a loop
  that is unscored at any U out of the decisions file, so it keeps `-O3`'s
  choice, instead of picking U* among only the scored factors.
- **Saturation.** Ithemal's prediction levels off at about 22 cycles, whatever
  the block length: a dependent chain of 30, 60 or 100 `add`s gets 20.7, 21.7
  and 21.8 cycles. BHive blocks are short (median 15 bytes, p99 147), while
  U=8 and U=16 bodies run to 600–1900 bytes, so T(B_U)/U falls like 22/U and
  Ithemal favours the largest U. On gemm it picks U=16 for both kernel loops.
- **In range: `ithemal-147`.** The same model, scoring only bodies of at most
  147 bytes with the jumps stripped (`bhive_bytes`), the p99 of BHive's 314,876
  Skylake blocks. Larger bodies are `out-of-range`, and `decide` picks U* among
  the factors whose main body is in range. This differs from `unscored`: an
  EVEX gap would bias U*, but a size limit is the point of the variant. A loop
  with no in-range factor keeps `-O3`'s choice. With both models in one
  sweep, Ithemal runs once and `ithemal-147` reuses its predictions.

`coverage` reports both problems as results:

```sh
python3 -m unroll_advisor sweep ... --models mca,ithemal,ithemal-147 -o out/gemm
python3 -m unroll_advisor decide out/gemm --model ithemal-147
python3 -m unroll_advisor coverage out/gemm                    # -> out/gemm/coverage.csv
python3 -m unroll_advisor coverage out/* --csv coverage-all.csv  # several sweeps, with a total
```

It counts the bodies of the U variants (`O3` repeats one of them), split at
147 B. A body is *unscored because of EVEX* if the model failed on it and
`llvm-mc` encodes at least one of its instructions with the EVEX escape (0x62).
That covers AVX-512VL forms on `xmm`/`ymm` too, not just `zmm`. A prediction
is *saturated* if it is below `bhive_insts / 4` cycles. Skylake and Cascade
Lake rename at most 4 fused-domain uops a cycle, and every instruction takes a
slot (with the jumps stripped, nothing macro-fuses), so no block can run
faster. `llvm-mca` trips it too, but only slightly (0.87–0.99 of the bound on
PolyBench), because its Cascade Lake model dispatches 6 uops a cycle. Ithemal
goes as low as 0.20, from its ceiling. `at_ceiling` counts predictions within
5% of Ithemal's ~22 cycles: that's an upper bound on saturation, as a block may
really take that long, where `saturated` is a lower one.

## uiCA

`--models uica` scores every body with uiCA at `-arch CLX`, the server's
Cascade Lake, through `../uica/predict.py`. `uica-skl` runs the same blocks at
`-arch SKL`, the client Skylake that Ithemal's BHive data was measured on, so
the gap between the two rows measures the Skylake proxy (proposal risk 2).
`../uica/setup.sh` fetches uiCA at commit `6ebeeab` and builds it natively, on
the Mac or on the servers, with no Docker. It also records the sha256 of
uops.info's `instructions.xml`, which is published unversioned.

```sh
../uica/setup.sh
python3 -m unroll_advisor sweep ... --models mca,uica,uica-skl -o out/gemm
python3 -m unroll_advisor decide out/gemm --model uica
```

- **Branches stripped**, as for Ithemal, so uiCA simulates each body in its
  unrolled, BHive-style mode rather than as a loop.
- **Full precision.** `predict.py` calls uiCA's `runSimulation` directly,
  since `-TPonly` rounds to two decimals, which is coarser than `decide`'s
  0.25% tie rule on short bodies. Blocks are scored in parallel, one process
  per core.
- **Coverage.** A body comes back `unscored` when XED cannot decode it for
  that arch (AVX-512 on `SKL`, checked against a decode with every extension
  enabled), or when uiCA's tables lack one of its instructions (EVEX
  `vpmuludq xmm16+` and `mulx` on `CLX`), which uiCA would count as zero uops.
- On gemm, `SKL` and `CLX` agree exactly on every body both score, and both
  pick U=1 for the kernel loops, because uiCA finds the unrolled bodies
  predecoder-bound. See `../results/2026-11-30-gemm-uica`.

## Measured oracle

`oracle` finds the best U for each loop by timing, after a sweep. Each
(loop, U) config changes only that loop's factor and leaves every other loop
at `-O3`'s choice, so a loop's effect is measured in place. By default only
loops in `kernel_*` functions are swept, which is the part `POLYBENCH_TIME`
measures. The timing runs must happen on the UBC SSH server: the binaries use
AVX-512, which Rosetta cannot run.

```sh
python3 -m unroll_advisor sweep --polybench $PB --kernel gemm -o out/gemm
python3 -m unroll_advisor oracle build  out/gemm   # + O3, nounroll (every loop at U=1), combinations
python3 -m unroll_advisor oracle check  out/gemm   # MEDIUM + POLYBENCH_DUMP_ARRAYS vs -O0
python3 -m unroll_advisor oracle time   out/gemm --rounds 30 --cpu 3   # resumable
python3 -m unroll_advisor oracle report out/gemm [--max-load 8]
# The combined oracle, plus any advisor's decisions, in a session of its own:
python3 -m unroll_advisor oracle build  out/gemm --decisions out/gemm/decisions-oracle.txt out/gemm/decisions-mca.txt
python3 -m unroll_advisor oracle time   out/gemm --only '^(O3|nounroll|decisions-.*)$' --runs runs-final.csv
python3 -m unroll_advisor oracle report out/gemm --runs runs-final.csv
# Decisions files only (e.g. a lambda sweep), in a copy of the sweep directory:
python3 -m unroll_advisor oracle build  out/gemm-l --no-sweep --decisions out/gemm-l/decisions-mca-l*.txt
```

- **Combinations.** Loops interact. On 2026-11-13, neither `gemm` kernel loop
  beat `-O3` on its own, but the two together at U=16 did. So `build` also
  makes one config for every combination of U across a function's loops,
  such as `L3-U16+L4-U16`, when that function has at least two loops and at
  most `--max-combos` combinations (default 64; `gemm` has 5 x 5 = 25). A
  function with more combinations keeps the per-loop oracle, and `build`
  names it.
- **`time`.** Each round runs every config once, in a new random order, so
  load drift on the shared server affects all configs alike. Each run records
  the `POLYBENCH_TIME` kernel time, the wall time and the 1-minute load
  average. Rows are appended as they finish, and a rerun skips the
  (round, config) pairs that are already done.
- **Shared executables.** Configs that compile to identical assembly share
  one executable (the `same_as` column) and are timed once.
- **`report`.** For each config it gives the median time, and the ratio to
  `O3` with a 95% bootstrap CI. For each loop it shows the time at every U
  and picks the best U. In a function with combinations, the oracle is the
  fastest of `O3`, the function's per-loop configs and its combinations. It
  goes into `decisions-oracle.txt` only if the whole CI is below 1. In any
  other function, each loop goes in only if its own best config beats `O3`
  with the whole CI below 1. Every other loop keeps `-O3`'s choice. Only the
  main session (`runs.csv`) writes these tables and the decisions file. Other
  sessions compare whole configs. When `decisions-oracle` beats `O3` in such
  a session, each `decisions-*` config also gets its headroom captured,
  (1 − ratio) / (1 − oracle's ratio).

Files written under `<out>/oracle/`:

| File | Contents |
| :-- | :-- |
| `configs.csv` | config, loop, U, combination (`3:16 4:16`), decisions file, executable, `.text` bytes, assembly hash, `same_as` |
| `check.csv` | config, whether its output matches `-O0`, exit code |
| `runs[-<session>].csv` | round, config, kernel seconds, wall seconds, load average, host, time |
| `summary[-<session>].csv` | per config: loop, U, combination, runs, median, ratio to `O3`, CI, `.text` bytes |

### Ranking quality (Kendall τ)

`tau` compares each model's ranking of a loop's U with the oracle's, after
`oracle report`. The prediction at each U is the cost `decide` ranks by, and
the measurement is the median time of `L<loop>-U<U>` in `summary.csv`.

```sh
python3 -m unroll_advisor tau out/gemm [--model mca] [--csv tau.csv]
python3 -m unroll_advisor tau ../results/2026-11-30-polybench-9c0cc32/*/   # committed results work too
python3 -m unroll_advisor tau ../results/2026-12-03-uica-suite/suite/*/ --model uica \
    --timings ../results/2026-11-30-polybench-9c0cc32   # Mac predictions, linux2 timings
```

- **τ-b.** It corrects for ties. When a model predicts the same cost at every
  U, as `llvm-mca` does for gemm, τ is undefined and shown as `-`. Configs
  that share an executable (`same_as`) count as tied measurements.
- **Summary.** For each model it gives the mean τ-b over the loops where τ is
  defined. The pooled τ-b adds up concordant and discordant pairs within each
  loop, never across loops, before it divides. It also counts the loops where
  `decide`'s U* (λ = 0) is the U that measured fastest.
- With 5 factors, each loop has only 10 pairs, so a loop's τ can only take a
  few values and is noisy where the timing CIs overlap.

## TSVC

`--tsvc <llvm-test-suite>/MultiSource/Benchmarks/TSVC --program <name>` sweeps
one of TSVC's 36 programs (18 categories × `-dbl`/`-flt`) as `llvm-test-suite`
builds it: `tsc.c` advised, `dummy.c` compiled separately, C99, `-lm`.

- **Timer.** `llvm-test-suite` disables TSVC's timer (`clock()` is 0 unless
  `USE_CLOCK`), and with `USE_CLOCK` each test's time prints as `%.2f` of
  `clock() / 1e6`, 10 ms resolution. `--tsvc` adds `-DUSE_CLOCK
  -Dclock=ua_tsvc_clock` and `harness/tsvc_clock.c`, which returns
  `CLOCK_MONOTONIC` nanoseconds, so the same `printf` gives each test's wall
  time in ms with 10 µs resolution. `tsc.inc` is not modified. The sweep uses
  the same flags, so the advisors see the code that is timed.
- **Per-test timing.** A program runs its category's tests in turn and prints
  one time per test, and each test function holds its loop(s). So one
  executable with every kernel loop at U gives every test's time at U, and
  the per-loop oracle needs O3 plus U1…U16 per program, not one executable
  per (loop, U). A test with several innermost loops has them all at the same
  U. Kernel loops are the ones in test functions; the harness (`set1d`,
  `check`, `init`, `main`, …) runs outside the timed region and keeps `-O3`'s
  choice.

```sh
TS=<llvm-test-suite>/MultiSource/Benchmarks/TSVC
python3 -m unroll_advisor sweep --tsvc $TS --program Searching-dbl -o out/Searching-dbl
python3 -m unroll_advisor tsvc build  out/Searching-dbl   # O3, U1..U16 (+ --decisions ...)
python3 -m unroll_advisor tsvc check  out/Searching-dbl   # RUN_OPTIONS vs .reference_output
python3 -m unroll_advisor tsvc time   out/Searching-dbl --rounds 30 --cpu 3 --only '^(O3|U[0-9]+)$'
python3 -m unroll_advisor tsvc report out/Searching-dbl   # -> decisions-oracle.txt
```

- **`check`** runs each distinct executable with the program's `RUN_OPTIONS`
  (from its `CMakeLists.txt`) and compares the output, with the time column
  zeroed and `exit <code>` appended, with its `.reference_output`: token by
  token, numbers by value, as `llvm-test-suite`'s `fpcmp` does at TSVC's
  tolerance of 0 (glibc prints `%G` as `7.4503E+07`, the reference
  `7.4503e+07`).
- **`time`** runs at `RUN_OPTIONS` too, interleaved and resumable like
  `oracle time`, with one row per (round, config, test).
- **`report`** gives each (config, test) its median and ratio to O3 with a
  95% bootstrap CI. Each config's `total` row is the program's total over
  its tests, run by run, with a CI, plus the geometric mean of the per-test
  ratios. From `runs.csv`, each test's fastest U goes into
  `decisions-oracle.txt` for all of the test's loops when its whole CI is
  below 1. Other sessions (`--runs runs-final.csv`) only compare configs.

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
  and gets the same U. Only the chosen main instance's function is used for
  its loop's parts.
- The trip count is split only for loops with a constant trip count and a
  source step of 1 (PolyBench's `i++` loops at fixed problem sizes); other
  loops are scored by their main body alone. The split assumes the vector
  path runs (no failed runtime alias check) and gives a main body's runtime
  unroll remainder, if the unroller makes one, no iterations of its own.
- Epilogues and remainders always keep `-O3`'s factors: U is chosen for the
  main body only.
