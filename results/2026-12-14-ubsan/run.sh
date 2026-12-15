#!/bin/bash
# UBSan smoke run (the proposal's correctness plan): every PolyBench and TSVC
# configuration rebuilt with -fsanitize=undefined -fno-sanitize-recover=undefined
# and checked as usual, so any undefined behaviour aborts the run and fails the check.
# The decisions are the committed ones (lambda = 0), applied by loop ID after checking
# that the sanitized sweep tags the same loops (ID, function, source location).
#   run.sh polybench   sweep, oracle build (per (loop, U), combinations, decisions), check
#   run.sh tsvc [P..]  sweep, tsvc build (O3, U1..U16, decisions), check
# CF and OUT override the sanitizer flags and output directory. Four TSVC programs index
# aa[0][i] past row 0 of aa[256][256] in their own source (vbor, s258), which
# -fsanitize=array-bounds rejects in every config, -O3 included; they are re-run with
#   CF="-fsanitize=undefined -fno-sanitize=array-bounds -fno-sanitize-recover=undefined" \
#   OUT=out/ubsan-nobounds run.sh tsvc ControlLoops-dbl ControlLoops-flt Expansion-dbl Expansion-flt
# Run from the repository root on linux1 or linux2; LLVM_BIN, PB and TS point at the installs.
set -uo pipefail
cd "$(dirname "$0")/../../advisor"
R=../results
: "${LLVM_BIN:=/tmp/rmurra04/LLVM-23.1.4-Linux-X64/bin}"; export LLVM_BIN
: "${PB:=/tmp/rmurra04/polybench-c-4.2.1-beta}"
: "${TS:=/tmp/rmurra04/proj-tsvc/third_party/llvm-test-suite-682520a/MultiSource/Benchmarks/TSVC}"
CF=${CF:-"-fsanitize=undefined -fno-sanitize-recover=undefined"}
LF="-fsanitize=undefined"
OUT=${OUT:-out/ubsan}
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }
same() { python3 - "$1" "$2" <<'P'
import json, sys
# The recorded path depends on where the sources were checked out; compare file names.
key = lambda p: [(l["id"], l["function"], l["loc"]["file"].rsplit("/", 1)[-1], l["loc"]["line"])
                 for l in json.load(open(p))]
sys.exit(0 if key(sys.argv[1]) == key(sys.argv[2]) else f"loop IDs differ: {sys.argv[1]} {sys.argv[2]}")
P
}

case ${1:-} in
polybench)
  for k in $(sed 's|.*/||; s|\.c$||' $PB/utilities/benchmark_list); do
    O=$OUT/polybench/$k
    step $k ua sweep --polybench $PB --kernel $k --cflags="$CF" --ldflags="$LF" --models mca -o $O || continue
    step $k same $O/loops.json $R/2026-11-30-polybench-9c0cc32/$k/loops.json || continue
    dec=()
    for f in $R/2026-11-30-polybench-9c0cc32/$k/decisions-{mca,oracle}.txt \
             $R/2026-12-03-uica-suite/suite/$k/decisions-{uica,uica-skl}.txt \
             $R/2026-11-30-ithemal-in-range/suite/$k/decisions-{ithemal,ithemal-147}.txt; do
      [ -f $f ] && cp $f $O/ && dec+=($O/$(basename $f))
    done
    step $k ua oracle build $O --decisions "${dec[@]}" &&
    step $k ua oracle check $O && echo "UBSAN OK [$k]"
  done ;;
tsvc)
  shift
  for p in ${@:-$(ls $R/2026-12-08-tsvc-timing/linux2)}; do
    O=$OUT/tsvc/$p
    step $p ua sweep --tsvc $TS --program $p --cflags="$CF" --ldflags="$LF" --models mca -o $O || continue
    step $p same $O/loops.json $R/2026-12-08-tsvc-timing/linux2/$p/loops.json || continue
    cp $R/2026-12-08-tsvc-timing/linux2/$p/decisions-*.txt $O/
    step $p ua tsvc build $O --decisions $O/decisions-*.txt &&
    step $p ua tsvc check $O && echo "UBSAN OK [$p]"
  done ;;
*) echo "usage: $0 polybench|tsvc"; exit 2 ;;
esac
echo DONE
