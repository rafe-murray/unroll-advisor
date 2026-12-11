#!/bin/bash
# Ithemal decisions over the PolyBench suite, timed on linux2.
# out/<k> is a copy of the 9c0cc32 linux2 suite sweep (../2026-11-30-polybench-9c0cc32),
# and mac/<k>/ holds the Mac sweep's loops.json and decisions-ithemal*.txt
# (Ithemal needs Docker, which only the Mac has).
# Phase 1 (static) for all kernels first, then one timing session per kernel:
# O3 and every decisions-* config, interleaved, 30 rounds on CPU 3.
set -uo pipefail
cd /tmp/rmurra04/proj-ithemal-suite/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
KERNELS=$(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list)
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $KERNELS; do
  O=out/$k
  rm -f $O.static-failed
  # The Mac's loop IDs must name the same loops as this sweep's.
  python3 ../same_loops.py $O/loops.json mac/$k/loops.json \
    || { echo "FAIL [$k] loops.json differs from the Mac's"; touch $O.static-failed; continue; }
  dec=($O/decisions-mca.txt $O/decisions-oracle.txt)
  for m in ithemal ithemal-147; do
    [ -s mac/$k/decisions-$m.txt ] && cp mac/$k/decisions-$m.txt $O/ && dec+=($O/decisions-$m.txt)
  done
  step $k ua oracle build $O --decisions "${dec[@]}" &&
  step $k ua oracle check $O && echo "STATIC OK [$k]" || touch $O.static-failed
done
for k in $KERNELS; do
  O=out/$k
  [ -e $O.static-failed ] && { echo "SKIP TIMING [$k]"; continue; }
  step $k ua oracle time $O --rounds 30 --cpu 3 --only '^(O3|decisions-.*)$' --runs runs-ithemal.csv &&
  step $k ua oracle report $O --runs runs-ithemal.csv && echo "TIMED OK [$k]"
done
echo DONE
