# Per-loop failure analysis over PolyBench (2026-12-10)

The 100% goal's failure analysis: every PolyBench kernel loop where an advisor
loses to `-O3`, classified as memory-bound, multi-block, model error, multiple
or noise, for all five models. It is all static analysis of results already
committed. Nothing new was timed.

- **Decisions.** λ = 0. `mca` comes from `../2026-11-30-polybench-9c0cc32`
  (linux2 sweep). `ithemal` and `ithemal-147` come from
  `../2026-11-30-ithemal-in-range/suite`, and `uica` and `uica-skl` from
  `../2026-12-03-uica-suite/suite` (Mac sweeps). For all 30 kernels, the three
  `loops.json` files agree on id, function, file, line and blocks, and every
  decisions file equals its `decisions-<model>-l0.txt` in `../2026-12-03-lambda`.
  Of the 594 kernel-loop `mca` rows, 590 are the same on the Mac and linux2
  (ignoring byte counts, which differ between Mach-O and ELF). The other 4
  differ by at most 1% in cost, or by one instruction.
- **Measurements.** Each loss is judged on the single-loop oracle of
  `../2026-11-30-polybench-9c0cc32`: `L<loop>-U<U*>` against `O3`, with 30
  rounds and a 95% bootstrap CI, in `<kernel>/summary.csv`. Two more sources
  serve as cross-checks, and `classify.py` finds both in every `results/*/`
  directory, so new timings get picked up on a re-run:
  - `replicate`: the same single-loop config in another session
    (`../2026-12-03-polybench-combos-104c9c3`, 13 kernels).
  - `kernel_level`: the whole `decisions-<model>` executable
    (`../2026-11-30-polybench-9c0cc32`, `../2026-12-03-polybench-ithemal`,
    `../2026-12-03-polybench-combos-104c9c3`, `../2026-12-03-lambda` at
    λ = 0 and `../2026-12-10-polybench-uica`).
- **Loss.** U* differs from `-O3`'s own factor (`applied_U` of the `O3`
  variant) and the config's median ratio is above 1. The loss is *significant*
  when the whole CI is above 1; otherwise there is no measurable difference.
  Loops a model leaves at `-O3`'s choice (unscored at some U) are not losses.
- **Files.** `classify.py` writes `failures.csv` (one row per (model, loop)
  loss, with every test's inputs and the evidence) and prints the tables
  below. `access.csv` is the hand-written access analysis of the 70 kernel
  loops, taken from the PolyBench sources: the trip-count distribution and the
  bytes per source iteration that come from beyond L2.

## Classes

A loss is first checked for whether it could be noise. Only a model whose
predicted gain demonstrably did not happen is assigned a mechanism.

1. **Share.** Each loop's share of its kernel's time is estimated as its source
   iterations (from `access.csv` and the LARGE sizes in the PolyBench
   headers) × max(llvm-mca's cycles per source iteration at `-O3`'s factor,
   bytes from beyond L2 / 8 B/cycle), divided by the sum over the kernel's
   loops.
2. **Predicted ratio.** ρ = 1 − share × (1 − cost(U*) / cost(-O3)), with the
   model's own cost, the one `decide` ranks by. When the model did not score
   `-O3`'s body (out of range), ρ = 1.
3. **noise**, if any of the following holds:
   - *cold*: share < 1%;
   - ρ lies inside the measured CI, so the measurement cannot reject the
     model's own prediction. This includes every tie: the model saw no
     difference, and the tie rule picked the smallest U;
   - *code placement*: a significant loss that the model did not predict
     (gain ≤ 0.25%, `decide`'s tie) and that no timing of the whole decisions
     executable reproduces.
4. Otherwise the predicted gain failed, and the class depends on these tests:
   - **memory-bound** if the loop needs more than 8 B/cycle from beyond L2 at
     llvm-mca's fastest predicted speed (*static*: `far_B_per_iter` /
     min-U cost), or if it has ≥ 90% of its kernel's estimated cycles and the
     kernel's `-O3` time at 2.8 GHz is ≥ 2× llvm-mca's L1-hit estimate
     (*measured*: `measured_over_L1`). The models assume L1 hits. For
     comparison, 2mm, 3mm, atax, cholesky, doitgen, durbin, jacobi-1d,
     ludcmp and trisolv, whose hot loops are latency-bound reductions or fit
     in cache, come out at 0.64–1.45×.
   - **multi-block** if the cost the model ranked covers < 90% of the loop's
     iterations at U* or at `-O3`'s factor, or either main body has more
     than 2 machine blocks. Coverage is the `coverage` column for constant
     trip counts. Otherwise `decide` ranks the main body alone, and coverage
     is the iterations in whole multiples of `pre_step` × U over the
     trip-count distribution. A constant trip count that U doesn't divide
     adds exactly one block, an early exit taken once per execution (checked
     in the committed bodies: `cmp $N; je`), so 2 blocks are not control flow.
   - **model defect**: Ithemal is saturated (below `bhive_insts`/4) or at its
     ~22-cycle ceiling at U* or at `-O3`'s body (`coverage.py`'s tests).
   - With two or more of these, the class is **multiple**. With exactly one
     of memory-bound or multi-block, the class is that one. Otherwise it is
     **model error**: the loop is hot, single-block, has full coverage and is
     not memory-bound, and the model's ranking was wrong.

