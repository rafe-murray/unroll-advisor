#!/bin/bash
set -euxo pipefail
cd /tmp/rmurra04/proj-9c0cc32/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
PB=/tmp/rmurra04/polybench-c-4.2.1-beta
O=out/gemm
python3 -m unroll_advisor sweep --polybench $PB --kernel gemm --models mca -o $O
python3 -m unroll_advisor decide $O --model mca --lambda 0
python3 -m unroll_advisor oracle build $O
python3 -m unroll_advisor oracle check $O
python3 -m unroll_advisor oracle time $O --rounds 30 --cpu 3
python3 -m unroll_advisor oracle report $O
python3 -m unroll_advisor oracle build $O --decisions $O/decisions-oracle.txt $O/decisions-mca.txt
python3 -m unroll_advisor oracle time $O --rounds 30 --cpu 3 --only "^(O3|nounroll|decisions-.*)\$" --runs runs-final.csv
python3 -m unroll_advisor oracle report $O --runs runs-final.csv
echo DONE
