# uiCA over all of PolyBench (2026-12-03)

The uiCA counterpart of `../2026-11-30-ithemal-in-range`: every kernel swept
with uiCA at `-arch CLX` and `SKL`, U* decided with each, and coverage counted.
All of it is static: sweeps and decisions only, nothing timed.

- **Setup.** Mac, Homebrew LLVM 23.1.6, plugin and advisor at `104c9c3`
  (main, with the uiCA model and `coverage`) plus the `predict.py` fix below.
  uiCA at `6ebeeab`, with the `instructions.xml` in
  `../../uica/instructions.xml.sha256`. All 30 PolyBench/C 4.2.1-beta kernels,
  LARGE, `-march=cascadelake`, U ∈ {1, 2, 4, 8, 16}, models
  `mca,uica,uica-skl`, decisions at λ = 0 for all three. `run.sh` is the exact
  command sequence (about 7 minutes).
- **Same blocks as Ithemal.** For all 30 kernels, `loops.json` and every
  `U*/blocks` directory are byte-identical to the Ithemal suite's, and so are
  all 1266 `mca` rows. gemm's `uica` and `uica-skl` rows and decisions are
  identical to `../2026-11-30-gemm-uica`.
- **Files.** `coverage.csv` holds the counts per kernel and in total.
  `suite/<kernel>/` has `predictions.csv`, `decisions-{mca,uica,uica-skl}.txt`,
  `loops.json`, `config.json`, `timings.csv` and the U-variant bodies in
  `U*/blocks/`. `analysis/` holds the scripts behind the numbers below.

Counts are per body as `decide` sees it, as in the Ithemal suite: one per
(loop, U variant, instance), with `O3` left out.

## Fix: `predict.py` lost results at `-arch SKL`

The first run stopped at 2mm: `predict.py: no prediction for 1 of 42 blocks`.
At `SKL`, XED writes `ERROR: GENERAL_ERROR Could not decode …` to fd 1 from C,
once per EVEX instruction. The worker processes share stdout with the result
lines, so the two interleave. For 2mm, one result came out as
`ERROR: GENERAL_ERROR488b3b…,5.0`, and its block had no line. The workers now
point fd 1 at stderr. A corrupted line can't pass as a wrong number: the hex
stops matching, or the value stops parsing, and the sweep fails. So earlier
uiCA results (gemm) are unaffected, as the identical rows confirm.

## Coverage

`coverage.csv`, total rows, and `analysis/suite_detail.py`:

| model | bodies | scored | unscored, EVEX | unscored, no EVEX | kernel-loop bodies scored |
|---|--:|--:|--:|--:|--:|
| mca | 1056 | 1056 | 0 | 0 | 495 of 495 |
| uica (CLX) | 1056 | 924 | 89 | 43 | 495 of 495 |
| uica-skl | 1056 | 705 | 308 | 43 | 470 of 495 |
| ithemal (for reference) | 1056 | 573 | 308 | 175 | 470 of 495 |

- **uiCA CLX scores every kernel-loop body.** Its 132 unscored bodies are all in
  `init_array` and `print_array` (`analysis/unscored.py`):
  - 89 EVEX bodies in `init_array`. 86 contain EVEX `vpmuludq`, mostly
    alongside `vpmullq` and `vpmovqd`, which uiCA's CLX tables lack in these
    forms. The other 3 have some other EVEX instruction that is missing.
  - 43 `print_array` bodies, with `call` (all 43) and `mulx` (33).
- **uica-skl** loses all 308 EVEX bodies, since client Skylake has no AVX-512.
  That is the same set Ithemal loses, including the 25 kernel-loop bodies in
  4 kernel loops, which `decide` leaves at `-O3`'s choice.
- Neither uiCA arch saturates a body or has a ceiling, so those columns are 0.

## SKL vs. CLX (risk 2)

