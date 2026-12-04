#!/bin/bash
# Mac (Homebrew LLVM 23.1.6, ithemal:skl image, uiCA from ../../uica/setup.sh): sweep every
# TSVC program in llvm-test-suite with every model, decide with each, and count coverage.
# Static only: nothing here is timed on the server.
#   run.sh [program ...]   (default: all 36)
set -euxo pipefail
cd "$(dirname "$0")/../../advisor"
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
# llvm-test-suite 682520a (2026-11-30), MultiSource/Benchmarks/TSVC only.
TS=../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC
MODELS=mca,ithemal,ithemal-147,uica,uica-skl
PROGRAMS=${*:-$(cd $TS && ls -d *-dbl *-flt)}
for p in $PROGRAMS; do
    # As llvm-test-suite builds it: tsc.c and dummy.c are separate TUs, C99, -lm.
    /usr/bin/time -p python3 -m unroll_advisor sweep --target x86_64-apple-macos13 \
        --src $TS/$p/tsc.c --extra $TS/$p/dummy.c --cflags=-std=c99 --ldflags=-lm \
        --name $p --models $MODELS -o out/tsvc/$p
    for m in ${MODELS//,/ }; do
        python3 -m unroll_advisor decide out/tsvc/$p --model $m || true  # exits 1 with nothing to decide
    done
done
python3 -m unroll_advisor coverage out/tsvc/*/ --csv out/tsvc/coverage.csv
