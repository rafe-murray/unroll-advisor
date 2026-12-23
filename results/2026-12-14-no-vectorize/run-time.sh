#!/bin/bash
# Timing with the loop vectorizer off, on linux2 after run.sh (whose sweeps, mca decisions
# and builds it reuses). The Mac's decisions (run-mac.sh, in mac/) are used only after
# checking that the Mac sweep tagged the same loops (ID, function, file name, line).
#   run-time.sh tsvc1      O3 and U1..U16, 30 rounds -> per-test decisions-oracle.txt
#   run-time.sh tsvc2      O3, the oracle and the five advisors, 30 rounds (runs-final.csv)
#   run-time.sh polybench  O3, nounroll and the five advisors, 30 rounds (runs-final.csv).
#                          No per-(loop, U) oracle: that session took 27 h with vectorization.
set -uo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
cd "$HERE/../../advisor"
: "${LLVM_BIN:=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin}"; export LLVM_BIN
OUT=out/no-vectorize
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }
same() { python3 - "$1" "$2" <<'P'
import json, sys
key = lambda p: [(l["id"], l["function"], l["loc"]["file"].rsplit("/", 1)[-1], l["loc"]["line"])
                 for l in json.load(open(p))]
sys.exit(0 if key(sys.argv[1]) == key(sys.argv[2]) else f"loop IDs differ: {sys.argv[1]} {sys.argv[2]}")
P
}
mac_decisions() {  # suite benchmark dir -> copies the Mac's decisions next to mca's
  step $2 same $3/loops.json "$HERE/mac/$1/$2/loops.json" || return 1
  for m in uica uica-skl ithemal ithemal-147; do
    [ -s "$HERE/mac/$1/$2/decisions-$m.txt" ] && cp "$HERE/mac/$1/$2/decisions-$m.txt" $3/
  done
  return 0
}

case ${1:-} in
tsvc1)
  for O in $OUT/tsvc/*/; do p=$(basename $O)
    step $p ua tsvc time $O --rounds 30 --cpu 3 --only '^(O3|U[0-9]+)$' &&
    step $p ua tsvc report $O && echo "TIMED OK [$p]"
  done ;;
tsvc2)
  for O in $OUT/tsvc/*/; do p=$(basename $O); O=${O%/}
    mac_decisions tsvc $p $O || continue
    step $p ua tsvc build $O --decisions $O/decisions-*.txt &&
    step $p ua tsvc check $O &&
    step $p ua tsvc time $O --rounds 30 --cpu 3 --only '^(O3|decisions-.*)$' --runs runs-final.csv &&
    step $p ua tsvc report $O --runs runs-final.csv && echo "TIMED OK [$p]"
  done ;;
polybench)
  for O in $OUT/polybench/*/; do k=$(basename $O); O=${O%/}
    mac_decisions polybench $k $O || continue
    step $k ua oracle build $O --decisions $O/decisions-*.txt &&
    step $k ua oracle check $O &&
    step $k ua oracle time $O --rounds 30 --cpu 3 --only '^(O3|nounroll|decisions-.*)$' --runs runs-final.csv &&
    step $k ua oracle report $O --runs runs-final.csv && echo "TIMED OK [$k]"
  done ;;
*) echo "usage: $0 tsvc1|tsvc2|polybench"; exit 2 ;;
esac
echo DONE
