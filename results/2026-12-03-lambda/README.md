# The λ trade-off curve, all of PolyBench (2026-12-03 to 12-07)

The 100% goal's λ trade-off curve: speedup over `-O3` against `.text` size, for
each model, as the size penalty λ in
`U* = argmin cost(U) + λ·bytes(main body)` grows.

- **Grid.** λ ∈ {0, 1e-4, 3e-4, 1e-3, 3e-3, 0.01, 0.03, 0.1, 0.3} cycles per
  source iteration per byte. Per-loop breakpoints in U* run from about 1e-6 to
  0.25, and at 0.3 every scored loop is at U=1.
- **Models and predictions.** All 30 PolyBench/C 4.2.1-beta kernels, LARGE,
  `-march=cascadelake`. `mca` comes from the 9c0cc32 suite sweep on linux2
  (`../2026-11-30-polybench-9c0cc32`). `ithemal` and `ithemal-147` come from
  `../2026-11-30-ithemal-in-range`, and `uica` and `uica-skl` from
  `2026-12-03-uica-suite` (branch `worktree-uica-suite`, 66102ab). Those are
  Mac sweeps, but their `loops.json` match linux2's for every kernel (file
  basename, line, function, ID). `decide` is origin/main 104c9c3. Loops a
  model cannot score at some U keep `-O3`'s choice. ithemal-147 has no
  decisions for jacobi-2d, so that kernel is left out of its curve.
- **Build** (`run-static.sh`, linux1). Builds each kernel's decisions files,
  plus O3 and nounroll, from the suite sweep's `tagged.bc` with the new
  `oracle build --no-sweep`. 1,401 configs share 316 distinct executables, and
  all 316 match `-O0` on MEDIUM with `POLYBENCH_DUMP_ARRAYS` (`check.csv`).
- **Timing** (`run-time.sh`, linux2, CPU 3). 10 interleaved rounds per kernel
  in the `runs-lambda.csv` session: 3,160 runs from 11:54 to 19:19 MST on
  12-07. The 1-minute load had a median of 4.2 (5th–95th percentile 1.7–10.3,
  maximum 21.3), higher than in the 11-30 suite session (median 1.7).

## Files

| File | Contents |
| :-- | :-- |
| `<kernel>/decisions-<model>-l<λ>.txt` | the decisions at each λ |
| `<kernel>/configs.csv`, `check.csv` | builds (`.text`, assembly hash, `same_as`) and the `-O0` check |
| `<kernel>/runs-lambda.csv`, `summary-lambda.csv` | timing runs; median and ratio to O3 with a 95% bootstrap CI |
| `points.csv` | one row per kernel, model and λ (and nounroll): `.text` ratio, time ratio, CI |
| `curve.csv` | geometric means over the kernels: `.text` ratio and speedup per model and λ |
| `curve.py` | regenerates `points.csv` and `curve.csv` |

## The curve

From `curve.csv`: the geometric mean over the kernels of each ratio to `-O3`
(speedup = 1 / time ratio).

| λ | mca `.text` | mca speedup | ithemal `.text` | ithemal speedup | ithemal-147 `.text` | ithemal-147 speedup | uica `.text` | uica speedup | uica-skl `.text` | uica-skl speedup |
| --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: |
| 0 | 1.108 | 0.999 | 1.603 | 1.007 | 0.949 | 1.010 | 1.013 | 1.033 | 0.977 | 1.024 |
| 1e-4 | 1.026 | 1.001 | 1.448 | 1.009 | 0.949 | 1.010 | 0.971 | 1.024 | 0.977 | 1.023 |
| 3e-4 | 0.996 | 0.999 | 1.195 | 1.032 | 0.947 | 1.011 | 0.953 | 1.025 | 0.966 | 1.023 |
| 1e-3 | 0.955 | 1.024 | 1.138 | 1.015 | 0.943 | 1.010 | 0.950 | 1.018 | 0.966 | 1.022 |
| 3e-3 | 0.938 | 1.023 | 1.041 | 1.009 | 0.942 | 1.008 | 0.948 | 1.016 | 0.966 | 1.022 |
| 0.01 | 0.936 | 1.022 | 0.982 | 1.002 | 0.934 | 1.008 | 0.930 | 1.010 | 0.950 | 1.014 |
| 0.03 | 0.933 | 1.025 | 0.959 | 1.008 | 0.933 | 1.007 | 0.927 | 1.011 | 0.947 | 1.013 |
| 0.1 | 0.909 | 1.019 | 0.948 | 1.016 | 0.932 | 1.017 | 0.925 | 1.015 | 0.945 | 1.014 |
| 0.3 | 0.891 | 1.016 | 0.945 | 1.014 | 0.930 | 1.017 | 0.925 | 1.015 | 0.945 | 1.014 |

nounroll (every loop at U=1): `.text` 0.891, speedup 1.016. It is the same as
mca at λ=0.3, as it should be.

- **Size moves, time barely does.** λ shrinks `.text` steadily for every model
  (ithemal from 1.60× to 0.94×), but the speedups all stay within 0.999–1.033,
  and nounroll itself is 1.6% faster than `-O3`. Most of the curve is inside
  the noise listed below, so it shows the size cost of each model's choices
  more clearly than any time benefit.
- **ithemal at λ=0** inflates `.text` by 60% for a 0.7% speedup. This is
  saturation (`../2026-11-30-ithemal-in-range`): it picks U=16 almost
  everywhere. ithemal-147 never sees those bodies, so it starts near nounroll's
  size.
- **uica at λ=0** is the fastest point overall (1.033×) at about `-O3`'s size.

## Caveats

- **Noise.** With 10 rounds, per-kernel CIs are wide (see `points.csv`).
  gemm showed that code placement alone moves timings by about ±4%. Differences
  of 1–2% between geometric means are within that range.
- **Load.** This session ran at a higher load than the earlier suite sessions
  (median 4.2 against 1.7). Rounds are interleaved, so drift affects every
  config alike, but the spread is larger.
- **Whole-binary `.text`.** The size ratio includes `init_array` and
  `print_array`, which λ also changes; only the kernel is timed.
- **Mac predictions, linux2 builds.** Ithemal and uiCA scored Mac-targeted
  bodies (Homebrew LLVM 23.1.6) and the decisions were built from the linux2
  sweep (LLVM 23.1.4). The loop IDs match, and the mca rows matched for gemm,
  but the bodies the models scored are not guaranteed to be byte-identical to
  the ones built.
