# TSVC timing, all 36 programs (2026-12-08 to 12-10)

The TSVC programs from `llvm-test-suite` (`682520a`, 18 categories ×
`-dbl`/`-flt`), timed on `ssh-linux2` the way PolyBench was in
`../2026-11-30-polybench-9c0cc32`: a per-loop oracle session, then a final
session of `-O3` against the oracle's and every advisor's decisions. The
loop coverage of the same programs is in `../2026-12-03-tsvc`.

## Harness

`llvm-test-suite` builds TSVC with its timer disabled (`clock()` is defined
to 0 unless `USE_CLOCK`), and with `USE_CLOCK` each test prints its time as
`%.2f` of `clock() / 1e6`, 10 ms resolution. The driver's `--tsvc` builds add
`-DUSE_CLOCK -Dclock=ua_tsvc_clock` and `advisor/harness/tsvc_clock.c`,
which returns `CLOCK_MONOTONIC` nanoseconds, so the same `printf` prints each
test's wall time in ms with 10 µs resolution. `tsc.inc` is not modified.

A program runs its category's tests in turn, and each test function holds its
loop(s). So an executable with every kernel loop at U times every test at U
in one run, and the per-loop oracle needs 6 executables per program (`O3`,
`U1`…`U16`) instead of one per (loop, U). Kernel loops are the ones in test
functions; the harness (`set1d`, `check`, `init`, `main`, …) runs outside the
timed region and keeps `-O3`'s factor in the `U` configs. A test with several
innermost loops has them all at the same U, so its oracle is over those
diagonal assignments only (93 oracle tests hold 100 loops).

See the `TSVC` section of `advisor/README.md` for the commands.

## Setup

- **Programs run as `llvm-test-suite` runs them**: `tsc.c` advised, `dummy.c`
  plain `-O3`, C99, `-lm`, each program's own `RUN_OPTIONS` (e.g. `80000 14`)
  for the check and for timing. At those settings a program runs 0.25–5.1 s
  at `-O3` (58 s for all 36), and a test typically tens to hundreds of ms.
- **Toolchain.** linux2, LLVM 23.1.4 release archive, plugin built with
  g++ 13, `-march=cascadelake`, U ∈ {1, 2, 4, 8, 16}. Advisor at this branch
  (`4f6e3c3` when timed).
- **Sweeps.** linux2 swept every program with `--models mca` to build from
  (`linux2/<program>/predictions.csv`). The advisors' decisions come from a
  Mac sweep with the same `--tsvc` flags and all five models (`run-mac.sh`,
  `mac-sweep/`, `decisions/`); for every program its loops (id, function,
  line) match linux2's, which `run-linux2.sh final` checks before using
  them. Against the coverage run without the timer flags, the loops are the
  same and at most 14 decisions per model differ
  (`analysis/compare_sweeps.txt`).
- **Correctness.** Every executable in both sessions matches the program's
  `.reference_output` at `RUN_OPTIONS` (`linux2/<program>/oracle/check.csv`),
  compared as `llvm-test-suite`'s `fpcmp` does: token by token, numbers by
  value, with the time column zeroed.
- **Timing.** 30 interleaved rounds per program, configs in a fresh random
  order each round, pinned to CPU 3, one program at a time:
  - *Session 1* (`runs.csv`, `summary.csv`): `O3`, `U1`…`U16`. 6480
    program runs, 2.9 h of runs. Timed 12-08 12:20 to 15:12, except
    Symbolics-flt, timed 12-10 after a fix (below).
  - *Session 2* (`runs-final.csv`, `summary-final.csv`): `O3`,
    `decisions-oracle` and `decisions-<model>` for mca, uica, uica-skl,
    ithemal and ithemal-147. 7320 program runs, 3.3 h, 12-10 19:20 to 22:41.
  - linux2's 1-minute load from other users: median 2.2 in session 1 and 2.8
    in session 2 (p5–p95 1.4–4.6 in both; max 7.4).
