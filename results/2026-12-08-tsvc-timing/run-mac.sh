#!/bin/bash
# Mac (Homebrew LLVM 23.1.6, ithemal:skl image, uiCA): sweep every TSVC program with the
# timing build's flags (--tsvc: USE_CLOCK and the ns timer) and every model, decide with
# each, and keep the decisions for linux2's final session in decisions/<program>/.
set -euxo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/../../advisor"
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
TS=../third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC
MODELS=mca,ithemal,ithemal-147,uica,uica-skl
for p in ${*:-$(cd $TS && ls -d *-dbl *-flt)}; do
    python3 -m unroll_advisor sweep --target x86_64-apple-macos13 --tsvc $TS --program $p \
        --models $MODELS -o out/tsvc-timing/$p
    mkdir -p "$HERE/decisions/$p"
    cp out/tsvc-timing/$p/loops.json "$HERE/decisions/$p/loops-mac.json"
    for m in ${MODELS//,/ }; do
        python3 -m unroll_advisor decide out/tsvc-timing/$p --model $m || true  # exits 1 with nothing to decide
        cp out/tsvc-timing/$p/decisions-$m.txt "$HERE/decisions/$p/" 2>/dev/null || true
    done
done
