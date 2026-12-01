# Ithemal in and out of its training range, all of PolyBench (2026-11-30)

The check-in promised an Ithemal variant that only scores bodies within BHive's
size range, and to report saturation and EVEX coverage as results. This is
that run. All of it is static: sweeps and decisions only, nothing timed.

- **Setup.** Mac, Homebrew LLVM 23.1.6, plugin and advisor at commit `5b1e460`
  (9c0cc32 plus `ithemal-147` and `coverage`), `ithemal:skl` image. All 30
  PolyBench/C 4.2.1-beta kernels, LARGE, `-march=cascadelake`,
  U ∈ {1, 2, 4, 8, 16}, models `mca,ithemal,ithemal-147`. `run.sh` is the
  exact command sequence, and the whole suite takes about 7 minutes.
- **`ithemal-147`** is Ithemal restricted to bodies of at most 147 B with the
  jumps stripped. Over BHive's 314,876 Skylake blocks, the median is 15 B and
  the p99 is 147 B (recomputed from `third_party/bhive`). Larger bodies are
  `out-of-range`, and `decide` picks U* among the in-range factors.
- **Files.** `coverage.csv` holds the counts per kernel and in total.
  `suite/<kernel>/` has `predictions.csv` (with the new `bhive_insts`,
  `bhive_bytes` and `evex` columns), `decisions-ithemal.txt`,
  `decisions-ithemal-147.txt`, `loops.json`, `config.json`, and the
  U-variant bodies in `U*/blocks/`. `analysis/` holds the scripts behind the
  numbers below.

Counts are per body *as `decide` sees it*: one per (loop, U variant,
instance). The `O3` variant is left out, since it repeats one of the U
variants. An epilogue that doesn't change with U is counted once per U.

## Results over the suite

1056 bodies, of 158 loops with a main body. `coverage.csv`, total rows:

| model | size | bodies | with EVEX | scored | unscored, EVEX | unscored, no EVEX | out of range | saturated | at ceiling |
|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ithemal | ≤147 B | 450 | 78 | 289 | 78 | 83 | 0 | 0 | 53 |
| ithemal | >147 B | 606 | 230 | 284 | 230 | 92 | 0 | 54 | 182 |
| ithemal | all | 1056 | 308 | 573 | 308 | 175 | 0 | 54 | 235 |
| ithemal-147 | all | 1056 | 308 | 289 | 78 | 83 | 606 | 0 | 53 |
| mca | all | 1056 | 308 | 1056 | 0 | 0 | 0 | 19 | — |

**EVEX coverage.** Ithemal fails on all 308 bodies with an EVEX-encoded
instruction (29%), and scores none of them. EVEX is detected from `llvm-mc`'s
encodings (opcode escape 0x62), which also catches AVX-512VL on `xmm`/`ymm`
registers. 283 of the 308 are in `init_array`, where the vectorized index
arithmetic (`(i*j+1) % n` and the like) uses the AVX-512DQ/VL 64-bit
`vpmullq` and the `vpmovqd` narrowing. Only 4 of the 70 kernel loops are hit,
with 25 of their 495 bodies (5%). In those loops `decide` keeps `-O3`'s choice.

**The other unscored bodies are calls, not EVEX.** All 175 contain a `call`.
They are all `print_array`'s `fprintf` loops: one per kernel, and two or
three in bicg, fdtd-2d, gramschmidt and mvt, which print several arrays.
BHive has no calls.
`analysis/probe_call.py` checks this on gemm's `print_array` body: with its
calls (75 B) Ithemal gives `fail`, with the calls removed (65 B) it gives
4.31 cycles, and a lone `callq` also gives `fail`. The check-in attributed all
of gemm's unscored loops to EVEX, but its loop 5 (`print_array`) fails because
of its calls.

**Saturation.** This is counted two ways:

- *Saturated* means predicted below `bhive_insts / 4`. Skylake and Cascade
  Lake rename 4 fused uops a cycle, and every instruction takes a slot, so no
  block can run that fast. This is a lower bound on saturation. 54 Ithemal
  predictions break it, all on bodies over 147 B. They range from 0.20 to
  0.90 of the bound (median 0.68). 51 of the 54 are in kernel loops.
- *At the ceiling* means within 5% of Ithemal's ~22 cycles. This is an upper
  bound, since a block can really take that long. 235 of 573 scored bodies
  (41%) are at the ceiling. In kernel loops it's 185 of 470 (39%).

