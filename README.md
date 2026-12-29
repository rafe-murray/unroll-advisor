# Learned Throughput Models as Loop-Unrolling Advisors in LLVM

EECE 578A course project (Rafe Murray). Basic-block throughput models such as
`llvm-mca`, Ithemal and uiCA are usually judged by their prediction error on
isolated blocks. This project asks how well they work when a compiler uses them
to *choose* between code variants. Here the choice is the unroll factor of each
innermost loop.

An out-of-tree LLVM 23 pass plugin and a Python driver compile each innermost
loop at unroll factors U ∈ {1, 2, 4, 8, 16}, extract the main loop body from the
machine code, score it with each model, and pick the factor with the lowest
predicted cycles per source iteration. Each decision is then timed on a Cascade
Lake server against `-O3` and against a measured per-loop oracle, over the 30
PolyBench/C kernels and the 36 TSVC programs in `llvm-test-suite`. The report
(`report/main.pdf`) has the results.

## Where to find things

| Path | Contents |
| :-- | :-- |
| `advisor/` | The unroll advisor. **`advisor/README.md` documents the pipeline and every command in detail.** |
| `advisor/plugin/` | LLVM pass plugin (`UnrollAdvisor.cpp`): tags loops, applies unroll factors, labels the unrolled instances |
| `advisor/unroll_advisor/` | Python driver: sweep, block extraction, models, decisions, oracle timing, metrics |
| `advisor/tests/` | Unit tests, plus an end-to-end test that runs when LLVM is found |
| `advisor/harness/` | Nanosecond `clock()` replacement for timing TSVC |
| `ithemal/` | Docker image, setup and prediction wrapper for Ithemal's Skylake model |
| `uica/` | Setup and prediction wrapper for uiCA |
| `baseline/` | The `-O3` gemm baseline from the proposal |
| `results/` | Committed result sets by date. Each has a `README.md` describing the run and how to reproduce it |
| `setup.sh` | Sets up the development machine (Mac) |
| `server/setup.sh` | Sets up a UBC ECE SSH server (Linux) |
| `third_party/` | Git submodules: PolyBench/C, Ithemal, Ithemal-models, BHive, uiCA, `llvm-test-suite` |
| `proposal.md`, `checkin/`, `report/` | Proposal, check-in, and final report (LaTeX sources and PDFs) |
| `ai-logs/`, `ai_usage.py` | AI session logs and the script that collects them and counts tokens |

## Requirements

- LLVM 23 (`opt`, `llc`, `clang`, `llvm-mca`, `llvm-mc`), with its CMake package
- CMake and Ninja, and a C++ compiler for the plugin
- Python 3 (the driver only uses the standard library)
- Optional: Docker for Ithemal (the image runs on the Mac under emulation)
- Optional, for timing: an x86-64 Linux machine with AVX-512. The binaries
  target `-march=cascadelake`, which Rosetta cannot run.

## Build

On the development machine:

```sh
git submodule update --init
LLVM_BIN=/path/to/llvm/bin ./setup.sh   # default: Homebrew llvm@23, then opt on PATH
```

`setup.sh` fetches PolyBench, builds the plugin into
`advisor/plugin/build/UnrollAdvisor.so` and checks that it loads into `opt`. It
then sets up Ithemal if Docker is installed, and uiCA. Every step is skipped
when its result is already there, so it is safe to rerun.

On a UBC server, run `server/setup.sh [host]` from the Mac. It rsyncs the repo
to `/tmp/<user>/proj` on the host, downloads the LLVM 23.1.4 release, builds the
plugin with the system `g++`, writes an `env.sh` that sets `LLVM_BIN` and `PB`,
and runs the tests.

To build the plugin by hand:

```sh
cd advisor
cmake -S plugin -B plugin/build -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_DIR=<llvm>/lib/cmake/llvm
ninja -C plugin/build
```

## Usage

Run the driver from `advisor/` with `LLVM_BIN` set (or `opt` on `PATH`):

```sh
cd advisor
python3 -m unittest discover tests

# Sweep U over a PolyBench kernel, score the bodies, decide, and build.
python3 -m unroll_advisor sweep --polybench $PB --kernel gemm --models mca,uica -o out/gemm
python3 -m unroll_advisor decide out/gemm --model mca
python3 -m unroll_advisor build out/gemm --decisions out/gemm/decisions-mca.txt -e out/gemm/gemm_mca

# Any C sources work too.
python3 -m unroll_advisor sweep --src tests/loops.c -o out/loops
```

On a Mac, pass `--target x86_64-apple-macos13` to `sweep` so that `build`
links binaries that run under Rosetta. Ithemal
needs Docker, which the UBC servers do not have, so sweep with
`--models mca,ithemal` on the Mac and copy the output directory to the server.

Timing and evaluation run on the server, after a sweep:

```sh
python3 -m unroll_advisor oracle build  out/gemm
python3 -m unroll_advisor oracle check  out/gemm
python3 -m unroll_advisor oracle time   out/gemm --rounds 30 --cpu 3
python3 -m unroll_advisor oracle report out/gemm     # -> decisions-oracle.txt
python3 -m unroll_advisor tau out/gemm               # ranking quality (Kendall τ)
python3 -m unroll_advisor agree out/*/ --model mca   # agreement with -O3
```

Other subcommands are `run` (sweep, decide and build in one step), `coverage`
(which bodies each model could score) and `tsvc` (per-test timing for TSVC
programs). Run `python3 -m unroll_advisor <command> --help` for options, and see
`advisor/README.md` for the output files, model details and known limitations.

To build the report: `cd report && latexmk -pdf main.tex`.
