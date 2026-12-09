#!/bin/bash
# Mac -> linux2: copy this worktree and TSVC to $R (its own directory, not the shared
# proj/), and build the plugin there with the system g++ against the LLVM 23.1.4
# release archive already at /tmp/rmurra04 (server/setup.sh installs it).
set -euo pipefail
cd "$(dirname "$0")/../.."
H=linux2
R=/tmp/rmurra04/proj-tsvc
TS=third_party/llvm-test-suite-682520a
ssh -o BatchMode=yes $H "mkdir -p $R/$TS/MultiSource/Benchmarks"
rsync -a --exclude .git --exclude third_party --exclude plugin/build/ --exclude __pycache__/ \
    --exclude /advisor/out/ ./ $H:$R/
rsync -a $TS/MultiSource/Benchmarks/TSVC $H:$R/$TS/MultiSource/Benchmarks/
ssh -o BatchMode=yes $H "cd $R/advisor && cmake -S plugin -B plugin/build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release -DLLVM_DIR=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/lib/cmake/llvm \
    >/dev/null && ninja -C plugin/build | tail -1"
