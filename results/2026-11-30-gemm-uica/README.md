# gemm, 2026-11-30 (uiCA CLX and SKL)

uiCA rows for gemm, and the uiCA `SKL`-vs-`CLX` gap promised for risk 2 in the
proposal. Sweep only; nothing was timed. `run-gemm-uica.sh` is the exact
command sequence.

- **Sweep** on the Mac, `--models mca,uica,uica-skl --target
  x86_64-apple-macos13`, Homebrew LLVM 23.1.6, advisor at `9c0cc32` plus the
  uiCA model. uiCA is at commit `6ebeeab`, with uops.info's `instructions.xml`
  sha256 `e5e702ca…677ab3` (fetched 2026-12-01 UTC; uops.info does not
  version it).
- **Same blocks as Ithemal.** Every body in every variant is byte-identical to
  the `2026-11-30-gemm-ithemal-9c0cc32` sweep's, and the `mca` rows match too.
  `models-per-body.csv` puts mca, uiCA CLX, uiCA SKL and Ithemal side by side,
  with the SKL/CLX ratio.
- **Scoring.** Branches are stripped, as for Ithemal, so uiCA runs in its
  unrolled (BHive) mode. Full-precision TP comes from `runSimulation`, not
  `-TPonly`'s two decimals.

## SKL vs. CLX (risk 2)

| | bodies | scored by CLX | scored by SKL | SKL/CLX on bodies both score |
|---|---|---|---|---|
| all loops | 42 | 33 | 23 | 1.000 on all 23 |
| kernel loops 3, 4 | 18 | 18 | 18 | 1.000 on all 18 |

- **The gap is zero.** On every body both arches score, including all 18
  kernel bodies, SKL and CLX predict the same cycles. The two tables differ in
  4120 of 5239 entries, including the FMA, `add` and `cmp` forms used here, so
  this isn't a no-op flag. Keeping the back-edge (loop mode, where CLX also
  enables the LSD) still gives identical SKL and CLX numbers for loops 3 and 4.
- **What does separate the two targets is AVX-512, not the core.** SKL is
  client Skylake (XED chip `SKYLAKE`), which has no EVEX. The init and print
  loops 0, 1 and 2, and loop 5 at U16, are AVX-512, and SKL reports them
  `undecodable`. Ithemal can't score the same bodies (its DynamoRIO tokenizer
  can't decode EVEX), so for gemm the Skylake proxy costs coverage on non-kernel
  loops, and nothing on the kernel.
- **CLX's 9 unscored bodies** are all in loops 0, 1, 2 and 5. They contain EVEX
  `vpmuludq xmm16+` or `mulx`, which CLX's uops.info tables don't have; uiCA
  would count them as zero uops.

## uiCA's decisions

Predicted cycles per source iteration (weighted over the instances), main rows:

| loop | model | U1 | U2 (= O3) | U4 | U8 | U16 |
|---|---|---|---|---|---|---|
| 3 | mca | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| 3 | uica (CLX = SKL) | 0.254 | 0.272 | 0.291 | 0.303 | 0.309 |
| 3 | ithemal | 0.260 | 0.268 | 0.246 | 0.172 | 0.086 |
| 4 | mca | 0.250 | 0.250 | 0.250 | 0.250 | 0.250 |
| 4 | uica (CLX = SKL) | 0.375 | 0.395 | 0.433 | 0.451 | 0.460 |
| 4 | ithemal | 0.316 | 0.316 | 0.310 | 0.172 | 0.086 |

- `decisions-uica.txt` and `decisions-uica-skl.txt` are the same: U=1 for
  loops 3 and 4. That is mca's kernel decision too, which measured 0.998
  [0.987, 1.010] of `-O3` in `2026-11-30-gemm-9c0cc32`. mca gets there only
  through the tie rule, but uiCA strictly prefers U=1.
- **Why uiCA penalizes unrolling.** From U4 up, uiCA's bottleneck for these
  bodies is the predecoder: 16 bytes per cycle of legacy decode, for VEX
  instructions that average ~9.6 bytes. The port bound alone is 64 cycles at
  U16 for loop 3, the same 0.25 per source iteration mca gives. So unrolling
  only adds bytes to fetch. Loop mode moves these numbers by at most one
  cycle at U≥8, so stripping the branch doesn't cause it.
- The three models disagree on the sign of the slope: mca is flat, uiCA
  rises with U, and Ithemal falls like 22/U (its saturation). On 11-30 the
  measured times for single-loop changes were all within about 4% of `-O3`,
  with no U beating it.
