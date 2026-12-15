# UBSan smoke run, PolyBench and TSVC (2026-12-14)

The proposal's correctness plan included building the variants with
`-fsanitize=undefined` as a smoke run. This is that run, for every configuration
that was timed: each one rebuilt with UBSan and checked the usual way.

- **Setup.** linux2, LLVM 23.1.4 release archive (its compiler-rt has the UBSan
  runtime), `-march=cascadelake`, advisor at this branch. `run.sh` is the exact
  command sequence; the logs are `ubsan-*.log`.
- **Flags.** `--cflags="-fsanitize=undefined -fno-sanitize-recover=undefined"`
  and `--ldflags=-fsanitize=undefined` on the sweep. `sweep` now adds these to a
  PolyBench or TSVC benchmark's own flags and records them in `config.json`, so
  every build and check uses them, including the support code (`polybench.c`,
  `dummy.c`) and the `-O0` reference. With `-fno-sanitize-recover`, the first
  UB report aborts the program, so it can't pass a check: its exit status and
  output both differ. A signed overflow built the same way exits 1 with
  `runtime error: signed integer overflow`.
- **Same loops.** UBSan changes the IR before tagging, so each sanitized sweep's
  `loops.json` is compared with the timed sweep's (ID, function, file name,
  line) before the committed decisions are applied by loop ID. All 66 match.
  The sanitized bodies are not the timed ones (the checks add blocks), but every
  loop gets the factor the timed build gave it.
- **Configs.** PolyBench: `O3`, `nounroll`, every (loop, U) and combination
  config, and the λ = 0 decisions of all five models and the oracle
  (`../2026-11-30-polybench-9c0cc32`, `../2026-12-03-uica-suite`,
  `../2026-11-30-ithemal-in-range`), checked against `-O0` at MEDIUM with
  `POLYBENCH_DUMP_ARRAYS`. TSVC: `O3`, `U1`…`U16` and the same six decisions
  files (`../2026-12-08-tsvc-timing/linux2`), checked against
  `.reference_output` at `RUN_OPTIONS`.

## Results

| suite | programs | distinct executables | pass |
| :-- | --: | --: | --: |
| PolyBench | 30 | 597 | 597 |
| TSVC | 36 | 422 | 374 |
| TSVC, the 4 failing programs without `array-bounds` | 4 | 48 | 48 |

- **PolyBench is clean**: no UB in any configuration.
- **TSVC: 32 of 36 programs are clean.** The other four fail in every
  configuration, `O3` included, on UB in TSVC's own source:

  | program | test | report |
  | :-- | :-- | :-- |
  | ControlLoops-dbl, -flt | `vbor` | `tsc.inc:5520:9: index 256 out of bounds for type 'double[256]'` (`float`) |
  | Expansion-dbl, -flt | `s258` | `tsc.inc:2739:28: index 256 out of bounds for type 'double[256]'` (`float`) |

  Both tests read `aa[0][i]` for `i` up to `LEN` = 32000, while `aa` is
  `TYPE aa[LEN2][LEN2]` with `LEN2` = 256. That walks off row 0 into the
  rest of the array: in-bounds memory, but UB in C, and `array-bounds`
  rejects it. Since `O3` fails identically, the unroller didn't introduce it.
- **Re-run without `array-bounds`.** The four programs were re-run with
  `-fno-sanitize=array-bounds` and every other UBSan check
  (`ubsan-nobounds/`, log `ubsan-tsvc-nobounds.log`), and all 48 executables
  pass.

## Files

`ubsan/{polybench,tsvc}/<benchmark>/` and `ubsan-nobounds/tsvc/<program>/`:
`config.json` (with the sanitizer flags), `loops.json`, the decisions files
applied, and `oracle/configs.csv` and `oracle/check.csv`. Executables, bitcode
and assembly are not committed.

## Reproducing

On linux2 (or linux1 with the TSVC sources), from the repository root:

```sh
results/2026-12-14-ubsan/run.sh polybench   # about 1.5 h
results/2026-12-14-ubsan/run.sh tsvc        # about 1 h
CF="-fsanitize=undefined -fno-sanitize=array-bounds -fno-sanitize-recover=undefined" \
  OUT=out/ubsan-nobounds results/2026-12-14-ubsan/run.sh tsvc \
  ControlLoops-dbl ControlLoops-flt Expansion-dbl Expansion-flt
```
