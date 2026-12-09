#!/bin/bash
# linux2 (LLVM 23.1.4 release archive): time every TSVC program in llvm-test-suite.
#   run-linux2.sh sweep    sweep (mca), build O3 and U1..U16, check against the reference
#   run-linux2.sh time1    session 1: O3, U1..U16, 30 rounds; report -> decisions-oracle.txt
#   run-linux2.sh final    build the oracle's and the Mac's decisions (decisions/<program>/),
#                          check, session 2: O3 and every decisions-*, 30 rounds; report
# Timing runs one program at a time, pinned to CPU 3.
set -euxo pipefail
cd "$(dirname "$0")/../../advisor"
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
TS=../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC
DEC=../results/2026-12-08-tsvc-timing/decisions
PROGRAMS=$(cd $TS && ls -d *-dbl *-flt)
MODELS="mca ithemal ithemal-147 uica uica-skl"
case $1 in
sweep)
    for p in $PROGRAMS; do
        python3 -m unroll_advisor sweep --tsvc $TS --program $p --models mca -o out/tsvc/$p
        python3 -m unroll_advisor tsvc build out/tsvc/$p
        python3 -m unroll_advisor tsvc check out/tsvc/$p
    done ;;
time1)
    for p in $PROGRAMS; do
        python3 -m unroll_advisor tsvc time out/tsvc/$p --rounds 30 --cpu 3 --only '^(O3|U[0-9]+)$'
        python3 -m unroll_advisor tsvc report out/tsvc/$p
    done ;;
final)
    for p in $PROGRAMS; do
        # The Mac sweep's decisions, made on the same source and flags. Use them
        # only if its loops (id, function, line) are this sweep's.
        python3 -c 'import json, sys
key = lambda p: [(l["id"], l["function"], l["loc"]["line"]) for l in json.load(open(p))]
sys.exit(key(sys.argv[1]) != key(sys.argv[2]))' $DEC/$p/loops-mac.json out/tsvc/$p/loops.json
        decs="out/tsvc/$p/decisions-oracle.txt"
        for m in $MODELS; do
            [ -f $DEC/$p/decisions-$m.txt ] && cp $DEC/$p/decisions-$m.txt out/tsvc/$p/ \
                && decs="$decs out/tsvc/$p/decisions-$m.txt"
        done
        python3 -m unroll_advisor tsvc build out/tsvc/$p --decisions $decs
        python3 -m unroll_advisor tsvc check out/tsvc/$p
    done
    for p in $PROGRAMS; do
        python3 -m unroll_advisor tsvc time out/tsvc/$p --rounds 30 --cpu 3 \
            --only '^(O3|decisions-.*)$' --runs runs-final.csv
        python3 -m unroll_advisor tsvc report out/tsvc/$p --runs runs-final.csv
    done ;;
*) echo "usage: $0 sweep|time1|final" >&2; exit 2 ;;
esac
