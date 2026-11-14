# gemm, 2026-11-13 (check-in data)

PolyBench/C 4.2.1-beta `gemm`, LARGE dataset, `-march=cascadelake`, LLVM 23.1.4
release archive, on `ssh-linux2` (Cascade Lake KVM guest, 8 vCPUs, shared).
Advisor at commit `a811d99` plus the `predict.sh` and `predict_all` fixes
committed with this folder.

- **Sweep** (`run --polybench ... --kernel gemm`) on linux2: `loops.json`,
  `config.json`, `timings.csv`, and `predictions.csv`. The `mca` rows come from
  linux2. The `ithemal` rows score the same `blocks/L*.s` on the Mac, through
  `ithemal/predict.sh`, because the server has no Docker.
- **Decisions**: `decisions-mca.txt` and `decisions-ithemal.txt` (λ=0), and
  `decisions-oracle.txt` (empty: no single-loop change beat `-O3` with its
  whole 95% CI below 1).
- **Oracle** (`oracle build/check/time/report`, 30 interleaved rounds pinned to
  CPU 3). There are three sessions:
  - `runs.csv` / `summary.csv`: per-(loop, U) configs.
  - `runs-final.csv`: O3, nounroll, and the oracle and mca decisions.
  - `runs-checkin.csv`: the same configs plus Ithemal's decisions. These are
    the check-in numbers.
  - `check.csv`: every executable matches `-O0` on MEDIUM.

Paths inside the CSVs point at `/tmp/rmurra04` on the server, which is wiped
on reboot. The executables are not kept.
