# Ithemal decisions timed over PolyBench, 2026-12-03

The Ithemal decisions of `../2026-11-30-ithemal-in-range`, timed for all 30
PolyBench/C 4.2.1-beta kernels against `-O3`, llvm-mca and the oracle in one
session per kernel. LARGE dataset, `-march=cascadelake`, LLVM 23.1.4 release
archive (sha256 25d814fd…f6f9f3), on `ssh-linux2`.

- **Ithemal, on the Mac.** Ithemal needs Docker, which the servers don't have.
  The `../2026-11-30-ithemal-in-range/run.sh` sweep (`--models
  mca,ithemal,ithemal-147`, then `decide` with both Ithemal models) was re-run
  at `104c9c3` with Homebrew LLVM 23.1.6 and the `ithemal:skl` image. Every
  `predictions.csv` and `decisions-ithemal*.txt` came out byte-identical to the
  ones committed in that directory, which still holds the predictions.
- **Build, on linux2.** The Mac sweep targets macOS and can't be linked on
  Linux, so each kernel starts from a copy of the linux2 sweep in
  `../2026-11-30-polybench-9c0cc32` (advisor `9c0cc32`), with the Mac's
  decision files added. `same_loops.py` first checks that the two
  `loops.json` files name the same loops (id, function, line, blocks); all 30
  did. `run-ithemal.sh` is the exact command sequence, and `run-ithemal.log`
  is its output.
- **Configs.** `-O3`, `decisions-mca` and `decisions-oracle` (both from
  `../2026-11-30-polybench-9c0cc32`), `decisions-ithemal` and
  `decisions-ithemal-147`, all at λ = 0. jacobi-2d has no body within
  `ithemal-147`'s range, so it has no `decisions-ithemal-147`.
- **Oracle.** 30 interleaved rounds pinned to CPU 3. Each kernel's
  directory holds `runs-ithemal.csv` and `summary-ithemal.csv`, plus
  `configs.csv`, `check.csv`, `config.json`, `loops.json` and the four decision
  files.
- **Correctness.** All 434 executables in the `check.csv` files match `-O0` on
  MEDIUM with `POLYBENCH_DUMP_ARRAYS`.
- Timing took 7.4 hours, from 15:47 to 23:13 MST: 3,570 runs. The 1-minute load
  had a median of 1.8 (5th–95th percentile 1.3–4.8, maximum 18.4). Other users'
  CPU-bound jobs, which weren't pinned, ran on the host during part of the
  session.
- `finish.sh` ran detached on linux2 so the run could finish without the Mac.
  It waited for `run-ithemal.sh` to exit and copied these files from tmpfs
  `/tmp` to the home directory.

## Results

Ratio to `-O3` (95% bootstrap CI) from `summary-ithemal.csv`. *(= O3)* marks
decisions that compile to `-O3`'s own executable, which was timed once.
`suite_table.py` builds this table.