## Results

Outcomes for every loop where U* differs from `-O3`'s factor. Losses are
symmetric with wins for every model, which is what noise around `-O3` looks
like:

| model | U* ≠ -O3 | faster (sig.) | faster, n.s. | slower, n.s. | slower (sig.) |
|---|--:|--:|--:|--:|--:|
| mca | 60 | 2 | 28 | 27 | 3 |
| ithemal | 65 | 3 | 30 | 31 | 1 |
| ithemal-147 | 52 | 3 | 25 | 21 | 3 |
| uica | 60 | 4 | 26 | 27 | 3 |
| uica-skl | 56 | 4 | 24 | 25 | 3 |

Losses per class, with the significant ones in parentheses:

| model | losses | memory-bound | multi-block | model error | multiple | noise |
|---|--:|--:|--:|--:|--:|--:|
| mca | 30 (3) | 2 | 0 | 0 | 0 | 28 (3) |
| ithemal | 32 (1) | 0 | 0 | 11 | 9 (1) | 12 |
| ithemal-147 | 24 (3) | 1 | 0 | 7 | 1 | 15 (3) |
| uica | 30 (3) | 3 (1) | 0 | 2 | 0 | 25 (2) |
| uica-skl | 28 (3) | 2 (1) | 0 | 2 | 0 | 24 (2) |

Why each noise loss is noise:

| model | predicted ratio in CI | cold loop | code placement |
|---|--:|--:|--:|
| mca | 18 | 8 | 2 |
| ithemal | 0 | 12 | 0 |
| ithemal-147 | 6 | 7 | 2 |
| uica | 16 | 8 | 1 |
| uica-skl | 16 | 7 | 1 |

- **Only three loops ever lose significantly**: gemm loops 3 and 4 at U=1
  and mvt loop 1 at U=1 (mca, ithemal-147, uica, uica-skl), plus gemm loop 4
  at U=16 (ithemal). The 144 losses cover 43 distinct loops.
- **Four whole executables lose significantly, all in one session, and
  each on a loop whose class is not noise.** In the 30-round uiCA session
  (`../2026-12-10-polybench-uica`), `decisions-mca` and `decisions-uica` are
  slower than `-O3` on syr2k (1.103 [1.048, 1.191] and 1.089 [1.001, 1.164]),
  where loop 3 at U=16 is memory-bound, and `decisions-ithemal` and
  `decisions-ithemal-147` on ludcmp (1.052 [1.001, 1.099] and 1.078
  [1.034, 1.142]), where loop 6 at U=4 is a model error. No earlier session
  has any of these significant. (`decisions-mca` on doitgen, 1.009
  [1.002, 1.029] in the same session, has no losing loop.) For no loss classed as noise is any timing of
  the whole decisions executable significantly slower than `-O3`.
- **Multi-block never decides a loss on its own.** No losing loop has control
  flow in its machine body: floyd-warshall's and nussinov's conditionals are
  if-converted to `vpminsd` and `cmov`. nussinov's U ≥ 4 bodies do branch
  (`jg`), but nussinov wins. Among the losses that aren't noise, partial
  coverage only shows up together with Ithemal's saturation (heat-3d at 54%
  and jacobi-1d at 90%, both at U=16).

### Every loss that is not noise, and every significant loss

*share* is the loop's share of its kernel's estimated time. *B/cycle* is the
static bandwidth from beyond L2. *kernel / L1* is the measured `-O3` time
over llvm-mca's L1-hit estimate. The full evidence, `replicate` and
`kernel_level` are in `failures.csv`.