- **Ratios.** Per test and config, median time / `-O3`'s median with a 95%
  bootstrap CI (`tsvc report`). "Significantly faster/slower" means the whole
  CI is below/above 1. Geometric means are over the 300 timed tests, or over
  the 36 programs' total times.
- **Untimed test.** `s176` (both types) runs `4*(ntimes/LEN)` outer
  iterations, which is 0 at Symbolics' `ntimes` of 9090 with `LEN` = 32000,
  so it does no work at `RUN_OPTIONS` and prints 0.00. It is left out (300 of
  302 tests timed). The report first divided by its zero time; `4f6e3c3`
  fixed that before Symbolics-flt was timed.

## Session 1: every kernel loop at U

`analysis/session1.txt`, over 300 tests:

| every kernel loop at | geomean time / `-O3` | significantly faster | significantly slower |
|---|--:|--:|--:|
| U=1 | 1.026 | 15 | 74 |
| U=2 | 1.000 | 31 | 41 |
| U=4 | 0.989 | 44 | 26 |
| U=8 | 0.989 | 54 | 34 |
| U=16 | 0.986 | 60 | 31 |

- No single U is right for TSVC. Not unrolling the main bodies costs 2.6%, and
  forcing U ≥ 4 gains about 1%, but every U makes some tests significantly
  slower.
- **The per-test oracle** takes, for each test, its fastest U when the whole
  CI is below 1. 93 of 300 tests qualify. Their best ratio has a median of
  0.955 (0.616 to 0.995), and the winning U is mostly 16 (40 tests) or 8 (23):

  | test | U | time / `-O3` |
  |---|--:|--:|
  | InductionVariable-flt/S122 | 2 | 0.616 |
  | ControlFlow-dbl/S277 | 16 | 0.629 |
  | InductionVariable-dbl/S122 | 16 | 0.676 |
  | ControlFlow-flt/S482 | 8 | 0.685 |
  | Reductions-dbl/S318 | 2 | 0.713 |
  | Symbolics-dbl/S172 | 2 | 0.737 |

## Session 2: the advisors

