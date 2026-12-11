# PolyBench combined oracle, 2026-12-03 to 12-04 (commit 104c9c3)

The measured oracle with loop combinations (`oracle build` from 815f24d,
merged in PR #3): besides one config per (loop, U), every combination of U
across a function's candidate loops, when there are at most `--max-combos`
64 of them. Same setup as `../2026-11-30-polybench-9c0cc32`: PolyBench/C
4.2.1-beta, LARGE, `-march=cascadelake`, LLVM 23.1.4 release archive, mca
decisions at λ = 0, 30 interleaved rounds pinned to CPU 3 on `ssh-linux2`.

- **Kernels.** The 13 kernels with combination configs: each has one kernel
  function with two candidate loops, 5 × 5 = 25 combinations. Of the other 17,
  eight have one candidate loop and nine have more than 64 combinations
  (3mm 125 to deriche 15,625). Their oracle is the per-loop one, so
  `../2026-11-30-polybench-9c0cc32` stands for them.
- **Same code as 9c0cc32.** Between 9c0cc32 and 104c9c3 the plugin and the
  pipeline are unchanged. `loops.json`, the mca rows of `predictions.csv`
  and `decisions-mca.txt` are identical to the 9c0cc32 run for all 13
  kernels. The assembly differs only in the build directory recorded in the
  debug line tables.
- **Hosts.** `run-static.sh` (sweep, decide, oracle build, check) ran on
  `ssh-linux1`, the same Cascade Lake model and LLVM install, while another
  session timed on linux2. Its output directory was copied to linux2 at the
  same path, and `run-time.sh` ran there. The logs are `run-*.log`.
- **Correctness.** All 375 distinct executables in the `check.csv` files
  match `-O0` on MEDIUM with `POLYBENCH_DUMP_ARRAYS`.
- **Timing.** 12,480 runs from 23:16 MST on 12-03 to 21:42 on 12-04
  (22.4 h). The 1-minute load had a median of 2.0 (5th–95th percentile
  1.3–5.6, maximum 18.1). From about 14:00 on 12-04 the UBC SSH servers
  refused connections for over a day; the run, under `setsid nohup`, was not
  affected (linux2 did not reboot).

Each kernel's directory holds the same files as in the 9c0cc32 results.
`configs.csv` and `summary*.csv` have a `combo` column (`3:16 4:16`).
`summary-final.csv` lists every config, because the final session's
`oracle build --decisions` rewrites `configs.csv`. Only the `O3`,
`nounroll` and `decisions-*` rows were timed there; the others have n = 0.

## Final session

Ratio to `-O3` (95% bootstrap CI) from `summary-final.csv`. *Oracle U* is
`decisions-oracle.txt`; `(-O3)` means it is empty. The per-loop oracle
column is `decisions-oracle` in the 9c0cc32 run's final session.

| kernel | `-O3` median (s) | combined oracle | oracle U | per-loop oracle (9c0cc32) | decisions-mca |
| :-- | --: | :-- | :-- | :-- | :-- |
| 2mm | 2.693 | 1.000 [0.887, 1.135] | (`-O3`) | 1.000 [0.776, 1.286] | 0.840 [0.756, 0.960] |
| atax | 0.006423 | 1.000 [0.961, 1.045] | (`-O3`) | 1.000 [0.983, 1.017] | 1.023 [0.991, 1.060] |
| cholesky | 1.986 | 0.915 [0.733, 0.994] | L5=2, L6=2 | 1.000 [0.802, 1.245] | 0.965 [0.759, 1.158] |
| doitgen | 0.4964 | 1.000 [0.990, 1.010] | (`-O3`) | 1.000 [0.993, 1.007] | 1.020 [1.003, 1.031] |
| durbin | 0.002906 | 1.000 [0.976, 1.024] | (`-O3`) | 1.000 [0.986, 1.014] | 0.982 [0.964, 1.019] |
| gemm | 0.3548 | 0.990 [0.976, 1.016] | L3=16, L4=16 | 1.000 [0.990, 1.011] | 1.000 [0.988, 1.019] |
| heat-3d | 2.065 | 1.000 [0.820, 1.217] | (`-O3`) | 1.000 [0.830, 1.202] | 0.884 [0.764, 1.121] |
| jacobi-1d | 0.000326 | 1.000 [0.933, 1.069] | (`-O3`) | 1.020 [0.951, 1.272] | 1.006 [0.937, 1.050] |
| jacobi-2d | 1.419 | 1.000 [0.884, 1.123] | (`-O3`) | 1.000 [0.762, 1.267] | 0.992 [0.870, 1.159] |
| lu | 6.982 | 1.000 [0.972, 1.030] | (`-O3`) | 0.886 [0.859, 0.930] | 0.911 [0.895, 0.950] |
| mvt | 0.0262 | 1.000 [0.962, 1.040] | (`-O3`) | 1.000 [0.958, 1.044] | 0.956 [0.926, 0.984] |
| syr2k | 5.133 | 1.000 [0.942, 1.064] | (`-O3`) | 1.000 [0.955, 1.047] | 1.051 [0.969, 1.103] |
| syrk | 0.4848 | 1.000 [0.957, 1.045] | (`-O3`) | 1.000 [0.960, 1.039] | 0.982 [0.941, 1.016] |

Geometric mean over the 13 kernels: combined oracle 0.992, per-loop oracle
(9c0cc32) 0.992, decisions-mca 0.968.

## Findings

- **Combinations found two oracles the per-loop search missed.** gemm: both
  kernel loops at U=16, 0.984 [0.968, 0.9996] in the main session, which
  confirms the 2026-11-13 observation that motivated combinations. In the
  final session it re-times at 0.990 with a CI containing 1. cholesky:
  loops 5 and 6 at U=2, 0.915 [0.733, 0.994] in the final session.
- **The selection rule can discard a winner (lu).** In a function with
  combinations, the oracle takes the config with the fastest median and
  keeps it only if its CI is below 1. lu's fastest, L5-U2+L6-U2 (0.893
  [0.826, 1.021]), fails that test, so lu falls back to `-O3`. Yet
  L5-U16+L6-U2 (0.910 [0.855, 0.998]) passes it, and the 9c0cc32 per-loop
  oracle's L5-U16 re-timed at 0.886. A rule that picks among the configs
  whose CI is below 1, or ranks by the CI's upper bound, would not lose lu.
- **The oracle is conservative under noise.** Several kernels have a best
  combination 2–9% faster than `-O3` whose CI still reaches above 1 (2mm
  0.910, heat-3d 0.923 with both loops at U=16, mvt 0.979, syrk 0.982).
- **mca beats the oracle on several kernels.** In the final session,
  `decisions-mca` is below 1 with the whole CI on 2mm (0.840), lu (0.911)
  and mvt (0.956). For 2mm and mvt the oracle's main session could not
  separate any config from `-O3`. So "headroom captured" against this
  oracle is not well defined on these kernels, and session-to-session drift
  (±1–4% on gemm) is the same size as many of the effects.
