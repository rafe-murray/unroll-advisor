# gemm, 2026-11-30 (Ithemal, per-instance scoring, commit 9c0cc32)

Ithemal rows for the `2026-11-30-gemm-9c0cc32` run, which scored only with `mca`.
`run-gemm-ithemal.sh` is the exact command sequence.

- **Sweep** on the Mac, `--models mca,ithemal --target x86_64-apple-macos13`,
  Homebrew LLVM 23.1.6 with the plugin built at `9c0cc32`: `predictions.csv`,
  `config.json`, `loops.json`, `timings.csv`. Loop IDs, functions and lines
  match the linux2 sweep. Loops 0–4 have the same `mca` rows as linux2.
  `print_array`'s loop 5 differs, since it uses the platform's `stderr`, but it
  isn't timed.
- **Ithemal coverage**: kernel loops 3 and 4 are scored at every U (coverage
  0.989). The `init_array` and `print_array` loops come back `unscored` (EVEX).
- **Decisions** (`decisions-ithemal.txt`, λ=0): U=16 for loops 3 and 4, as on
  2026-11-13. Predicted cycles per source iteration fall like 22/U (U8: 0.172,
  U16: 0.086), which is Ithemal's saturation again.
- **Build** on linux2: the Mac's `tagged.bc` targets macOS and links against
  `__stderrp`, so it can't be built on Linux. The executables come from a copy
  of the 11-30 linux2 sweep (same loop IDs) with the Mac's decisions added.
  `configs.csv`: `decisions-ithemal` is 5720 B of `.text`, against 2904 B for
  `-O3`. The other configs have the same sizes as on 11-30. `check.csv`: all 12
  distinct executables match `-O0` on MEDIUM.
- **Timing**: not run yet. linux2 is busy timing the full-suite run, and only
  one session times there at a time.
