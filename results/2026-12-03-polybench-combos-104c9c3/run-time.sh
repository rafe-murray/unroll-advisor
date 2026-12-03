#!/bin/bash
# Combined-oracle suite at 104c9c3, phase 2 (timing), run on ssh-linux2 after
# run-static.sh's output was copied over: the main session (every per-loop
# and combination config), report, then the final session (O3, nounroll, the
# oracle and mca decisions). Cheapest kernels first; lu and cholesky last.
set -uo pipefail
cd /tmp/rmurra04/proj-104c9c3-combos/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
KERNELS="durbin jacobi-1d atax mvt gemm syrk doitgen jacobi-2d heat-3d 2mm syr2k cholesky lu"
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $KERNELS; do
  O=out/$k
  [ -e $O.static-failed ] && { echo "SKIP TIMING [$k]"; continue; }
  step $k ua oracle time $O --rounds 30 --cpu 3 &&
  step $k ua oracle report $O &&
  step $k ua oracle build $O --decisions $O/decisions-oracle.txt $O/decisions-mca.txt &&
  step $k ua oracle time $O --rounds 30 --cpu 3 --only '^(O3|nounroll|decisions-.*)$' --runs runs-final.csv &&
  step $k ua oracle report $O --runs runs-final.csv && echo "TIMED OK [$k]"
done
echo DONE