| `bhive_bytes` | scored | at ceiling |
|---|--:|--:|
| ≤ 64 | 131 | 2 |
| 65–100 | 57 | 4 |
| 101–147 | 101 | 47 |
| 148–300 | 170 | 77 |
| > 300 | 114 | 105 |

The ceiling is ~22 *predicted cycles*, not a byte count. The 147-B limit
removes every impossible prediction, but almost half of the bodies just under
it already sit at the ceiling. `analysis/probe_prefix.py` shows this on gemm's
loop 4 scalar remainder: five independent load–mul–fma–store groups, 138 B.
Scoring its first k groups:

| k | insts | bytes | Ithemal | llvm-mca | rename bound |
|--:|--:|--:|--:|--:|--:|
| 1 | 6 | 37 | 5.83 | 1.50 | 1.50 |
| 2 | 10 | 63 | 11.35 | 3.00 | 2.50 |
| 3 | 14 | 89 | 19.10 | 4.50 | 3.50 |
| 4 | 18 | 115 | 21.58 | 6.00 | 4.50 |
| 5 | 22 | 138 | 21.79 | 7.50 | 5.50 |

llvm-mca grows by 1.5 cycles per group, from its load ports. Ithemal grows
about 4× faster, then flattens at 115 B, inside the range.

**llvm-mca is not immune to the bound either.** It breaks it on 19 bodies, but
only just (0.87–0.99 of the bound). Its Cascade Lake model dispatches 6 uops a
cycle (`Dispatch Width: 6`), for example 4.99 uops/cycle on floyd-warshall's
scalar remainder, while the real rename stage takes 4.

**Decisions.** Here is what restricting the range does to U*:

| model | loops decided | U* |
|---|--:|---|
| ithemal | 69 | U16: 65, U8: 1, U4: 2, U2: 1 |
| ithemal-147 | 73 | U1: 42, U2: 23, U4: 8 |

Full-range Ithemal picks U=16 for 94% of the loops it decides, which is the
22/U effect from the check-in. In range, it never goes past U=4. The in-range
set is small: the largest in-range U per loop is 1 for 52 loops, 2 for 49,
4 for 39 and 8 for 8, and 10 loops have no in-range factor at all. So
`ithemal-147` chooses among {1, 2} for most loops, and that restriction alone
pulls U* down. Of the 70 kernel loops, `ithemal-147` decides 64.

## gemm

`suite/gemm/predictions.csv` is byte-identical to a separate gemm sweep made
the same way. Over its 35 bodies, Ithemal scores 15, 15 are unscored with EVEX
(loops 0–2, `init_array`), and 5 are unscored because of calls (loop 5).
Saturated: 3 (L3 U16, L4 U8, L4 U16). At the ceiling: 9, including the 138-B
L4 scalar remainder at every U.

| loop | U in range | `ithemal` U* | `ithemal-147` U* | llvm-mca U* |
|---|---|--:|--:|--:|
| 3 | 1, 2 | 16 | 1 | 1 |
| 4 | 1 | 16 | 1 | 1 |

`decisions-ithemal-147` gives the kernel loops the same factors as
`decisions-mca` (0.998 [0.987, 1.010] × `-O3` on linux2,
`2026-11-30-gemm-9c0cc32`). It is not the same executable, though. mca also
sets loops 0, 1, 2 and 5, and since `init_array`, `kernel_gemm` and
`print_array` are all inlined into `main`, the kernel loops end up with
different registers and spill slots. That timing therefore isn't carried over,
and `decisions-ithemal-147` hasn't been timed yet.

## Reproducing the analysis

From `advisor/`:

```sh
python3 -m unroll_advisor coverage ../results/2026-11-30-ithemal-in-range/suite/* --csv /tmp/coverage.csv
python3 ../results/2026-11-30-ithemal-in-range/analysis/suite_detail.py ../results/2026-11-30-ithemal-in-range/suite
python3 ../results/2026-11-30-ithemal-in-range/analysis/kernel_scope.py ../results/2026-11-30-ithemal-in-range/suite
# Need LLVM_BIN and the ithemal:skl image:
PYTHONPATH=. python3 ../results/2026-11-30-ithemal-in-range/analysis/probe_call.py out/gemm/U1/blocks/L5.s
PYTHONPATH=. python3 ../results/2026-11-30-ithemal-in-range/analysis/probe_prefix.py out/gemm/U1/blocks/L4-scalar-remainder.s
```