| model | kernel | loop | -O3 U | U* | oracle U | ratio [95% CI] | class | share | pred. ratio | B/cycle | kernel / L1 | flags |
|---|---|--:|--:|--:|--:|---|---|--:|--:|--:|--:|---|
| ithemal | 2mm | 4 | 5 | 16 | 5 | 1.219 [0.879, 1.363] | model error | 48% | 0.672 | 2.00 | 1.05 | ceiling at U*; ceiling at -O3 |
| ithemal | 3mm | 4 | 5 | 16 | 2 | 1.015 [0.977, 1.188] | model error | 27% | 0.820 | 2.00 | 1.10 | ceiling at U* |
| ithemal | 3mm | 6 | 6 | 16 | 2 | 1.025 [0.979, 1.184] | model error | 29% | 0.817 | 2.00 | 1.10 | ceiling at U*; ceiling at -O3 |
| ithemal-147 | 3mm | 4 | 5 | 1 | 2 | 1.013 [0.956, 1.160] | model error | 27% | 0.865 | 2.00 | 1.10 |  |
| ithemal-147 | 3mm | 6 | 6 | 1 | 2 | 1.045 [0.996, 1.225] | model error | 29% | 0.873 | 2.00 | 1.10 | ceiling at -O3 |
| ithemal | adi | 3 | 2 | 16 | 2 | 1.016 [0.978, 1.054] | model error | 36% | 0.682 | 5.00 | 2.59 | saturated at U*; ceiling at U*; ceiling at -O3 |
| uica | adi | 1 | 2 | 4 | 16 | 1.004 [0.972, 1.059] | model error | 36% | 0.940 | 5.00 | 2.59 |  |
| uica | adi | 3 | 2 | 4 | 2 | 1.026 [0.976, 1.077] | model error | 36% | 0.945 | 5.00 | 2.59 |  |
| uica-skl | adi | 1 | 2 | 4 | 16 | 1.004 [0.972, 1.059] | model error | 36% | 0.940 | 5.00 | 2.59 |  |
| uica-skl | adi | 3 | 2 | 4 | 2 | 1.026 [0.976, 1.077] | model error | 36% | 0.945 | 5.00 | 2.59 |  |
| ithemal-147 | atax | 3 | 7 | 1 | 16 | 1.002 [0.991, 1.020] | model error | 94% | 0.630 | 2.00 | 1.03 | ceiling at -O3 |
| ithemal | cholesky | 5 | 4 | 16 | 8 | 1.020 [0.888, 1.102] | model error | 100% | 0.459 | 2.00 | 0.95 | ceiling at U* |
| ithemal | covariance | 3 | 5 | 16 | 1 | 1.031 [0.988, 1.066] | multiple | 100% | 0.317 | 2.00 | 6.51 | ceiling at U*; ceiling at -O3 |
| ithemal-147 | covariance | 3 | 5 | 2 | 1 | 1.020 [0.979, 1.049] | multiple | 100% | 0.442 | 2.00 | 6.51 | ceiling at -O3 |
| ithemal-147 | durbin | 1 | 8 | 4 | 16 | 1.000 [0.973, 1.024] | model error | 93% | 0.811 | 0.00 | 0.93 |  |
| ithemal | fdtd-2d | 5 | 2 | 16 | 8 | 1.013 [0.841, 1.121] | multiple | 40% | 0.714 | 51.20 | 5.45 | saturated at U*; ceiling at U* |
| mca | floyd-warshall | 1 | 2 | 16 | 2 | 1.005 [0.984, 1.046] | memory-bound | 100% | 0.933 | 63.34 | 15.37 |  |
| ithemal | floyd-warshall | 1 | 2 | 16 | 2 | 1.005 [0.984, 1.046] | multiple | 100% | 0.238 | 63.34 | 15.37 | saturated at U*; ceiling at U* |
| uica | floyd-warshall | 1 | 2 | 1 | 2 | 1.008 [0.980, 1.046] | memory-bound | 100% | 0.948 | 63.34 | 15.37 |  |
| uica-skl | floyd-warshall | 1 | 2 | 1 | 2 | 1.008 [0.980, 1.046] | memory-bound | 100% | 0.948 | 63.34 | 15.37 |  |
| mca | gemm | 3 | 2 | 1 | 2 | 1.055 [1.039, 1.073] | noise | 0% | 1.000 | 64.00 | 2.97 |  |
| mca | gemm | 4 | 2 | 1 | 2 | 1.069 [1.057, 1.083] | noise | 100% | 1.000 | 32.00 | 2.97 |  |
| ithemal | gemm | 4 | 2 | 16 | 2 | 1.020 [1.008, 1.035] | multiple | 100% | 0.273 | 32.00 | 2.97 | saturated at U*; ceiling at U* |
| ithemal-147 | gemm | 3 | 2 | 1 | 2 | 1.055 [1.039, 1.073] | noise | 0% | 1.000 | 64.00 | 2.97 |  |
| ithemal-147 | gemm | 4 | 2 | 1 | 2 | 1.069 [1.057, 1.083] | noise | 100% | 1.000 | 32.00 | 2.97 |  |
| uica | gemm | 3 | 2 | 1 | 2 | 1.055 [1.039, 1.073] | noise | 0% | 1.000 | 64.00 | 2.97 |  |
| uica | gemm | 4 | 2 | 1 | 2 | 1.069 [1.057, 1.083] | memory-bound | 100% | 0.949 | 32.00 | 2.97 |  |
| uica-skl | gemm | 3 | 2 | 1 | 2 | 1.055 [1.039, 1.073] | noise | 0% | 1.000 | 64.00 | 2.97 |  |
| uica-skl | gemm | 4 | 2 | 1 | 2 | 1.069 [1.057, 1.083] | memory-bound | 100% | 0.949 | 32.00 | 2.97 |  |
| ithemal | gemver | 2 | 5 | 16 | 1 | 1.003 [0.981, 1.055] | model error | 40% | 0.726 | 2.00 | 2.39 | ceiling at U*; ceiling at -O3 |
| ithemal | gemver | 4 | 5 | 16 | 4 | 1.007 [0.964, 1.053] | model error | 40% | 0.726 | 2.00 | 2.39 | ceiling at U*; ceiling at -O3 |
| ithemal-147 | gemver | 4 | 5 | 2 | 4 | 1.006 [0.981, 1.056] | model error | 40% | 0.892 | 2.00 | 2.39 | ceiling at -O3 |
| ithemal | heat-3d | 1 | 2 | 16 | 8 | 1.097 [0.897, 1.315] | multiple | 50% | 0.619 | 19.21 | 3.05 | coverage 0.542; saturated at U*; ceiling at U* |
| ithemal | heat-3d | 2 | 2 | 16 | 2 | 1.056 [0.914, 1.196] | multiple | 50% | 0.615 | 19.21 | 3.05 | coverage 0.542; saturated at U*; ceiling at U* |
| ithemal | jacobi-1d | 1 | 1 | 16 | 4 | 1.029 [0.896, 1.240] | multiple | 50% | 0.598 | 0.00 | 1.28 | coverage 0.897; saturated at U*; ceiling at U* |
| ithemal | jacobi-2d | 1 | 1 | 16 | 2 | 1.172 [0.738, 1.372] | multiple | 50% | 0.568 | 38.40 | 4.29 | saturated at U*; ceiling at U* |
| ithemal | jacobi-2d | 2 | 1 | 16 | 4 | 1.022 [0.679, 1.230] | multiple | 50% | 0.568 | 38.40 | 4.29 | saturated at U*; ceiling at U* |
| ithemal | ludcmp | 6 | 8 | 4 | 8 | 1.031 [0.989, 1.079] | model error | 50% | 0.716 | 2.00 | 1.45 |  |
| ithemal-147 | ludcmp | 6 | 8 | 4 | 8 | 1.031 [0.989, 1.079] | model error | 50% | 0.716 | 2.00 | 1.45 |  |
| mca | mvt | 1 | 8 | 1 | 8 | 1.032 [1.001, 1.059] | noise | 50% | 1.000 | 2.00 | 2.19 |  |
| ithemal | mvt | 1 | 8 | 16 | 8 | 1.019 [0.994, 1.047] | model error | 50% | 0.751 | 2.00 | 2.19 | ceiling at U*; ceiling at -O3 |
| ithemal | mvt | 2 | 5 | 16 | 1 | 1.013 [0.966, 1.038] | model error | 50% | 0.658 | 2.00 | 2.19 | ceiling at U*; ceiling at -O3 |
| ithemal-147 | mvt | 1 | 8 | 1 | 8 | 1.032 [1.001, 1.059] | noise | 50% | 1.000 | 2.00 | 2.19 |  |
| ithemal-147 | mvt | 2 | 5 | 2 | 1 | 1.009 [0.987, 1.032] | model error | 50% | 0.910 | 2.00 | 2.19 | ceiling at -O3 |
| uica | mvt | 1 | 8 | 1 | 8 | 1.032 [1.001, 1.059] | noise | 50% | 1.000 | 2.00 | 2.19 |  |
| uica-skl | mvt | 1 | 8 | 1 | 8 | 1.032 [1.001, 1.059] | noise | 50% | 1.000 | 2.00 | 2.19 |  |
| mca | syr2k | 3 | 1 | 16 | 1 | 1.047 [0.976, 1.133] | memory-bound | 100% | 0.771 | 11.54 | 11.18 |  |
| uica | syr2k | 3 | 1 | 16 | 1 | 1.047 [0.976, 1.133] | memory-bound | 100% | 0.794 | 11.54 | 11.18 |  |
| ithemal | trisolv | 1 | 4 | 16 | 4 | 1.003 [0.987, 1.013] | model error | 100% | 0.562 | 2.00 | 1.14 | ceiling at U* |
| ithemal-147 | trmm | 2 | 4 | 1 | 2 | 1.019 [0.927, 1.182] | memory-bound | 100% | 0.828 | 2.00 | 2.16 |  |

