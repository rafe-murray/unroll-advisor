# PolyBench suite, 2026-11-30 to 12-01 (commit 9c0cc32)

All 30 PolyBench/C 4.2.1-beta kernels, LARGE dataset, `-march=cascadelake`,
LLVM 23.1.4 release archive (sha256 25d814fd…f6f9f3), on `ssh-linux2`. Advisor
at commit `9c0cc32`, the same as `../2026-11-30-gemm-9c0cc32`. `run-suite.sh`
is the exact command sequence: the steps of `run-gemm.sh` for every kernel,
with sweep, decide, oracle build and check done for all kernels first, then the
two timing sessions kernel by kernel. `run-suite.log` is its full output.

- **Sweep**: `--models mca` only; there are no Ithemal rows.
- **Decisions**: `decisions-mca.txt` at λ = 0. `decisions-oracle.txt` lists
  loops whose best single-loop config beats `-O3` with the whole 95% CI below 1.
- **Oracle**: 30 interleaved rounds pinned to CPU 3, in two sessions per kernel:
  `runs.csv` / `summary.csv` (per-(loop, U) configs) and `runs-final.csv` /
  `summary-final.csv` (O3, nounroll, the oracle and mca decisions).
- **Correctness**: all 362 executables in the `check.csv` files match `-O0` on
  MEDIUM with `POLYBENCH_DUMP_ARRAYS`.
- Timing took 27.5 hours, from 16:20 MST on 11-30 to 19:51 on 12-01: 13,710
  runs. The 1-minute load had a median of 1.7 (5th–95th percentile 1.3–4.4,
  maximum 14.8).

Each kernel's directory holds `config.json`, `loops.json`, `predictions.csv`,
`timings.csv`, the decision files and the oracle CSVs (`configs.csv`,
`check.csv`, `runs*.csv`, `summary*.csv`), laid out like the gemm results.
Variant assembly, extracted blocks, bitcode and executables (146 MB) are not
committed. They can be regenerated with `run-suite.sh`.

## Final session

Ratio to `-O3` (95% bootstrap CI) from `summary-final.csv`. *Oracle loops* is
the number of loops in `decisions-oracle.txt`; with none, `decisions-oracle`
is `-O3` itself.

