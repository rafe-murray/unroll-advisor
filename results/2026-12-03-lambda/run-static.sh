#!/bin/bash
# Lambda sweep, static phase (linux1): build O3, nounroll and every
# decisions-<model>-l<lambda>.txt of each kernel, then check them against -O0.
# out/<kernel> holds the 9c0cc32 suite sweep's config.json, loops.json,
# predictions.csv and tagged.bc, plus the decisions files.
set -uo pipefail
cd /tmp/rmurra04/proj-lambda/advisor
export LLVM_BIN=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $(ls out); do
  O=out/$k
  step $k ua oracle build $O --no-sweep --decisions $O/decisions-*-l*.txt &&
  step $k ua oracle check $O && echo "STATIC OK [$k]" || touch $O.static-failed
done
echo DONE
