#!/bin/bash
# uiCA (and Ithemal) decisions over the PolyBench suite, timed on linux2.
# out/<k> holds the 9c0cc32 linux2 suite sweep (../2026-11-30-polybench-9c0cc32):
# config.json, loops.json, predictions.csv, tagged.bc, decisions-mca.txt and
# decisions-oracle.txt. mac/<k>/ holds the Mac sweeps' loops.json (from
# ../2026-12-03-uica-suite) and decisions-{uica,uica-skl,ithemal,ithemal-147}.txt
# (from ../2026-12-03-uica-suite and ../2026-12-03-polybench-ithemal), all at lambda 0.
#   run-uica.sh static   (linux1) build O3, nounroll and the decisions files; check vs -O0
#   run-uica.sh time     (linux2) O3 and every decisions-* config, interleaved, 30 rounds on CPU 3
# Both hosts use the same /tmp/rmurra04 path, so out/ is rsynced from linux1 to linux2.
set -uo pipefail
cd /tmp/rmurra04/proj-uica-suite/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
KERNELS=$(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list)
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

case ${1:-} in
static)
  for k in $KERNELS; do
    O=out/$k
    rm -f $O.static-failed
    # The Mac's loop IDs must name the same loops as this sweep's.
    python3 ../same_loops.py $O/loops.json mac/$k/loops.json \
      || { echo "FAIL [$k] loops.json differs from the Mac's"; touch $O.static-failed; continue; }
    dec=($O/decisions-mca.txt $O/decisions-oracle.txt)
    for m in uica uica-skl ithemal ithemal-147; do
      [ -s mac/$k/decisions-$m.txt ] && cp mac/$k/decisions-$m.txt $O/ && dec+=($O/decisions-$m.txt)
    done
    step $k ua oracle build $O --no-sweep --decisions "${dec[@]}" &&
    step $k ua oracle check $O && echo "STATIC OK [$k]" || touch $O.static-failed
  done ;;
time)
  for k in $KERNELS; do
    O=out/$k
    [ -e $O.static-failed ] && { echo "SKIP TIMING [$k]"; continue; }
    step $k ua oracle time $O --rounds 30 --cpu 3 --only '^(O3|decisions-.*)$' --runs runs-uica.csv &&
    step $k ua oracle report $O --runs runs-uica.csv && echo "TIMED OK [$k]"
  done ;;
*) echo "usage: $0 static|time" >&2; exit 2 ;;
esac
echo DONE