| kernel | `-O3` median (s) | nounroll | decisions-oracle | oracle loops | decisions-mca | `.text` O3 / mca (B) |
| :-- | --: | :-- | :-- | --: | :-- | :-- |
| correlation | 8.862 | 0.984 [0.927, 1.030] | 1.000 [0.964, 1.038] | 0 | 0.978 [0.929, 1.014] | 2600 / 3144 |
| covariance | 9.477 | 0.984 [0.938, 1.046] | 1.000 [0.948, 1.057] | 0 | 1.019 [0.953, 1.056] | 2216 / 2456 |
| 2mm | 2.963 | 0.776 [0.658, 1.062] | 1.000 [0.776, 1.286] | 0 | 0.788 [0.666, 1.101] | 2920 / 3176 |
| 3mm | 4.309 | 0.899 [0.848, 0.968] | 1.000 [0.960, 1.039] | 0 | 0.911 [0.825, 0.968] | 3224 / 3368 |
| atax | 0.006 | 0.998 [0.988, 1.014] | 1.000 [0.983, 1.017] | 0 | 1.000 [0.990, 1.022] | 2456 / 2040 |
| bicg | 0.011 | 0.997 [0.978, 1.013] | 1.000 [0.978, 1.025] | 0 | 0.998 [0.977, 1.024] | 1976 / 2104 |
| doitgen | 0.494 | 1.000 [0.986, 1.024] | 1.000 [0.993, 1.007] | 0 | 1.016 [1.002, 1.032] | 4216 / 3448 |
| mvt | 0.025 | 0.981 [0.961, 1.025] | 1.000 [0.958, 1.044] | 0 | 1.005 [0.989, 1.054] | 2168 / 2200 |
| gemm | 0.353 | 1.006 [0.996, 1.018] | 1.000 [0.990, 1.011] | 0 | 0.996 [0.983, 1.012] | 2904 / 2904 |
| gemver | 0.029 | 0.981 [0.959, 1.002] | 1.000 [0.978, 1.024] | 0 | 0.999 [0.972, 1.020] | 3016 / 2616 |
| gesummv | 0.005 | 1.002 [0.983, 1.020] | 1.000 [0.981, 1.020] | 0 | 0.995 [0.979, 1.016] | 1992 / 1800 |
| symm | 2.092 | 0.989 [0.839, 1.204] | 1.000 [0.870, 1.157] | 0 | 0.958 [0.831, 1.022] | 3208 / 3144 |
| syr2k | 5.225 | 1.006 [0.936, 1.098] | 1.000 [0.955, 1.047] | 0 | 1.041 [0.978, 1.068] | 3224 / 4664 |
| syrk | 0.468 | 1.010 [0.971, 1.029] | 1.000 [0.960, 1.039] | 0 | 0.992 [0.953, 1.006] | 2808 / 3768 |
| trmm | 1.974 | 0.887 [0.778, 1.009] | 1.000 [0.861, 1.157] | 0 | 0.961 [0.820, 1.118] | 2520 / 2456 |
| cholesky | 1.736 | 0.974 [0.782, 1.031] | 1.000 [0.802, 1.245] | 0 | 1.066 [0.808, 1.242] | 3464 / 4344 |
| durbin | 0.003 | 0.989 [0.976, 1.003] | 1.000 [0.986, 1.014] | 0 | 0.997 [0.977, 1.010] | 2168 / 4008 |
| gramschmidt | 7.799 | 0.971 [0.946, 0.997] | 0.988 [0.958, 1.024] | 1 | 0.995 [0.966, 1.044] | 3800 / 5640 |
| lu | 5.985 | 0.891 [0.862, 0.935] | 0.886 [0.859, 0.930] | 2 | 0.887 [0.863, 0.935] | 3432 / 3880 |
| ludcmp | 5.804 | 0.963 [0.914, 0.998] | 1.000 [0.947, 1.054] | 0 | 0.954 [0.911, 1.007] | 4680 / 4648 |
| trisolv | 0.003 | 1.011 [0.986, 1.025] | 1.000 [0.982, 1.018] | 0 | 1.024 [0.993, 1.039] | 1800 / 1848 |
| deriche | 0.427 | 0.964 [0.953, 0.971] | 0.986 [0.977, 0.993] | 1 | 1.006 [0.994, 1.043] | 3656 / 3816 |
| floyd-warshall | 18.038 | 0.967 [0.949, 1.019] | 1.000 [0.960, 1.041] | 0 | 0.953 [0.937, 1.014] | 2040 / 4584 |
| nussinov | 4.105 | 1.150 [1.020, 1.263] | 0.839 [0.767, 0.901] | 1 | 1.067 [0.972, 1.131] | 1816 / 3048 |
| adi | 9.937 | 0.967 [0.940, 1.002] | 1.000 [0.971, 1.030] | 0 | 1.024 [0.981, 1.058] | 2904 / 3192 |
| fdtd-2d | 1.639 | 0.936 [0.764, 1.162] | 1.000 [0.764, 1.309] | 0 | 0.948 [0.776, 1.161] | 4744 / 4760 |
| heat-3d | 2.705 | 0.808 [0.711, 0.997] | 1.000 [0.830, 1.202] | 0 | 0.895 [0.751, 1.062] | 4392 / 3400 |
| jacobi-1d | 0.000344 | 1.086 [0.985, 1.227] | 1.020 [0.951, 1.272] | 1 | 1.035 [0.940, 1.190] | 2472 / 2344 |
| jacobi-2d | 1.579 | 0.982 [0.786, 1.064] | 1.000 [0.762, 1.267] | 0 | 0.958 [0.749, 1.044] | 2632 / 2792 |
| seidel-2d | 17.125 | 1.003 [0.987, 1.014] | 1.000 [0.986, 1.014] | 0 | 1.001 [0.983, 1.012] | 1736 / 1720 |

Geometric mean of the ratios over the 30 kernels: nounroll 0.970,
decisions-oracle 0.990, decisions-mca 0.981. These have not been analysed yet,
and the per-kernel CIs below make them weak evidence.

## Caveats

- **Noise.** Several kernels have CIs ±20–30% wide (2mm, cholesky, fdtd-2d,
  jacobi-2d, heat-3d), so their ratios say little. gemm showed that code
  placement alone moves timings by about ±4%, and that bootstrap CIs understate
  how much results move between sessions.
- **Oracle vs. final session.** The oracle picks loops in the first session; the
  final session re-times them. For jacobi-1d the oracle's choice (loop 2, U=8)
  comes out at 1.020 in the final session, and for gramschmidt its CI contains 1.
- **jacobi-1d** runs for 0.34 ms at LARGE, so its timings are close to timer
  and launch overhead.
- Where `-O3` made the same choice as the advisor or oracle, configs share an
  executable (`same_as` in `configs.csv`, also shown in `summary*.csv`) and
  were timed once.
