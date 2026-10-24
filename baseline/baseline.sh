#!/bin/bash
# Baseline: PolyBench gemm at -O3 with a given clang, wall-clock via POLYBENCH_TIME.
set -euo pipefail
CC=${CC:?set CC}
N=${N:-10}
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
OUT=/tmp/rmurra04/out; mkdir -p $OUT
SRC="-I$PB/utilities -I$PB/linear-algebra/blas/gemm $PB/utilities/polybench.c $PB/linear-algebra/blas/gemm/gemm.c"
FLAGS="-march=cascadelake -lm"
echo "# $($CC --version | head -1)"
echo "# host=$(hostname) cpu=$(lscpu | sed -n 's/Model name: *//p') load=$(cut -d' ' -f1-3 /proc/loadavg)"
# Correctness: MEDIUM dataset, -O3 vs -O0 array dumps.
$CC -O0 -DMEDIUM_DATASET -DPOLYBENCH_DUMP_ARRAYS $SRC $FLAGS -o $OUT/gemm_O0_dump
$CC -O3 -DMEDIUM_DATASET -DPOLYBENCH_DUMP_ARRAYS $SRC $FLAGS -o $OUT/gemm_O3_dump
$OUT/gemm_O0_dump 2> $OUT/ref.txt; $OUT/gemm_O3_dump 2> $OUT/o3.txt
if cmp -s $OUT/ref.txt $OUT/o3.txt; then echo "# correctness: O3 output == O0 output (MEDIUM)"; else echo "# correctness: OUTPUT DIFFERS"; fi
# Timing: LARGE dataset.
for cfg in "O3:-O3" "O3-nounroll:-O3 -fno-unroll-loops"; do
  name=${cfg%%:*}; opt=${cfg#*:}
  t0=$(date +%s.%N)
  $CC $opt -DLARGE_DATASET -DPOLYBENCH_TIME $SRC $FLAGS -o $OUT/gemm_$name
  t1=$(date +%s.%N)
  size=$(size -A $OUT/gemm_$name | awk '$1==".text"{print $2}')
  ts=$(for i in $(seq $N); do taskset -c 3 $OUT/gemm_$name; done | sort -g | tr '\n' ' ')
  echo "$name compile_s=$(echo "$t1-$t0" | bc) text_bytes=$size runs_s=[$ts]"
done
