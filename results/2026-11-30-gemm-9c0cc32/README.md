# gemm, 2026-11-30 (per-instance scoring, commit 9c0cc32)

PolyBench/C 4.2.1-beta `gemm`, LARGE dataset, `-march=cascadelake`, LLVM 23.1.4
release archive (sha256 25d814fd…f6f9f3), on `ssh-linux2`. Advisor at commit
`9c0cc32`: U is applied to each loop's main (vector) body only, and `-O3`'s own
factor is measured. `run-gemm.sh` is the exact command sequence.

- **Sweep**: `predictions.csv` now has one row per loop instance (`role`), plus
  `weighted_cycles_per_orig_iter` and `coverage` on main rows. Only `mca` was
  run; there are no Ithemal rows.
- **Oracle**: 30 interleaved rounds pinned to CPU 3, in two sessions:
  `runs.csv` / `summary.csv` (per-(loop, U) configs) and `runs-final.csv` /
  `summary-final.csv` (O3, nounroll, the oracle and mca decisions).
  `check.csv`: every executable matches `-O0` on MEDIUM.
- The 1-minute load was 2.3–3.2 during timing, compared with 1.3–1.7 on
  2026-11-13.

## Compared with 2026-11-13-gemm

Ratio to `-O3` (95% bootstrap CI), with `.text` bytes:

| config | 11-13 (U on every instance) | 11-30 (U on main body only) |
|---|---|---|
| nounroll | 1.107 [1.092, 1.134] 2520 B | 0.999 [0.989, 1.021] 2664 B |
| L3-U1 | 1.048 [1.030, 1.064] 2840 B | 1.041 [1.029, 1.059] 2840 B |
| L3-U2 | 1.043 [1.025, 1.056] 2936 B | same code as O3 |
| L3-U4 | 1.054 [1.034, 1.072] 3080 B | 1.039 [1.022, 1.059] 3080 B |
| L3-U8 | 1.063 [1.041, 1.077] 3416 B | 1.042 [1.024, 1.065] 3416 B |
| L3-U16 | 1.008 [0.983, 1.028] 3912 B | 0.989 [0.972, 1.012] 3912 B |
| L4-U1 | 1.122 [1.103, 1.138] 2616 B | 1.041 [1.026, 1.054] 2808 B |
| L4-U2 | 1.001 [0.986, 1.011] 2792 B | same code as O3 |
| L4-U4 | 1.052 [1.035, 1.067] 3080 B | 1.041 [1.026, 1.056] 3160 B |
| L4-U8 | 1.046 [1.027, 1.067] 3672 B | 1.029 [1.009, 1.041] 3640 B |
| L4-U16 | 1.009 [0.988, 1.022] 4872 B | 1.003 [0.991, 1.020] 4616 B |
| decisions-oracle | O3 (empty) | O3 (empty) |
| decisions-mca | 1.120 [1.100, 1.141] 2760 B | 0.998 [0.987, 1.010] 2904 B |

- With U limited to the main body, `L3-U2` and `L4-U2` compile to the same
  code as `-O3`, so the per-loop sweep now contains `-O3` itself.
- The 11–12% slowdowns of nounroll, L4-U1 and decisions-mca on 11-13 came from
  unrolling the epilogues less than `-O3` does, not from the main body. Now
  only the main body changes, and nounroll and decisions-mca (loops 3 and 4
  both at U=1) are no different from `-O3`.
- No single-loop change beats `-O3`, so `decisions-oracle.txt` is empty again.
- The effects don't add up. L3-U1 and L4-U1 are each 4% slower than `-O3`, yet
  setting both together (decisions-mca) costs nothing. Also, on 11-13, L3-U2
  differed from `-O3` only in its epilogue code, which runs 12 of 1100
  iterations, and it was still 4% slower. Changes that small to the work done
  can't explain 4%, so the gap is probably code placement (e.g. loop or branch
  alignment) rather than the unroll factor. This hasn't been verified yet.
- llvm-mca predicts 0.25 cycles per source iteration at every U, so its
  decisions are U=1 by the tie rule.
