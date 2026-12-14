#!/bin/bash
# linux2 -> Mac: copy each program's sweep and timing CSVs (not executables or
# bitcode) into linux2/<program>/, plus the run logs.
set -euo pipefail
cd "$(dirname "$0")"
R=/tmp/rmurra04/proj-tsvc
rsync -a --exclude='oracle/bin/' --exclude='oracle/build/' --exclude='oracle/decisions/' \
    --exclude='O3/' --exclude='U*/' --include='*/' --include='*.csv' --include='*.json' \
    --include='decisions-*.txt' --exclude='*' --prune-empty-dirs \
    linux2:$R/advisor/out/tsvc/ linux2/
rsync -a "linux2:$R/linux2-*.log" ./
