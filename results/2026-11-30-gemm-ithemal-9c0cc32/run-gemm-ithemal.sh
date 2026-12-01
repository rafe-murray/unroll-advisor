#!/bin/bash
# Mac: sweep with Ithemal (Homebrew LLVM 23.1.6, plugin built at 9c0cc32, ithemal:skl image).
set -euxo pipefail
cd advisor
export LLVM_BIN=/opt/homebrew/opt/llvm@23/bin
python3 -m unroll_advisor sweep --target x86_64-apple-macos13 \
    --polybench ../third_party/polybench-c-4.2.1-beta --kernel gemm --models mca,ithemal -o out/gemm
python3 -m unroll_advisor decide out/gemm --model ithemal --lambda 0
rsync -a out/gemm/ linux2:/tmp/rmurra04/proj-9c0cc32/advisor/out/gemm-mac/

# linux2: the Mac's tagged.bc targets macOS (it references __stderrp), so build in a
# copy of the 11-30 linux sweep, whose loop IDs match, with the Mac's predictions and decisions.
ssh linux2 'set -euxo pipefail
cd /tmp/rmurra04/proj-9c0cc32/advisor/out
mkdir gemm-ithemal
cp -a gemm/{config.json,loops.json,tagged.bc,pre.bc,timings.csv,decisions-mca.txt,decisions-oracle.txt} gemm-ithemal/
cp gemm-mac/{predictions.csv,decisions-ithemal.txt} gemm-ithemal/
cd .. && export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin && O=out/gemm-ithemal
taskset -c 7 nice -n 19 python3 -m unroll_advisor oracle build $O \
    --decisions $O/decisions-oracle.txt $O/decisions-mca.txt $O/decisions-ithemal.txt
taskset -c 7 nice -n 19 python3 -m unroll_advisor oracle check $O
'

# linux1 (linux2 was busy timing the suite): copy proj-9c0cc32 from linux2 to the same
# path, rebuild (asm hashes match linux2's configs.csv), check, then time.
rsync -a linux2:/tmp/rmurra04/proj-9c0cc32/ relay/proj-9c0cc32/
rsync -a relay/proj-9c0cc32/ linux1:/tmp/rmurra04/proj-9c0cc32/
ssh linux1 'set -euxo pipefail
cd /tmp/rmurra04/proj-9c0cc32/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin && O=out/gemm-ithemal
python3 -m unroll_advisor oracle build $O \
    --decisions $O/decisions-oracle.txt $O/decisions-mca.txt $O/decisions-ithemal.txt
python3 -m unroll_advisor oracle check $O
python3 -m unroll_advisor oracle time $O --rounds 30 --cpu 3 --only "^(O3|nounroll|decisions-.*)\$" --runs runs-ithemal.csv
python3 -m unroll_advisor oracle report $O --runs runs-ithemal.csv
'