| kernel | `-O3` median (s) | mca | oracle | ithemal | ithemal-147 | `.text` O3 / ithemal / ithemal-147 (B) |
| :-- | --: | :-- | :-- | :-- | :-- | :-- |
| correlation | 9.558 | 0.964 [0.922, 1.029] | 1.000 [0.959, 1.044] (= O3) | 0.949 [0.914, 1.005] | 0.949 [0.921, 0.996] | 2600 / 4760 / 2760 |
| covariance | 9.861 | 0.975 [0.956, 1.018] | 1.000 [0.972, 1.031] (= O3) | 1.015 [0.980, 1.103] | 1.003 [0.970, 1.046] | 2216 / 4232 / 2040 |
| 2mm | 2.813 | 0.963 [0.654, 1.233] | 1.000 [0.690, 1.443] (= O3) | 1.045 [0.665, 1.231] | 0.838 [0.640, 1.185] | 2920 / 3384 / 3064 |
| 3mm | 4.553 | 1.043 [0.830, 1.173] | 1.000 [0.876, 1.144] (= O3) | 1.086 [0.961, 1.203] | 1.106 [0.980, 1.228] | 3224 / 3912 / 3240 |
| atax | 0.006271 | 1.002 [0.982, 1.013] | 1.000 [0.977, 1.022] (= O3) | 1.006 [0.981, 1.024] | 1.006 [0.979, 1.027] | 2456 / 4280 / 2056 |
| bicg | 0.01096 | 0.998 [0.970, 1.014] | 1.000 [0.969, 1.032] (= O3) | 1.003 [0.967, 1.046] | 0.992 [0.962, 1.008] | 1976 / 2712 / 1848 |
| doitgen | 0.4979 | 1.013 [0.993, 1.028] | 1.000 [0.984, 1.018] (= O3) | 0.993 [0.977, 1.008] | 0.999 [0.978, 1.028] | 4216 / 6072 / 3784 |
| mvt | 0.02542 | 0.987 [0.958, 1.020] | 1.000 [0.975, 1.026] (= O3) | 1.006 [0.995, 1.038] | 0.988 [0.969, 1.031] | 2168 / 2536 / 2200 |
| gemm | 0.3541 | 1.004 [0.990, 1.018] | 1.000 [0.986, 1.013] (= O3) | 0.985 [0.972, 1.000] | 0.997 [0.987, 1.018] | 2904 / 5720 / 2696 |
| gemver | 0.02932 | 0.971 [0.950, 0.999] | 1.000 [0.979, 1.021] (= O3) | 0.970 [0.952, 1.000] | 0.986 [0.961, 1.037] | 3016 / 6056 / 2920 |
| gesummv | 0.004751 | 0.992 [0.982, 1.006] | 1.000 [0.985, 1.016] (= O3) | 0.993 [0.980, 1.008] | 1.000 [0.985, 1.015] (= O3) | 1992 / 2680 / 1992 |
| symm | 2.079 | 0.991 [0.845, 1.059] | 1.000 [0.861, 1.141] (= O3) | 1.030 [0.879, 1.268] | 1.016 [0.853, 1.137] | 3208 / 3960 / 3080 |
| syr2k | 5.42 | 0.986 [0.925, 1.044] | 1.000 [0.929, 1.076] (= O3) | 1.012 [0.961, 1.070] | 1.000 [0.933, 1.069] (= O3) | 3224 / 4472 / 3224 |
| syrk | 0.4743 | 0.992 [0.960, 1.014] | 1.000 [0.965, 1.038] (= O3) | 1.005 [0.965, 1.033] | 1.000 [0.964, 1.037] (= O3) | 2808 / 4072 / 2808 |
| trmm | 1.75 | 1.060 [0.957, 1.230] | 1.000 [0.939, 1.068] (= O3) | 1.010 [0.951, 1.144] | 1.056 [0.937, 1.185] | 2520 / 2808 / 2456 |
| cholesky | 1.777 | 1.000 [0.928, 1.099] | 1.000 [0.932, 1.074] (= O3) | 1.013 [0.945, 1.282] | 1.017 [0.951, 1.160] | 3464 / 4488 / 3080 |
| durbin | 0.002808 | 0.995 [0.974, 1.024] | 1.000 [0.990, 1.011] (= O3) | 1.024 [0.990, 1.042] | 1.013 [0.993, 1.022] | 2168 / 4376 / 1912 |
| gramschmidt | 7.939 | 1.008 [0.986, 1.036] | 0.975 [0.950, 1.004] | 0.977 [0.950, 1.011] | 0.991 [0.957, 1.022] | 3800 / 4184 / 3592 |
| lu | 6.375 | 0.931 [0.895, 0.969] | 0.921 [0.889, 0.951] | 0.964 [0.914, 0.989] | 0.934 [0.890, 0.957] | 3432 / 4920 / 3224 |
| ludcmp | 5.702 | 0.994 [0.923, 1.024] | 1.000 [0.932, 1.073] (= O3) | 1.048 [0.970, 1.084] | 1.064 [0.990, 1.092] | 4680 / 5752 / 4296 |
| trisolv | 0.003285 | 1.018 [0.993, 1.040] | 1.000 [0.979, 1.021] (= O3) | 1.014 [0.991, 1.049] | 1.004 [0.979, 1.029] | 1800 / 2056 / 1736 |
| deriche | 0.4268 | 0.999 [0.981, 1.019] | 0.976 [0.961, 0.986] | 0.995 [0.979, 1.008] | 0.984 [0.967, 1.002] | 3656 / 8280 / 3432 |
| floyd-warshall | 16.31 | 0.988 [0.971, 1.002] | 1.000 [0.984, 1.017] (= O3) | 0.980 [0.959, 1.002] | 1.000 [0.984, 1.033] | 2040 / 3736 / 1928 |
| nussinov | 4.224 | 0.986 [0.891, 1.074] | 0.931 [0.848, 1.012] | 0.931 [0.843, 1.014] | 1.000 [0.917, 1.090] (= O3) | 1816 / 2120 / 1816 |
| adi | 9.972 | 0.973 [0.942, 1.010] | 1.000 [0.970, 1.032] (= O3) | 0.973 [0.945, 1.007] | 0.937 [0.912, 0.974] | 2904 / 7240 / 2728 |
| fdtd-2d | 1.639 | 1.013 [0.861, 1.178] | 1.000 [0.846, 1.182] (= O3) | 0.930 [0.790, 1.042] | 0.969 [0.831, 1.127] | 4744 / 10200 / 4440 |
| heat-3d | 2.104 | 0.994 [0.873, 1.172] | 1.000 [0.881, 1.140] (= O3) | 0.977 [0.849, 1.134] | 0.993 [0.864, 1.163] | 4392 / 7592 / 3944 |
| jacobi-1d | 0.000322 | 0.997 [0.951, 1.042] | 0.981 [0.930, 1.020] | 0.955 [0.909, 0.998] | 1.017 [0.966, 1.048] | 2472 / 7544 / 2344 |
| jacobi-2d | 1.533 | 0.980 [0.946, 1.016] | 1.000 [0.964, 1.037] (= O3) | 0.998 [0.957, 1.183] | — | 2632 / 10328 / — |
| seidel-2d | 17.21 | 1.003 [0.925, 1.058] | 1.000 [0.921, 1.086] (= O3) | 1.000 [0.922, 1.083] | 0.997 [0.918, 1.085] | 1736 / 2696 / 1496 |

