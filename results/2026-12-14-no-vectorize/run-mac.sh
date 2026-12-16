#!/bin/bash
# Mac (Homebrew LLVM 23.1.6, ithemal:skl image, uiCA 6ebeeab): the -fno-vectorize sweeps
# with every model, for the timing sessions' Ithemal and uiCA decisions (linux2 has no
# Docker). Decisions go to mac/<suite>/<benchmark>/ with the sweep's loops.json, which
# run-time.sh checks against linux2's before using them.
#   run-mac.sh polybench|tsvc
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/../../advisor"
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
PB=../third_party/polybench-c-4.2.1-beta
TS=../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC
MODELS=mca,ithemal,ithemal-147,uica,uica-skl
case $1 in
polybench) list=$(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list)
           src() { echo --polybench $PB --kernel $1; } ;;
tsvc)      list=$(cd $TS && ls -d *-dbl *-flt)
           src() { echo --tsvc $TS --program $1; } ;;
esac
for b in $list; do
    O=out/novec-mac/$1/$b
    echo "+ [$b] sweep"
    python3 -m unroll_advisor sweep --target x86_64-apple-macos13 $(src $b) --cflags=-fno-vectorize \
        --models $MODELS -o $O
    mkdir -p "$HERE/mac/$1/$b"
    cp $O/loops.json $O/predictions.csv "$HERE/mac/$1/$b/"
    for m in ${MODELS//,/ }; do
        python3 -m unroll_advisor decide $O --model $m || true  # exits 1 with nothing to decide
        cp $O/decisions-$m.txt "$HERE/mac/$1/$b/" 2>/dev/null || true
    done
done
echo DONE
