# Decision quality of all five models over PolyBench (2026-12-10)

The proposal's decision-quality metrics for `mca`, `ithemal`, `ithemal-147`,
`uica` and `uica-skl` over the 30 PolyBench kernels. Nothing new was timed or
swept: everything comes from committed results, and `run.sh` regenerates every
file here in a few seconds on any host.

- **Loops.** The 70 kernel loops that `../2026-11-30-polybench-9c0cc32`
  timed at every U ∈ {1, 2, 4, 8, 16} (one `L<loop>-U<U>` config each, with
  every other loop at `-O3`'s choice, 30 rounds on linux2).
- **Predictions and decisions.** `mca` from that linux2 sweep. `ithemal` and
  `ithemal-147` from `../2026-11-30-ithemal-in-range`, and `uica` and
  `uica-skl` from `../2026-12-03-uica-suite`, both Mac sweeps. All decisions
  are at λ = 0 and are byte-identical to the `decisions-<model>-l0.txt` that
  `../2026-12-03-lambda` built and timed.
- **Pairing hosts.** `tau --timings` and `agree --o3-from` (new) read the
  Mac sweep's predictions or decisions and linux2's timings or `-O3` factors.
  Both exit unless the two `loops.json` name the same loops (ID, function,
  source basename, line, block count); all 30 kernels match for both Mac
  sweeps. `-O3`'s factors come from linux2, whose executables were timed:
  the Mac's LLVM (23.1.6) differs from linux2's in one loop, `symm`'s
  `init_array` loop 2, which it deletes.
- **Kernel timings.** `../2026-12-03-polybench-ithemal` (30 rounds: mca,
  ithemal, ithemal-147 and the oracle's decisions) and `../2026-12-03-lambda`
  (10 rounds, λ = 0: all five), and `../2026-12-10-polybench-uica` (30 rounds:
  all five, the oracle's decisions and nounroll).

## Files

| File | Contents |
| :-- | :-- |
| `run.sh` | the exact commands; add a timing session to `SESSIONS` and re-run |
| `quality.py` | U* against the best U, headroom captured, the tables in `summary.md` |
| `tau/<model>.{txt,csv}` | `python3 -m unroll_advisor tau` output, one row per loop |
| `agree/<model>.{md,csv}` | `python3 -m unroll_advisor agree` confusion matrix (kernel loops), one row per loop |
| `loops.csv` | per loop and model: `-O3`'s U, U*, measured best U, log2(U*/best U), τ-b, ratios, per-loop headroom and its status |
| `kernels.csv` | per session, kernel and model: ratio to `-O3`, the oracle config and ratio, kernel headroom and its status |
| `cdf.csv` | the CDF of log2(U*/U_oracle) per model, and of log2(U_O3/U_oracle) for `-O3` |
| `summary.md` | `quality.py`'s output, the tables below |

## Results

From `summary.md`. *τ loops* have predictions at two or more U; *decided* is
loops with a U* (the rest keep `-O3`'s choice). *Best U* is the U whose
`L<loop>-U` config had the fastest median (ties, from shared executables, go
to the smaller U). *U\* = -O3* counts loops where both give a factor. Headroom
cells are pooled / median (loops or kernels where it is defined).

| model | τ loops | τ undefined | mean τ-b | pooled τ-b | decided | U* = best U | within 2× | U* = -O3 | headroom, loops | headroom, kernels (lambda) | headroom, kernels (ithemal) | headroom, kernels (uica) |
| :-- | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: |
| mca | 70 | 45 | -0.041 | -0.015 | 70 of 70 | 17 (24%) | 31 (44%) | 10 of 70 (14%) | 0.33 / 0.34 (6) | -0.15 / -0.37 (8) | 0.13 / 0.01 (8) | 0.45 / 0.28 (8) |
| ithemal | 66 | 0 | 0.012 | 0.012 | 66 of 70 | 13 (20%) | 24 (36%) | 1 of 66 (2%) | 0.78 / 0.72 (6) | -0.67 / -0.15 (8) | 0.40 / 0.48 (8) | 0.64 / 0.39 (8) |
| ithemal-147 | 48 | 0 | 0.132 | 0.115 | 64 of 70 | 12 (19%) | 34 (53%) | 12 of 64 (19%) | 0.43 / 0.82 (6) | -0.25 / 0.00 (8) | 0.13 / 0.14 (8) | 0.39 / 0.40 (8) |
| uica | 70 | 39 | -0.016 | -0.011 | 70 of 70 | 16 (23%) | 36 (51%) | 10 of 70 (14%) | 0.61 / 0.82 (6) | 0.54 / 0.23 (8) | not timed | 0.49 / 0.18 (8) |
| uica-skl | 66 | 39 | -0.015 | -0.007 | 66 of 70 | 16 (24%) | 35 (53%) | 10 of 66 (15%) | 0.61 / 0.82 (6) | 0.56 / 0.52 (8) | not timed | 0.38 / 0.25 (8) |
| `-O3` | | | | | 70 of 70 | 11 (16%) | 31 (44%) | | 0 | | | |
| oracle, re-timed | | | | | | | | | | not timed | 0.47 / 0.38 (8) | 0.59 / 0.24 (8) |

### Kendall τ-b

**No model ranks the U of a loop better than chance.** Pooled τ-b is within
±0.02 of 0 for four models and 0.12 for `ithemal-147`. Three reasons:

- **mca and uiCA tie at every U.** For 45 (mca) and 39 (uiCA) of the 70 loops
  the model predicts exactly the same cycles per source iteration at all five
  U, so τ is undefined: in their steady-state model the bottleneck (ports or
  a loop-carried chain) costs the same per source iteration whatever U is, and
  the induction and branch overhead that unrolling removes is hidden behind
  it. `decide` breaks the tie to the
  smallest U, which is why both pick U=1 for 58 loops. On the loops where
  they do vary, their τ is still near 0.
- **Ithemal saturates.** It never ties, but it predicts a lower cost for
  larger bodies almost everywhere (`../2026-11-30-ithemal-in-range`), so it
  picks U=16 for 62 of its 66 decided loops whatever the measurements say.
- **ithemal-147** drops the bodies above 147 instructions, so its 48 τ loops
  have two or three U (U ≤ 4 or 8), and 16 loops with only U=1 in range get
  U=1 with no τ. Its higher τ is over these fewer, short-range pairs.
- **The measured side is mostly noise.** For 53 of the 70 loops, no U
  beats `-O3` with its whole 95% CI below 1, and for 11 more `-O3`'s own
  config is the fastest. Most loops' times are flat across U within noise,
  which caps any model's τ near 0.

### U* against the measured best U

`cdf.csv` holds the CDF of log2(U*/U_oracle) per model (plot 4 of the
proposal), with `-O3`'s own factor for comparison. Binned (`-O3`'s
non-power-of-two factors to the nearest power of two):

| model | loops | ≤ best/4 | best/2 | = best | 2 × best | ≥ 4 × best | median log2 |
| :-- | --: | --: | --: | --: | --: | --: | --: |
| `-O3` | 70 | 17 | 14 | 14 | 9 | 16 | 0 |
| mca | 70 | 34 | 13 | 17 | 1 | 5 | −1 |
| ithemal | 66 | 1 | 2 | 13 | 9 | 41 | +3 |
| ithemal-147 | 64 | 28 | 14 | 12 | 8 | 2 | −1 |
| uica | 70 | 32 | 17 | 16 | 3 | 2 | −1 |
| uica-skl | 66 | 30 | 16 | 16 | 3 | 1 | −1 |

mca, uiCA and `ithemal-147` sit below the best U (U=1 where the best is
2–16), and Ithemal above it (U=16 where the best is 1–8); `-O3` is spread on
both sides. Exactly right is 19–24% for every model, about the 20% of a random
pick among five U, and 16% for `-O3`. Within 2× of the best U, uiCA and
`ithemal-147` (51–53%) beat `-O3` (44%), mca matches it and full Ithemal
(36%) is below. Because the best U is mostly picked out of noise, these
percentages are weak evidence.

### Agreement with `-O3`

`agree/<model>.md`. The models rarely make `-O3`'s choice: 14–19% of loops
(2% for Ithemal). Only 48 of the 70 loops have an `-O3` factor in
{1, 2, 4, 8, 16} at all; the others are ×3, ×5, ×6, ×7 or ×10, which the
sweep can't express. mca, uiCA and `ithemal-147` choose a smaller U than
`-O3` for 51–54 loops, Ithemal a larger one for 62.

### Oracle headroom captured

(t_O3 − t_adv)/(t_O3 − t_oracle), on ratios to `-O3`. **It is undefined for
most loops and kernels**, and `loops.csv` and `kernels.csv` give the reason:

- **Per loop** (one session, `../2026-11-30-polybench-9c0cc32`): t_oracle is
  the fastest `L<loop>-U` config and t_adv the `L<loop>-U<U*>` config (or
  `-O3`, if the loop kept its choice). Defined only where the fastest config's
  CI is below 1: **6 of 70 loops** (deriche L4, gramschmidt L2, jacobi-1d L2,
  lu L5 and L6, nussinov L2). For 11 loops `-O3` is fastest (denominator ≤ 0),
  and for 53 the fastest config is within noise of `-O3`.
- **Per kernel**: t_oracle is the fastest config with CI below 1 in either
  oracle session (single loops, or for 13 kernels the combinations of
  `../2026-12-03-polybench-combos-104c9c3`), and t_adv the model's decisions
  in a later session. Defined for **8 of 30 kernels** (cholesky, deriche,
  doitgen, gemm, gramschmidt, jacobi-1d, lu, nussinov); for 21 the best
  config is within noise of `-O3`, and for floyd-warshall nothing beat
  it. This doitgen oracle (L0-U2+L1-U4, 0.987) is not the
  combinations session's `decisions-oracle`, which kept only the fastest
  median and so fell back to `-O3`; picking the fastest config whose CI is
  below 1 avoids losing lu the same way.

Per loop, where defined (r = ratio to `-O3`):

| kernel | loop | `-O3` U | best U (r) | mca | ithemal | ithemal-147 | uica | uica-skl |
| :-- | --: | --: | :-- | :-- | :-- | :-- | :-- | :-- |
| deriche | 4 | 4 | 1 (0.9567) | U4: 0.000 | U16: 0.383 | U1: 1.000 | U1: 1.000 | U1: 1.000 |
| gramschmidt | 2 | 10 | 16 (0.9700) | U1: 0.680 | U16: 1.000 | U1: 0.680 | U1: 0.680 | U1: 0.680 |
| jacobi-1d | 2 | 1 | 8 (0.9460) | U1: 0.000 | U16: 0.378 | U1: 0.000 | U1: 0.000 | U1: 0.000 |
| lu | 5 | 4 | 16 (0.9336) | U1: 0.970 | U16: 1.000 | U1: 0.970 | U1: 0.970 | U1: 0.970 |
| lu | 6 | 4 | 1 (0.9500) | U1: 1.000 | U16: 0.436 | U1: 1.000 | U1: 1.000 | U1: 1.000 |
| nussinov | 2 | 4 | 16 (0.8329) | U4: 0.000 | U16: 1.000 | U4: 0.000 | U8: 0.443 | U8: 0.443 |

Per kernel, where defined, in the 30-round ithemal session (the λ and uiCA
sessions' tables are in `summary.md`):

| kernel | oracle config (r) | mca | ithemal | ithemal-147 | oracle |
| :-- | :-- | --: | --: | --: | --: |
| cholesky | L5-U2+L6-U2 (0.9512) | -0.006 | -0.270 | -0.344 | 0.000 |
| deriche | L4-U1 (0.9567) | 0.025 | 0.109 | 0.367 | 0.552 |
| doitgen | L0-U2+L1-U4 (0.9872) | -1.031 | 0.555 | 0.102 | 0.000 |
| gemm | L3-U16+L4-U16 (0.9839) | -0.224 | 0.907 | 0.186 | 0.000 |
| gramschmidt | L2-U16 (0.9700) | -0.253 | 0.753 | 0.317 | 0.833 |
| jacobi-1d | L2-U8 (0.9460) | 0.057 | 0.833 | -0.317 | 0.344 |
| lu | L5-U16+L6-U2 (0.9104) | 0.771 | 0.407 | 0.731 | 0.881 |
| nussinov | L2-U16 (0.8329) | 0.082 | 0.411 | 0.000 | 0.411 |

- **Where headroom exists, it is usually at U=16 or U=1.** Three of the six
  loops are fastest at U=16, so Ithemal's saturation captures them in full,
  and two at U=1, which the tie-to-U=1 models capture. Per loop, Ithemal
  pools 0.78 and the others 0.33–0.61. This is a property of these six loops,
  not evidence that Ithemal ranks U well: its τ is 0.01.
- **The kernel-level numbers are mostly noise.** The oracle's own decisions,
  re-timed in the ithemal session, capture only 0.47 (pooled) of the headroom
  the oracle session measured: picking the fastest of many noisy configs
  inflates t_O3 − t_oracle (winner's curse), and timings drift ±1–4% between
  sessions. In the 10-round λ session the CIs are ±20–60% wide (gemm's
  `decisions-mca-l0` is 1.020 [0.523, 1.661]), and single kernels dominate the
  pooled values: ithemal's doitgen config came out at 1.605 there and 0.993 in
  the ithemal session, a headroom of −47 against 0.56. In the 30-round uiCA
  session, which times all five models and the oracle side by side, every
  model pools 0.38–0.64 and the re-timed oracle 0.59, so the ranking between
  models changes from one session to the next.

## Caveats

- **Mac predictions, linux2 timings.** Ithemal and uiCA scored Mac-targeted
  bodies; the loops match by ID, but the bodies are not guaranteed to be
  byte-identical to linux2's (as in `../2026-12-03-lambda`).
- **Per-loop headroom ignores other loops.** Each `L<loop>-U` config has the
  other loops at `-O3`'s choice, so it doesn't add up to the kernel's.
- **TSVC.** `../2026-12-08-tsvc-timing` has no per-test U1..U16 timings on
  main yet (only the Mac sweep and decisions), so per-test τ on TSVC is
  pending.