Geometric mean of the ratios: mca 0.994, oracle 0.993 and ithemal 0.996 over
30 kernels, and ithemal-147 0.994 over 29.

- **No model is distinguishable from `-O3` over the suite.** All four
  geometric means are within 1% of `-O3`, and no ratio has its whole CI above 1.
  The whole CI is below 1 for lu under every advisor, and otherwise for:
  ithemal on gemm (0.985, upper bound 0.9997) and jacobi-1d; ithemal-147 on
  correlation and adi; mca on gemver; the oracle on deriche. With 30 kernels
  and four configs, a few such CIs are expected by chance. adi
  (0.937 [0.912, 0.974]) is the clearest new one.
- **Full-range Ithemal unrolls almost everything by 16, and it costs only code
  size.** `decisions-ithemal` sets U=16 for 65 of its 69 loops (the saturation
  effect of `../2026-11-30-ithemal-in-range`). `.text` grows by 1.1–3.9×, up to
  10 KB on fdtd-2d and jacobi-2d, but times stay within noise of `-O3`.
- **`ithemal-147` stays close to `-O3`.** It picks U=1 for 42 loops, U=2 for 23
  and U=4 for 8. Its `.text` is usually a little smaller than `-O3`'s, and on
  gesummv, nussinov, syr2k and syrk it produces `-O3`'s executable exactly.
- **lu** is faster under every advisor (0.92–0.96), as it was in
  `../2026-11-30-polybench-9c0cc32` (nounroll 0.891, mca 0.887). Whatever its
  `-O3` factor is, a different one wins there.

## Compared with the 11-30 final session

`decisions-mca` and `decisions-oracle` are the same executables that
`../2026-11-30-polybench-9c0cc32` timed (that session's geometric means were
0.981 and 0.990). Here they come out at 0.994 and 0.993. Differences of that
size between sessions, such as mca on 2mm (0.788 then, 0.963 now) and on
cholesky (1.066 then, 1.000 now), are within the wide CIs of those kernels.
They also bear out the caveat that bootstrap CIs understate variation between
sessions. Compare advisors within one session, as in the table above.

## Caveats

- Same as `../2026-11-30-polybench-9c0cc32`: 2mm, 3mm, symm, cholesky, fdtd-2d,
  heat-3d and seidel-2d have CIs ±10–30% wide, and jacobi-1d runs for 0.3 ms.
- The Ithemal decisions come from a macOS-targeted sweep, while the executables
  are built from the linux2 sweep's `tagged.bc`. The loop IDs match, and the
  kernel-loop llvm-mca rows were identical between the two hosts on gemm
  (`results/2026-11-30-gemm-ithemal-9c0cc32` on branch
  `worktree-gemm-ithemal-9c0cc32`), but the Linux bodies themselves were
  not re-scored by Ithemal.
