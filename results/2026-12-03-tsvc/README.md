# TSVC, all 36 programs (2026-12-03)

The proposal's TSVC step, "with loop coverage reported". Every TSVC program in
`llvm-test-suite` swept with all five models, decided with each, and counted.
All of it is static: sweeps and decisions only, nothing timed on the server.

- **Benchmark.** `llvm-test-suite` at `682520a` (2026-11-30),
  `MultiSource/Benchmarks/TSVC` only: 18 categories × `-dbl`/`-flt`, 36
  programs. Each is `tsc.c` (which includes the shared `tsc.inc`, selecting one
  category's tests with `TESTS`) plus `dummy.c`. They are built as
  `llvm-test-suite` builds them: two TUs, C99, `-lm`; `tsc.c` is advised and
  `dummy.c` goes through plain `-O3` (`--extra`), so `dummy()` stays opaque.
  Fetched as the GitHub tarball (sha256 `1467068f…082e6f`) into
  `third_party/llvm-test-suite-682520a/`.
- **Setup.** Mac, Homebrew LLVM 23.1.6, advisor at this branch: origin/main
  `104c9c3` plus `--name`, `model_timings.csv` and the uiCA fix below.
  `-march=cascadelake`, U ∈ {1, 2, 4, 8, 16}, models
  `mca,ithemal,ithemal-147,uica,uica-skl`. `run.sh` is the exact command
  sequence, `run.log` its output.
- **Kernel vs. harness.** *Kernel* loops are those in TSVC's 151 test
  functions (`s000`, `vpv`, …: the functions that call `init("…")`), which are
  what TSVC measures. Everything else (`set1d`, `set2d`, `check`, `sum1d`,
  `init`, `main`) is *harness* code that fills and checksums the arrays; it is
  compiled into every program, so it is counted 36 times.
- **Files.** `loop_coverage.csv`, `decisions.csv` and `timing.csv` come from
  `analysis/tsvc_summary.py`; `coverage.csv` is the driver's `coverage`
  command (bodies, all loops); `analysis/kernel_bodies.py` gives the
  kernel-only body counts below. `suite/<program>/` has each sweep's
  `predictions.csv`, `decisions-<model>.txt`, `loops.json`, `config.json`,
  `timings.csv` and `model_timings.csv`. Variant bitcode, assembly and the
  extracted bodies (921 MB) are not committed; `run.sh` regenerates them.

## Loop coverage

How far each tagged innermost loop gets through the driver (each stage is a
subset of the one before), and how many loops each model decides.
`loop_coverage.csv`, total rows:

| scope | tagged | main body at every U | names/loc checks pass | single block | constant trip (weighted cost) | main body at some U only | lost (absent at every U) |
|---|--:|--:|--:|--:|--:|--:|--:|
| kernel | 324 | 301 (93%) | 297 | 163 (50%) | 253 | 21 | 2 |
| harness | 580 | 506 | 506 | 288 | 360 | 72 | 2 |
| all | 904 | 807 | 803 | 451 | 613 | 93 | 4 |

- **The driver reaches 322 of 324 kernel loops (99.4%)**: 301 have a main
  body at every U, 21 at some U (the others are fully unrolled or deleted at
  that U, and `decide` uses the U that remain). The 2 lost loops are absent
  in every variant, deleted or fully unrolled by `-O3` early. No loop was lost
  to block extraction (`not-in-asm`) at every U.
- **The cross-checks hold.** `names_ok` and `loc_ok` pass at every U for 297
  of the 301 kernel loops.
- **Half the kernel loops are multi-block.** Only 163 of 324 have a
  single-block main body at every U. The proposal expected TSVC to be "mostly
  single-block bodies, the model's best case"; that isn't so. Multi-block
  bodies are scored by concatenating their blocks, which the models' block
  form doesn't capture. Which tests are multi-block, and why, hasn't been
  looked at yet.

Loops decided, per model (in its `decisions-<model>.txt`):

| model | kernel (of 324) | harness (of 580) | all (of 904) |
|---|--:|--:|--:|
| mca | 322 (99%) | 578 | 900 |
| uica (CLX) | 304 (94%) | 542 | 846 |
| ithemal | 236 (73%) | 254 | 490 |
| ithemal-147 | 233 (72%) | 254 | 487 |
| uica-skl | 224 (69%) | 254 | 478 |

A loop a model can't score at some U keeps `-O3`'s choice (no line in the
decisions file).

## Body coverage

Per body, one per (loop, U variant, instance), as `coverage` counts them.
Kernel loops only (`analysis/kernel_bodies.py`):

| model | bodies | with EVEX | scored | unscored | out of range |
|---|--:|--:|--:|--:|--:|
| mca | 1687 | 402 (24%) | 1687 (100%) | 0 | 0 |
| uica (CLX) | 1687 | 402 | 1601 (95%) | 86 | 0 |
| ithemal | 1687 | 402 | 1265 (75%) | 422 | 0 |
| uica-skl | 1687 | 402 | 1205 (71%) | 482 | 0 |
| ithemal-147 | 1687 | 402 | 654 (39%) | 62 | 971 |

All loops (`coverage.csv`, total rows):

| model | bodies | with EVEX | scored | unscored, EVEX | unscored, no EVEX | out of range | saturated | at ceiling |
|---|--:|--:|--:|--:|--:|--:|--:|--:|
| mca | 4479 | 2022 | 4479 | 0 | 0 | 0 | 159 | — |
| uica | 4479 | 2022 | 4213 | 186 | 80 | 0 | 0 | — |
| ithemal | 4479 | 2022 | 2437 | 2022 | 20 | 0 | 194 | 722 |
| ithemal-147 | 4479 | 2022 | 1566 | 422 | 0 | 2491 | 1 | 110 |
| uica-skl | 4479 | 2022 | 2377 | 2022 | 80 | 0 | 0 | 0 |

- **EVEX is the main coverage loss, and in TSVC it reaches the kernels.** 24%
  of kernel bodies have an EVEX instruction, against 5% in PolyBench's kernel
  loops (`../2026-11-30-ithemal-in-range`). Over all loops it's 45% (PolyBench:
  29%), mostly the harness's `set1d`/`set2d`/`check` loops. Ithemal and
  uiCA-SKL score none of them, as before.
