#!/bin/bash
# Combined-oracle suite at 104c9c3, phase 1 (static), run on ssh-linux1:
# sweep, decide, oracle build (now with combinations) and check, for the 13
# PolyBench kernels that have a function with 2+ candidate loops and at most
# --max-combos 64 combinations. The other 17 get no combination configs, so
# their oracle is the one in ../2026-11-30-polybench-9c0cc32.
# The output directory is then copied to ssh-linux2 for run-time.sh.
set -uo pipefail
cd /tmp/rmurra04/proj-104c9c3-combos/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
KERNELS="2mm atax cholesky doitgen durbin gemm heat-3d jacobi-1d jacobi-2d lu mvt syr2k syrk"
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $KERNELS; do
  O=out/$k
  step $k ua sweep --polybench $PB --kernel $k --models mca -o $O &&
  step $k ua decide $O --model mca --lambda 0 &&
  step $k ua oracle build $O &&
  step $k ua oracle check $O && echo "STATIC OK [$k]" || touch $O.static-failed
done
echo DONE
