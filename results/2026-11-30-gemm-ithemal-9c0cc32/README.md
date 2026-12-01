# gemm, 2026-11-30 (Ithemal, per-instance scoring, commit 9c0cc32)

Ithemal rows and timing for the `2026-11-30-gemm-9c0cc32` run, which scored only with `mca`.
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
- **Timing** on `ssh-linux1`, not linux2: linux2 was busy timing the full-suite
  run, and only one session times there at a time. linux1 is the same model
  (Cascade Lake KVM guest, 8 vCPUs) with the same LLVM 23.1.4, PolyBench and
  glibc 2.39. The configs rebuilt there have the same assembly hashes as on
  linux2, and `oracle check` passes 12/12 again. There were 30 interleaved
  rounds pinned to CPU 3, and the 1-minute load was 1.27–1.41. Results are in
  `runs-ithemal.csv` / `summary-ithemal.csv`.

Ratio to `-O3` (median 0.350 s; 95% bootstrap CI), with `.text` bytes:

| config | linux1, 11-30 | linux2, 11-30 (`2026-11-30-gemm-9c0cc32`) |
|---|---|---|
| nounroll | 0.984 [0.962, 1.013] 2664 B | 0.999 [0.989, 1.021] |
| decisions-mca (L3, L4 at U=1) | 0.987 [0.962, 1.010] 2904 B | 0.998 [0.987, 1.010] |
| decisions-ithemal (L3, L4 at U=16) | 0.985 [0.965, 1.013] 5720 B | — |

- Ithemal's decisions are no different from `-O3`: the CI contains 1, and
  they take 2× the `.text`. The 2.5% win at the check-in (0.975 [0.961,
  0.985], 2026-11-13) disappears once U applies only to the main body.
- On this host, nounroll, mca and Ithemal are all about 1.5% below `-O3`, with
  overlapping CIs. Since this includes nounroll, the shift looks like a
  host or run effect rather than an unroll-factor effect.
