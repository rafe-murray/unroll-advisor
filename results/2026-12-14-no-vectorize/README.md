# The loop vectorizer off: correctness and timing (2026-12-14 to 12-15)

The proposal planned to evaluate the advisors "both with and without
`-fno-vectorize`", in case the unroll metadata interacts with the vectorizer.
This folder is the run without it, on both suites: a correctness check of every
configuration, then timing in the same form as the vectorized runs.

## How the vectorizer is turned off

The driver runs `opt`'s own `-O3` pipeline, so `-fno-vectorize` among the
benchmark's cflags only reached clang, which never runs those passes. With it,
`advised_pipeline` now rewrites the pipeline's `loop-vectorize<…>` to
`vectorize-forced-only`, which is what clang does for `-fno-vectorize`: only
loops whose metadata forces vectorization are vectorized, and there are none
here. The SLP vectorizer stays on, as it does with clang's flag. Every sweep
logs the number of vectorized loop instances in its `O3` variant: 0 for every
benchmark (`novec-*.log`). In gemm's `O3` assembly, `ymm`/`zmm` registers go
from 122 uses to none.

## Setup

- **linux2**, LLVM 23.1.4 release archive, `-march=cascadelake`,
  U ∈ {1, 2, 4, 8, 16}, the advisor at this branch. Every sweep, build and
  timing run used `--cflags=-fno-vectorize`.
- **Correctness** (`run.sh`, logs `novec-polybench.log` and `novec-tsvc.log`).
  A fresh llvm-mca sweep per benchmark, `decide`, then every config the
  vectorized runs had except the other models' decisions: PolyBench `O3`,
  `nounroll`, every (loop, U) and combination config, and mca's decisions;
  TSVC `O3`, `U1`…`U16` and mca's decisions. These cover every factor any
  model can pick for a loop.
- **Decisions** (`run-mac.sh`, logs `run-mac-*.log`). Ithemal needs Docker, so
  the Mac (Homebrew LLVM 23.1.6, `ithemal:skl`, uiCA `6ebeeab`) swept both
  suites with all five models and `-fno-vectorize`. `mac/<suite>/<benchmark>/`
  holds its `loops.json`, `predictions.csv` and `decisions-<model>.txt` (λ = 0).
  `run-time.sh` checks each Mac `loops.json` against linux2's (ID, function,
  file name, line) before copying the decisions; all 66 matched.
- **Timing** (`run-time.sh`, logs `novec-time-*.log`). 30 interleaved rounds
  per benchmark, configs in a fresh random order each round, pinned to CPU 3,
  ratios to `-O3` with 95% bootstrap CIs, as before:
  - TSVC session 1 (`runs.csv`): `O3`, `U1`…`U16`, giving the per-test oracle.
  - TSVC session 2 (`runs-final.csv`): `O3`, the oracle and the five advisors.
  - PolyBench (`runs-final.csv`): `O3`, `nounroll` and the five advisors.
    There is no per-(loop, U) PolyBench oracle; with vectorization that
    session took 27.5 hours.

  TSVC ran from 18:57 MST on 12-14 to 03:07 on 12-15, and PolyBench from 03:07
  to 12:39 (5,520 runs). The 1-minute load had a median of 1.4 for TSVC
  (p5–p95 1.3–1.6) and 1.5 for PolyBench (1.3–2.2, max 6.8), the quietest
  sessions of the project.

## Correctness

| suite | benchmarks | `run.sh` (mca only) | before timing (all models, oracle) |
| :-- | --: | --: | --: |
| PolyBench (`-O0` at MEDIUM) | 30 | 668 of 668 | 744 of 744 |
| TSVC (`.reference_output`) | 36 | 252 of 252 | 426 of 426 |

Counts are distinct executables that match the reference. `run-time.sh`
re-checks each benchmark after adding the Mac models' decisions (and, for
TSVC, the oracle's), and the committed `check.csv` files are from that check.

## How much vectorization changes the baseline

`-O3` without vectorization against `-O3` with it, from separate sessions
(`analysis/polybench.py`, `analysis/tsvc_o3.py`):

- PolyBench: geometric mean 1.106 over the kernels, from 0.85 (syr2k) to
  2.99 (jacobi-1d, which runs for 0.3 ms) and 2.00 (gemm).
- TSVC: 1.455 over 300 tests; 135 tests are more than 5% slower and 28 more
  than 5% faster.

So the loops here are the scalar versions of the same loops, and the
remaining results compare advisors against that scalar `-O3`.

## TSVC

Session 1 (`analysis/tsvc-session1.txt`), every kernel loop at one U:

| every kernel loop at | geomean / `-O3` | faster | slower | (vectorized run) |
| :-- | --: | --: | --: | --: |
| U=1 | 1.108 | 17 | 170 | 1.026 |
| U=2 | 1.026 | 25 | 113 | 1.000 |
| U=4 | 0.996 | 48 | 52 | 0.989 |
| U=8 | 0.993 | 46 | 38 | 0.989 |
| U=16 | 0.986 | 65 | 51 | 0.986 |

The per-test oracle keeps 102 of 300 tests (93 with vectorization), with a
median best ratio of 0.951, mostly at U=16 (49) or U=8 (20).

Session 2 (`analysis/tsvc-session2.txt`):

| config | tests: geomean / `-O3` | faster | slower | programs: geomean | `.text` / `-O3` | headroom captured | (vectorized: geomean, captured) |
| :-- | --: | --: | --: | --: | --: | --: | :-- |
| decisions-oracle | 0.970 | 85 | 6 | 0.980 | 1.016 | — | 0.976, — |
| decisions-ithemal | 0.991 | 58 | 62 | 0.998 | 1.571 | 32% | 0.988, 50% |
| decisions-uica | 1.003 | 60 | 80 | 1.016 | 0.564 | −11% | 0.996, 18% |
| decisions-uica-skl | 1.005 | 51 | 75 | 1.017 | 0.576 | −15% | 0.997, 13% |
| decisions-mca | 1.034 | 39 | 117 | 1.043 | 0.565 | −114% | 1.002, −8% |
| decisions-ithemal-147 | 1.052 | 19 | 128 | 1.053 | 0.892 | −173% | 1.010, −44% |

- **Without vectorization the factor matters more.** Not unrolling costs
  10.8% (2.6% with vectorization), and the oracle's headroom grows from 2.4%
  to 3.0%. Its 102 tests re-time at 0.909 (session 1: 0.905), and 84 stay
  significantly faster.
- **The models rank as before, with wider gaps.** Ithemal is again the only
  advisor that beats `-O3`, because it picks U=16 for 287 of the 308 kernel
  loops it decides, and U=16 is the best single factor. The others lose more
  than with vectorization, because each picks small factors on a suite where
  small factors now cost more: mca U=1 or 2 for 218 of 322 kernel loops,
  `ithemal-147` for 207 of 304.
- **Coverage is up.** Without vectorization there is almost no EVEX code, so
  Ithemal decides 308 of 324 kernel loops (236 with vectorization) and
  uica-skl 296 (224). `decisions.txt` has the U* histograms.
- **`.text`.** Ithemal now grows `.text` by 57%, where it shrank it by 27%
  with vectorization: it also scores the harness loops, which EVEX hid from it
  before, and sets them to U=16.

## PolyBench

`analysis/polybench.txt`, over the 30 kernels:

| config | time / `-O3` | faster | slower | `.text` / `-O3` |
| :-- | --: | --: | --: | --: |
| nounroll | 1.005 | 5 | 8 | 0.863 |
| decisions-mca | 0.993 | 2 | 4 | 1.062 |
| decisions-uica | 0.988 | 4 | 4 | 0.980 |
| decisions-uica-skl | 0.991 | 2 | 4 | 1.015 |
| decisions-ithemal | 0.975 | 6 | 1 | 1.537 |
| decisions-ithemal-147 | 0.985 | 3 | 1 | 0.896 |

- As with vectorization, every advisor is within 2.5% of `-O3`. Ithemal is
  the fastest here (0.975), as it was in the 30-round vectorized session
  (0.980), at 1.5× the code.
- `nounroll` is no longer faster than `-O3` (1.005, against 0.970 to 0.984
  with vectorization): on scalar loops, `-O3`'s unrolling pays a little.
- uiCA decides more loops above U=1 than with vectorization (30 of 70 against
  12), and llvm-mca 22 against 12, but both still pick U=1 for most.

## Caveats

- No PolyBench oracle, so no headroom captured there.
- The baseline comparison crosses sessions, which drift by 1–4% (see the
  report); the 10–45% gaps are far larger than that.
- As before, Ithemal and uiCA scored the Mac's bodies (LLVM 23.1.6), and the
  timed executables are linux2's (LLVM 23.1.4).

## Files

- `run.sh`, `run-mac.sh`, `run-time.sh`: the exact command sequences.
- `linux2/<suite>/<benchmark>/`: the linux2 sweep (`config.json`,
  `loops.json`, `predictions.csv`, `timings.csv`), the decisions files, and
  `oracle/` with `configs.csv`, `check.csv`, `runs*.csv` and `summary*.csv`.
  Executables, bitcode and assembly are not committed.
- `mac/<suite>/<benchmark>/`: the Mac sweep's predictions and decisions.
- `analysis/`: `decisions.py`, `polybench.py`, `tsvc_o3.py` and their
  outputs, and the TSVC session tables from
  `../2026-12-08-tsvc-timing/analysis/session{1,2}.py`.