`analysis/session2.txt`; per program in `session2-programs.csv`. Headroom
captured is (1 − geomean) / (1 − the oracle's geomean), on per-test geomeans.

| config | tests: geomean / `-O3` | faster | slower | programs: geomean total / `-O3` | faster | slower | `.text` / `-O3` | headroom captured |
|---|--:|--:|--:|--:|--:|--:|--:|--:|
| decisions-oracle | 0.976 | 69 | 4 | 0.981 | 10 | 0 | 1.017 | — |
| decisions-ithemal | 0.988 | 37 | 29 | 0.988 | 6 | 0 | 0.730 | 50% |
| decisions-uica | 0.996 | 46 | 41 | 1.009 | 4 | 4 | 0.652 | 18% |
| decisions-uica-skl | 0.997 | 36 | 32 | 1.003 | 4 | 4 | 0.744 | 13% |
| decisions-mca | 1.002 | 44 | 63 | 1.018 | 5 | 5 | 0.556 | −8% |
| decisions-ithemal-147 | 1.010 | 17 | 54 | 1.016 | 3 | 6 | 0.669 | −44% |

- **The oracle holds up when re-timed.** Its 93 tests had a geomean of 0.917
  in session 1 and 0.923 in session 2. 66 are still significantly faster than
  `-O3`, and 4 come out slower. Over the suite it is 0.976 per test and 0.981
  per program, with no program significantly slower. TSVC's headroom over
  `-O3`, about 2.4%, is larger than PolyBench's (oracle 0.990).
- **Ithemal captures the most headroom, 50%, for the reason the check-in
  found on gemm.** It picks U=16 for 289 of the 490 loops it decides (its
  ~22-cycle ceiling makes T(B_U)/U fall like 22/U), and U=16 everywhere is
  already 0.986 in session 1. Its decisions are close to "U=16 wherever
  Ithemal can score the body", which happens to suit TSVC. It leaves the
  27% of kernel loops it can't score (EVEX) at `-O3`'s factor.
- **Restricting Ithemal to BHive's range makes it worse than `-O3`**
  (`ithemal-147`, 1.010, 54 tests slower). In range it can only choose U ≤ 2
  for most loops (`../2026-12-03-tsvc`), which on TSVC is too small.
- **mca is no better than `-O3`** (1.002 per test, 44 faster and 63 slower).
  It picks U=1 for 711 of the 900 loops it decides, through the tie rule, and
  U=1 is the worst single factor in session 1.
- **uiCA is slightly better than `-O3` per test** (0.996, 18% captured) but
  1.009 on program totals. CLX and SKL differ by little, as on gemm.
- **`.text`.** Every advisor build is 26–44% smaller than `-O3`, while the
  oracle's is 1.7% larger. The difference is in the harness loops, which the
  advisors also decide, mostly at U=1 (mca: 711 of 900 loops). With only the
  kernel loops at U=1 (session 1's `U1`), `.text` is 0.993 of `-O3`'s
  (median over programs), against 0.577 for `decisions-mca`. That code runs
  outside the timed region, so the size difference doesn't show in the times.
  The oracle sets only kernel loops.

## Caveats

- **Per-test noise.** Tests run tens to hundreds of ms on a shared machine
  with load 1.4–4.6; the per-test CIs absorb most of it, but a few tests in
  every config come out significantly different from `-O3` with no change to
  their code (e.g. 3 of the oracle's 69 significant tests aren't among its
  93). Code placement moves timings too, as on gemm.
- **Geomeans weight every test equally.** A 0.6× test counts as much as a
  0.995× one; the program totals weight tests by their run time instead.
- **Multi-loop tests** get one U for all their loops in session 1 and the
  oracle; the advisors set each loop separately.
- **The advisors' decisions were made on the Mac** (`x86_64-apple-macos13`
  target) and applied to linux2's build of the same source; the loop IDs
  match, but the bodies the models scored are the Mac's.

## Files

- `run-mac.sh` (Mac sweep and decisions, log `run-mac.log`), `sync.sh` (copy to
  linux2 and build the plugin), `run-linux2.sh sweep|time1|final` (logs
  `linux2-1.log`, `linux2-1b.log` for the resumed session 1, `linux2-2.log`),
  `fetch.sh` (copy the CSVs back).
- `linux2/<program>/`: the linux2 sweep (`predictions.csv`, `loops.json`,
  `config.json`), `decisions-*.txt`, and `oracle/` with `configs.csv`,
  `check.csv`, `runs.csv`, `summary.csv`, `runs-final.csv` and
  `summary-final.csv`. Executables and bitcode are not committed.
- `analysis/`: `session1.py`, `session2.py`, `runstats.py`,
  `compare_sweeps.py`, and their outputs (`*.txt`).

## Reproducing

```sh
results/2026-12-08-tsvc-timing/run-mac.sh            # Mac: sweep, decide (Docker for Ithemal)
results/2026-12-08-tsvc-timing/sync.sh               # Mac -> linux2:/tmp/rmurra04/proj-tsvc
# on linux2, from /tmp/rmurra04/proj-tsvc:
results/2026-12-08-tsvc-timing/run-linux2.sh sweep   # sweep, build O3/U*, check (~1.5 h)
results/2026-12-08-tsvc-timing/run-linux2.sh time1   # session 1 (~3 h)
results/2026-12-08-tsvc-timing/run-linux2.sh final   # build decisions, check, session 2 (~3.5 h)
# Mac:
results/2026-12-08-tsvc-timing/fetch.sh
python3 results/2026-12-08-tsvc-timing/analysis/session2.py results/2026-12-08-tsvc-timing/linux2
```