- **Ithemal's other failures are rare:** 20 bodies without EVEX, out of 4479.
  uiCA-CLX scores most EVEX bodies; its 266 failures are `unknown`
  instructions missing from its uops.info tables.
- **Saturation.** 194 Ithemal predictions are below the rename bound
  (`bhive_insts / 4`), and 722 of its 2437 scored bodies (30%) are within 5%
  of its ~22-cycle ceiling. Restricted to ≤ 147 B, 1 is saturated and 110 are
  at the ceiling. llvm-mca breaks the bound on 159 bodies (its 6-wide
  dispatch; see `../2026-11-30-ithemal-in-range`).
- **ithemal-147 leaves out 58% of kernel bodies.** Kernel main bodies over
  147 B: 47 of 322 at U=1 (15%), 142 of 314 at U=2 (45%), 218 of 320 at U=4
  (68%), 273 of 314 at U=8 (87%) and 291 of 307 at U=16 (95%). So
  `ithemal-147` decides about as many loops as `ithemal`, but mostly among
  U ≤ 2.

## Decisions

U* per model over the loops it decides, and how often it matches `-O3`'s own
factor (`applied_U` of the `O3` variant's main body). `decisions.csv`, kernel
rows:

| model | decided | same as `-O3` | U1 | U2 | U4 | U8 | U16 |
|---|--:|--:|--:|--:|--:|--:|--:|
| mca | 322 | 68 (21%) | 225 | 39 | 16 | 14 | 28 |
| uica | 304 | 44 (14%) | 135 | 39 | 29 | 31 | 70 |
| ithemal | 236 | 3 (1%) | 3 | 0 | 9 | 12 | 212 |
| ithemal-147 | 233 | 46 (20%) | 118 | 45 | 37 | 21 | 12 |
| uica-skl | 224 | 25 (11%) | 118 | 26 | 12 | 18 | 50 |

- **Ithemal picks U=16 for 90% of kernel loops**, the 22/U saturation effect
  again. In range, `ithemal-147` mostly picks U=1 or 2.
- **llvm-mca picks U=1 for 70%**, as on PolyBench: many bodies predict the same
  cycles per source iteration at every U, and ties go to the smallest U.
- **uiCA spreads its choices out the most**, with U=16 for 70 kernel loops.
- **Agreement with `-O3` is low for every model**, partly by construction.
  `-O3`'s own factor on the 324 kernel loops is 2 for 112, 1 for 57, 4 for 33,
  8 for 28 and 16 for 2, but it is outside {1, 2, 4, 8, 16} for 71: 5 (30
  loops), 10 (20), 3 (19) and 20 (2), factors that divide a constant trip
  count. Those can't be matched. 21 more have no main body in the `O3` variant
  or no recorded factor.

## Timing

Static costs, summed over the 36 programs (`timing.csv`). Each program
compiles 6 variants (`O3`, U1…U16), and each model scores every body in all
of them (5318 in total, including the `O3` variant's):

| step | total (s) | per body (ms) |
|---|--:|--:|
| `opt` (216 variants) | 45.9 | — |
| `llc` (216 variants) | 64.8 | — |
| mca | 399.1 | 75 |
| ithemal | 608.3 | 114 |
| ithemal-147 | 165.8 | 31 |
| uica (CLX) | 216.0 | 41 |
| uica-skl | 188.1 | 35 |

- Per program, scoring with all five models takes a median of 42 s and
  `opt` + `llc` for all six variants 3.0 s.
- `ithemal-147` reuses `ithemal`'s prediction cache, so its time is mostly
  re-encoding the bodies with `llvm-mc`, not Ithemal.
- Ithemal's time includes starting the `ithemal:skl` container under
  emulation once per program.
- **Sweep wall time is not a clean measure in this run.** The median program
  took 54 s (min 33 s), but 8 programs took 168–7686 s: the Mac was on battery
  and slept (18:42–19:12, then on and off from about 20:00 until the run
  ended at 23:07, per `pmset -g log`), and earlier the load average reached
  24–40 while Spotlight re-indexed after a reboot. The per-step times above are measured
  around each step and are much less affected.

## uiCA fix

At `-arch SKL`, XED's C code prints `ERROR: GENERAL_ERROR Could not
decode…` to fd 1 for every EVEX instruction. `predict.py`'s worker processes
share the parent's stdout pipe, so those writes landed inside the
`<hex>,<cycles>` result lines and lost 4–6 of ControlFlow-dbl's 183 blocks
per run (6614 stdout lines for 183 blocks). The sweep then stops with "no
prediction for N of M blocks". PolyBench rarely triggered it; TSVC, with more
EVEX, hits it on the first program. The fix redirects each worker's fd 1 to
stderr (`895cfab`, from the `uica-suite` branch, cherry-picked here as
`ad653e0`). It only stops lines from being lost: a sweep that finished before
it is unaffected.

## Not done here

- **Runtime.** Nothing was timed. TSVC as built in `llvm-test-suite` disables
  its own timer (`clock()` is defined to 0 unless `USE_CLOCK`) and prints only
  checksums, so timing needs either `-DUSE_CLOCK` and per-test parsing of its
  output or wall time per program; `oracle time` expects `POLYBENCH_TIME`
  output. The executables use AVX-512 and must run on linux2.
- **Correctness.** `oracle check` is PolyBench-only. `llvm-test-suite` ships a
  `.reference_output` per program (run with `RUN_OPTIONS`, e.g. `80000 14`),
  which a check could compare against.

## Reproducing

```sh
./run.sh                    # all 36 programs, Mac, about 35 min awake and idle
cd ../../advisor
python3 ../results/2026-12-03-tsvc/analysis/tsvc_summary.py out/tsvc \
    ../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC/tsc.inc \
    ../results/2026-12-03-tsvc/run.log ../results/2026-12-03-tsvc
python3 ../results/2026-12-03-tsvc/analysis/kernel_bodies.py out/tsvc \
    ../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC/tsc.inc \
    ../results/2026-12-03-tsvc/timing.csv
```

`third_party/llvm-test-suite-682520a` is not in the repository, like the rest
of `third_party/`: fetch
`https://codeload.github.com/llvm/llvm-test-suite/tar.gz/682520a73902f576534532f64525479596cf6ecf`
and extract `MultiSource/Benchmarks/TSVC` into it.