**The gap is zero over the whole suite.** On the 705 bodies both arches score,
470 of them in kernel loops, the two predict the same cycles. The 66 kernel
loops both decide get the same U*. As for gemm, the Skylake proxy costs
coverage (EVEX), not accuracy on what it scores.

## Decisions

| model | loops decided (all) | kernel loops decided | kernel-loop U* |
|---|--:|--:|---|
| mca | 158 | 70 | U1: 58, U2: 3, U4: 5, U16: 4 |
| uica | 95 | 70 | U1: 58, U2: 6, U4: 3, U8: 1, U16: 2 |
| uica-skl | 70 | 66 | U1: 58, U2: 3, U4: 3, U8: 1, U16: 1 |

`decide` leaves a loop at `-O3`'s choice when the model can't score some U,
which is why uiCA decides fewer of the `init`/`print` loops.

- **Against `-O3`.** On the 70 kernel loops, uiCA's U* is below `-O3`'s own
  factor for 53, equal for 10 and above it for 7. Most often `-O3` uses
  2 (15 loops), 5 (12) or 8 (9), and uiCA picks 1.
- **Against mca.** uiCA and mca agree on 57 of 70 kernel loops. uiCA/mca per
  kernel main body has a median of 1.00 (p10 1.00, p90 1.68): the two mostly
  agree on cycles, and where they differ uiCA is higher.
- **The 13 disagreements** (uiCA cycles per source iteration, U1 → U16):

| kernel | loop | mca U* | uica U* | uica U1, U2, U4, U8, U16 |
|---|--:|--:|--:|---|
| adi | 1 | 1 | 4 | 8.00, 8.16, 6.80, 9.44, 9.73 |
| adi | 3 | 1 | 4 | 8.00, 8.00, 6.80, 10.97, 11.86 |
| deriche | 1 | 4 | 1 | 8.00 at every U |
| deriche | 4 | 4 | 1 | 8.00 at every U |
| deriche | 5 | 2 | 1 | 8.00 at every U |
| durbin | 2 | 4 | 1 | 0.394, 0.430, 0.438, 0.457, 0.472 |
| fdtd-2d | 3 | 1 | 2 | 0.543, 0.516, 0.540, 0.588, 0.609 |
| floyd-warshall | 1 | 16 | 1 | 0.188, 0.199, 0.208, 0.218, 0.231 |
| gemver | 1 | 1 | 2 | 0.504, 0.500, 0.510, 0.559, 0.568 |
| gramschmidt | 5 | 16 | 2 | 2.75, 2.50, 2.56, 2.53, 2.52 |
| heat-3d | 1 | 1 | 4 | 1.765, 1.741, 1.688, 1.734, 1.738 |
| nussinov | 2 | 4 | 8 | 3.00, 2.01, 1.99, 1.494, 1.493 |
| syrk | 3 | 4 | 2 | 0.757, 0.750, 0.750, 0.750, 0.750 |

  Several of these are within a few percent across U, where `decide`'s tie
  rule (smallest U within `TIE` of the best) settles them. deriche is flat at
  8 cycles: a latency-bound recurrence, where uiCA ties at every U and mca does
  not. floyd-warshall and durbin rise with U, the predecoder effect seen on
  gemm. adi's U4 minimum and nussinov's drop at U8 are the largest predicted
  wins.

None of these decisions has been timed. `../2026-11-30-polybench-9c0cc32`
timed every (kernel loop, U) as a single-loop config on linux2, so each
disagreement's U* has a timing there, once its loop IDs are checked against
that run's linux-targeted `loops.json`. `decisions-uica` as a whole
executable hasn't been built or timed.

## Reproducing the analysis

From `advisor/`:

```sh
python3 -m unroll_advisor coverage ../results/2026-12-03-uica-suite/suite/* --csv /tmp/coverage.csv
python3 ../results/2026-12-03-uica-suite/analysis/suite_detail.py ../results/2026-12-03-uica-suite/suite
python3 ../results/2026-12-03-uica-suite/analysis/unscored.py ../results/2026-12-03-uica-suite/suite
```
