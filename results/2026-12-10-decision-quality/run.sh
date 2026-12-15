#!/bin/bash
# Decision quality of all five models over PolyBench, from committed results only
# (nothing is swept or timed here; any host, no LLVM needed).
#   tau/<model>.{txt,csv}    per-loop Kendall tau-b against the 9c0cc32 oracle timings
#   agree/<model>.{md,csv}   U* against -O3's factor on linux2, kernel loops
#   then quality.py: U* vs. the measured best U, headroom captured, the summary tables.
# To add a timing session, append it to SESSIONS.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$here/../../advisor"
R=../results
PB=$R/2026-11-30-polybench-9c0cc32       # linux2 sweep, mca, per-(loop, U) oracle
ITH=$R/2026-11-30-ithemal-in-range/suite  # Mac sweep, ithemal and ithemal-147
UICA=$R/2026-12-03-uica-suite/suite       # Mac sweep, uica and uica-skl
mkdir -p "$here/tau" "$here/agree"

sweeps() {  # model -> the sweep directories holding its predictions
    case $1 in
        mca) ls -d $PB/*/ ;;
        ithemal|ithemal-147) ls -d $ITH/*/ ;;
        uica|uica-skl) ls -d $UICA/*/ ;;
    esac
}

for m in mca ithemal ithemal-147 uica uica-skl; do
    # --timings checks each sweep's loops.json against linux2's.
    python3 -m unroll_advisor tau $(sweeps $m) --model $m --timings $PB \
        --csv "$here/tau/$m.csv" > "$here/tau/$m.txt"
    # Only sweeps with a decisions file (ithemal-147 has none for jacobi-2d).
    dirs=$(for d in $(sweeps $m); do [ -f $d/decisions-$m.txt ] && echo $d; done)
    python3 -m unroll_advisor agree $dirs --model $m --o3-from $PB --functions '^kernel_' \
        --csv "$here/agree/$m.csv" > "$here/agree/$m.md"
done

# Kernel-level timing sessions, as name=dir:summary file:config template ({m} = model).
SESSIONS=(
    "lambda=$R/2026-12-03-lambda:summary-lambda.csv:decisions-{m}-l0"
    "ithemal=$R/2026-12-03-polybench-ithemal:summary-ithemal.csv:decisions-{m}"
    "uica=$R/2026-12-10-polybench-uica:summary-uica.csv:decisions-{m}"
)
python3 "$here/quality.py" "$here" --oracle $PB --oracle $R/2026-12-03-polybench-combos-104c9c3 \
    $(printf -- "--session %s " "${SESSIONS[@]}") > "$here/summary.md"