## Dominant failure mode per model

- **mca: noise (28 of 30).** On the scalar FP reductions that make up most of
  PolyBench's hot loops (2mm, 3mm, atax, bicg, cholesky, gesummv, ludcmp,
  mvt, trisolv, trmm), llvm-mca predicts the FMA or add chain's latency, 4
  (or 3) cycles per iteration at every U. It ties, `decide` picks U=1, and the
  measurement is flat too. 2mm, 3mm, atax, cholesky and trisolv run at
  0.95–1.14× llvm-mca's estimate, so the latency model is right there, and
  `-O3`'s factor of 4–8 doesn't help either. Its only failed predictions are on memory-bound loops:
  floyd-warshall (U16, a predicted 7% gain) and syr2k loop 3 (U16, 23%).
- **ithemal: model error from saturation (11, plus 9 multiple, all with a
  ceiling or saturation flag).** Ithemal predicts ~22 cycles for any long
  body, so U=16 looks 2–8× faster per iteration (ρ 0.24–0.82). Every one of
  those predictions fails: the latency-bound reductions stay at 4 cycles per
  iteration (kernel/L1 ≈ 1), and the streaming loops (floyd-warshall, gemm,
  jacobi-2d, heat-3d, fdtd-2d) are also memory-bound, hence *multiple*. Its
  other 12 losses are cold loops.
