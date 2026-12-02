#!/bin/bash
# Mac: sweep with uiCA at -arch CLX and SKL (Homebrew LLVM 23.1.6, plugin built from
# this commit; uiCA 6ebeeab and the instructions.xml in ../../uica/instructions.xml.sha256).
set -euxo pipefail
cd advisor
./../uica/setup.sh
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
python3 -m unroll_advisor sweep --target x86_64-apple-macos13 \
    --polybench ../third_party/polybench-c-4.2.1-beta --kernel gemm --models mca,uica,uica-skl -o out/gemm
python3 -m unroll_advisor decide out/gemm --model uica --lambda 0
python3 -m unroll_advisor decide out/gemm --model uica-skl --lambda 0
# The bodies are byte-identical to the Ithemal sweep's (2026-11-30-gemm-ithemal-9c0cc32):
#   for v in O3 U1 U2 U4 U8 U16; do diff -rq <ithemal out>/gemm/$v/blocks out/gemm/$v/blocks; done
# models-per-body.csv joins this predictions.csv with that run's Ithemal rows.
