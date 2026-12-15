#!/bin/bash
# Correctness with the loop vectorizer off (the proposal's -fno-vectorize check).
# A fresh sweep per benchmark with --cflags=-fno-vectorize, which the driver applies
# to its own -O3 pipeline as clang does (loop-vectorize<vectorize-forced-only>).
# Decisions come from llvm-mca on that sweep; the per-(loop, U) configs (PolyBench)
# and per-U configs (TSVC) cover every factor any model could choose for a loop.
#   run.sh polybench   sweep, decide, oracle build (per (loop, U), combinations, mca), check
#   run.sh tsvc        sweep, decide, tsvc build (O3, U1..U16, mca), check
# Each benchmark also logs how many loop instances of its O3 variant are vectorized (expect 0).
set -uo pipefail
cd "$(dirname "$0")/../../advisor"
: "${LLVM_BIN:=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin}"; export LLVM_BIN
: "${PB:=/tmp/rmurra04/polybench-c-4.2.1-beta}"
: "${TS:=/tmp/rmurra04/proj-tsvc/third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC}"
OUT=out/no-vectorize
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }
vectorized() { python3 - "$1" <<'P'
import csv, sys
rows = [r for r in csv.DictReader(open(sys.argv[1])) if r["variant"] == "O3" and r["model"] == "mca"]
print(f"vectorized loop instances in O3: {sum(r['vectorized'] == 'True' for r in rows)} of {len(rows)}")
P
}

case ${1:-} in
polybench)
  for k in $(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list); do
    O=$OUT/polybench/$k
    step $k ua sweep --polybench $PB --kernel $k --cflags=-fno-vectorize --models mca -o $O || continue
    vectorized $O/predictions.csv
    step $k ua decide $O --model mca &&
    step $k ua oracle build $O --decisions $O/decisions-mca.txt &&
    step $k ua oracle check $O && echo "NOVEC OK [$k]"
  done ;;
tsvc)
  for p in $(ls $TS | grep -E -- '-(dbl|flt)$'); do
    O=$OUT/tsvc/$p
    step $p ua sweep --tsvc $TS --program $p --cflags=-fno-vectorize --models mca -o $O || continue
    vectorized $O/predictions.csv
    step $p ua decide $O --model mca &&
    step $p ua tsvc build $O --decisions $O/decisions-mca.txt &&
    step $p ua tsvc check $O && echo "NOVEC OK [$p]"
  done ;;
*) echo "usage: $0 polybench|tsvc"; exit 2 ;;
esac
echo DONE
