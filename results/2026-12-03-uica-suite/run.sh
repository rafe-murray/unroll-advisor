#!/bin/bash
# Mac (Homebrew LLVM 23.1.6, uiCA 6ebeeab): sweep every PolyBench kernel with mca,
# uica and uica-skl, decide with both uiCA models, and count coverage.
# Static only: nothing here is timed.
set -euxo pipefail
cd "$(dirname "$0")/../../advisor"
../uica/setup.sh
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
PB=../third_party/polybench-c-4.2.1-beta
KERNELS="2mm 3mm adi atax bicg cholesky correlation covariance deriche doitgen durbin fdtd-2d
floyd-warshall gemm gemver gesummv gramschmidt heat-3d jacobi-1d jacobi-2d lu ludcmp mvt
nussinov seidel-2d symm syr2k syrk trisolv trmm"
for k in $KERNELS; do
    python3 -m unroll_advisor sweep --target x86_64-apple-macos13 --polybench $PB --kernel $k \
        --models mca,uica,uica-skl -o out/uica-suite/$k
    for m in mca uica uica-skl; do
        python3 -m unroll_advisor decide out/uica-suite/$k --model $m --lambda 0 || true  # exits 1 with nothing to decide
    done
done
python3 -m unroll_advisor coverage out/uica-suite/* --csv out/uica-suite/coverage.csv
