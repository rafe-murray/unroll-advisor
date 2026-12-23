# All five advisors timed over PolyBench in one session (2026-12-10 to 12-11)

Every model's λ = 0 decisions and the oracle's, timed against `-O3` in a
single 30-round session per kernel, for all 30 PolyBench/C 4.2.1-beta
kernels. Before this run, uiCA's decisions had only the 10-round λ session
(`../2026-12-03-lambda`), and no session timed all five models together.
LARGE dataset, `-march=cascadelake`, LLVM 23.1.4 release archive, on
`ssh-linux2`.

- **Decisions.** `decisions-mca` and `decisions-oracle` from
  `../2026-11-30-polybench-9c0cc32` (linux2 sweep). `decisions-uica` and
  `decisions-uica-skl` from `../2026-12-03-uica-suite`, and
  `decisions-ithemal` and `decisions-ithemal-147` from
  `../2026-11-30-ithemal-in-range` (Mac sweeps). `same_loops.py` checked each
  Mac `loops.json` against linux2's before the Mac decisions were used; all
  30 kernels matched. jacobi-2d has no `decisions-ithemal-147`.
- **Build** (`run-uica.sh static`, linux1, log `run-uica-static.log`). Each
  kernel starts from the 9c0cc32 linux2 sweep and builds `O3`, `nounroll` and
  the six decisions files with `oracle build --no-sweep`. All 174 distinct
  executables match `-O0` on MEDIUM with `POLYBENCH_DUMP_ARRAYS`
  (`<kernel>/check.csv`). `nounroll` was built and checked but not timed
  (`--only '^(O3|decisions-.*)$'`); a decisions config that compiles to its
  executable shows `(= nounroll)` in `table.md`.
- **Timing** (`run-uica.sh time`, linux2, CPU 3, log `run-uica-time.log`).
  30 interleaved rounds per kernel in the `runs-uica.csv` session: 4,590
  runs from 22:43 MST on 12-10 to 08:39 on 12-11. The 1-minute load had a
  median of 1.5 (5th–95th percentile 1.2–2.5, maximum 4.5), the quietest
  of the PolyBench sessions.
- `finish.sh` ran detached on linux2, copied the results to `$HOME` and
  built `table.md` with `suite_table.py`.

## Results

`table.md` has every kernel. Geometric mean over the kernels of the ratio to
`-O3`, with a 95% bootstrap CI over kernels:

| config | kernels | time / `-O3` |
| :-- | --: | :-- |
| decisions-ithemal | 30 | 0.980 [0.960, 0.992] |
| decisions-mca | 30 | 0.981 [0.964, 0.996] |
| decisions-ithemal-147 | 29 | 0.987 [0.966, 0.998] |
| decisions-uica-skl | 30 | 0.988 [0.967, 1.001] |
| decisions-oracle | 30 | 0.990 [0.971, 1.006] |
| decisions-uica | 30 | 0.990 [0.968, 1.002] |

- **All six are within 2% of `-O3` and of each other**, and the oracle is
  no better than the advisors. The spread between configs is smaller than
  the session-to-session spread of one config (below).
- **Significantly slower than `-O3`:** mca (1.103) and uica (1.089) on
  syr2k, ithemal (1.052) and ithemal-147 (1.078) on ludcmp, and mca on
  doitgen (1.009). `../2026-12-10-failure-analysis` classes the syr2k loss
  (loop 3 at U=16) as memory-bound and the ludcmp loss (loop 6 at U=4) as
  model error, so these are predicted gains that failed, not noise.
- **lu** is 0.90–0.91 under every advisor and the oracle, as in every
  earlier session.

## Against the 10-round λ session

`compare_lambda.py . ../2026-12-03-lambda`: the same decisions files, timed
at λ = 0 in `../2026-12-03-lambda`.

| model | kernels | 10 rounds (λ session) | 30 rounds (this session) | median per-kernel change | largest change | 30-round ratio in 10-round CI |
| :-- | --: | --: | --: | --: | :-- | --: |
| mca | 30 | 1.001 | 0.981 | 1.7% | 2mm 0.730× | 30 of 30 |
| uica | 30 | 0.968 | 0.990 | 3.6% | jacobi-2d 1.471× | 28 of 30 |
| uica-skl | 30 | 0.977 | 0.988 | 1.9% | 2mm 1.211× | 29 of 30 |
| ithemal | 30 | 0.993 | 0.980 | 2.6% | fdtd-2d 0.547× | 29 of 30 |
| ithemal-147 | 29 | 0.991 | 0.987 | 1.7% | 2mm 1.211× | 29 of 29 |

uiCA's lead in the λ session (0.968, the fastest point on the curve) does
not survive: at 30 rounds it is 0.990, level with the oracle. The ordering of
the models changes between the two sessions while almost every 30-round
ratio stays inside the 10-round CI, so the λ session's differences between
models were noise.

## Files

`<kernel>/` holds `config.json`, `loops.json`, the six decisions files,
`configs.csv`, `check.csv`, `runs-uica.csv` and `summary-uica.csv`.
`run-uica.sh`, `same_loops.py`, `suite_table.py`, `finish.sh` and
`compare_lambda.py` are the scripts; `STATUS` is `finish.sh`'s completion
note. Executables and bitcode are not committed.