- **ithemal-147: model error (7) on latency-bound reductions.** It removes
  saturation from U*, but `-O3`'s own body is often just under 147 B and at
  the ceiling, so `-O3`'s factor looks slow. The in-range Ithemal also
  underestimates the loop-carried chain. For ludcmp loop 6 it predicts 4.36
  cycles for 4 dependent `vfmadd`s at U=4, which take at least 16 cycles, and
  20.3 for `-O3`'s U=8, near its ceiling.
- **uica / uica-skl: noise (25 / 24), then memory-bound (3 / 2).** uiCA
  agrees with llvm-mca on most loops and ties the same way. Its predicted
  gains fail on gemm loop 4, floyd-warshall and syr2k loop 3, all of which
  are memory-bound. uica-skl has no syr2k loop 3 decision (EVEX). Its 2 model
  errors are adi loops 1 and 3: on the `vdivsd` recurrence, uiCA predicts
  U=4 17% faster (6.80 vs 8.00 cycles), and the measurement is flat.

## Worked examples

**gemm loop 4, one config, three classes.** `C[i][j] += alpha*A[i][k]*B[k][j]`
is vectorized and streams B (10.6 MB, re-read for every i) at 8 B per source
iteration. At llvm-mca's 0.25 cycles per iteration that needs 32 B/cycle
from beyond L2, and the kernel runs at 2.97× llvm-mca's estimate. The U=1
config is 1.069 [1.057, 1.083], and the combos session repeats it at 1.062
[1.044, 1.083], so the slowdown is real for that executable. But it does not
compose. decisions-mca sets both gemm loops to U=1 and comes out at 0.996
[0.983, 1.012] and 1.004 [0.990, 1.018]. The cause is placement
(`../2026-11-30-gemm-9c0cc32`), not unrolling. The classes follow from what
each model claimed:
- mca and ithemal-147 tie at every U, so for them this is **noise** (code
  placement).
