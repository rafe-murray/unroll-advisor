#!/bin/bash
# Full PolyBench suite at 9c0cc32: the steps of run-gemm.sh for every kernel.
# Phase 1 (static) for all kernels first, then phase 2 (timing) kernel by kernel.
set -uo pipefail
cd /tmp/rmurra04/proj-9c0cc32-suite/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
KERNELS=$(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list)
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $KERNELS; do
  O=out/$k
  step $k ua sweep --polybench $PB --kernel $k --models mca -o $O &&
  step $k ua decide $O --model mca --lambda 0 &&
  step $k ua oracle build $O &&
  step $k ua oracle check $O && echo "STATIC OK [$k]" || touch $O.static-failed
done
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