- uica predicts U=1 5% faster (0.375 vs 0.395 cycles), so it is
  **memory-bound**.
- ithemal predicts U=16 3.7× faster (saturated), so it is **multiple**.

**syr2k loop 3, memory-bound (mca, uica).** `C[i][j] += A[j][k]*alpha*B[i][k]
+ B[j][k]*alpha*A[i][k]` walks the columns of A and B with j. llvm-mca falls
from 1.80 to 1.39 cycles per iteration between U=1 (`-O3`) and U=16, and
picks U=16 for a predicted ratio of 0.771. Measured, every U is flat around
1 (1.047 [0.976, 1.133] at U=16; 1.024 in the combos session). The kernel
takes 5.18 s for 7.2·10⁸ iterations, about 20 cycles per iteration at
2.8 GHz, 11× llvm-mca's L1 estimate. The bytes from beyond L2 alone need
11.5 B/cycle.

**2mm loop 4, Ithemal saturation (model error).**
`tmp[i][j] += alpha*A[i][k]*B[k][j]` is a scalar reduction over k: one
`vfmadd` chain at 4 cycles per iteration whatever U is. llvm-mca says 4.00
at every U. 2mm runs at 1.05× that estimate, and the measurement is flat
(every CI overlaps). Ithemal predicts 4.13, 4.46, 5.02, 2.67 and 1.34 cycles
per iteration for U = 1, 2, 4, 8, 16: the U=8 and U=16 bodies (181 and 349 B)
sit at its ~21.4-cycle ceiling. It therefore picks U=16, predicting a ratio
of 0.672, and the measurement is 1.219 [0.879, 1.363].

## Caveats

- **One oracle session.** The classes rest on the 11-30 single-loop
  configs. The combos session repeats 13 kernels' configs (`replicate`). The
  significant mvt loss does not repeat there (1.004 [0.969, 1.047]), and
  gemm's does. With about 60 deviations per model, a few CIs above 1 are
  expected by chance.
- **Thresholds.** 8 B/cycle beyond L2, 1% for cold, 90% coverage, 2× for the
  measured gap, 90% share and 2.8 GHz (linux2's TSC; turbo would only widen
  the gaps). The memory-bound losses need 11.5–63 B/cycle, so any bandwidth
  threshold from 8 to 11.5 B/cycle gives the same classes. At 4 B/cycle,
  adi (5.0) would also count, turning uiCA's two adi model errors into
  memory-bound. `failures.csv` keeps every input, so other thresholds can be
  applied.
- **The access analysis is by hand** (`access.csv`). It uses Cascade Lake's
  per-core 32 KiB L1d and 1 MiB L2. The KVM guest reports synthetic sizes
  (4 MiB L2, 16 MiB L3), and the host's shared L3 is unknown. It counts bytes
  only: TLB misses and L2 bandwidth on column walks with an 8–16 KB stride
  are not modelled, so it misses covariance, correlation, trmm, bicg and mvt.
  covariance and trmm are caught by the measured test. mvt and gemver
  (kernel 2.2–2.4×, with two or three hot loops) are not, because no loop's
  share reaches 90%. Their Ithemal losses might otherwise be *multiple*
  rather than model error.
- **Shares are estimates**: llvm-mca's cycles or the bandwidth bound,
  normalised within each kernel. They decide *cold* only at 1%, and every
  cold loop is a lower-order loop (O(N²) in an O(N³) kernel, or O(N) in an
  O(N²) one) or fdtd-2d's boundary row.
- **Mac predictions.** Ithemal and uiCA scored the Mac sweep's bodies (LLVM
  23.1.6), while the timed executables come from the linux2 sweep
  (LLVM 23.1.4). The loop IDs match, but the bodies are not guaranteed to be
  byte-identical.
- **New sessions.** `classify.py` picks up any `decisions-*` rows in
  `results/*/<kernel>/summary*.csv` as `kernel_level` evidence; the 30-round
  uiCA session was added this way and changed no class. The per-loop classes
  only change if a new single-loop oracle is added.

## Reproducing

From this directory, with the PolyBench submodule checked out
(`git submodule update --init third_party/polybench-c-4.2.1-beta`), for the
headers' LARGE sizes:

```sh
python3 classify.py    # -> failures.csv, and the tables above on stdout
# or: python3 classify.py --polybench <path>/polybench-c-4.2.1-beta
```
