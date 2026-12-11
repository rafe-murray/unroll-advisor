#!/bin/bash
# Lambda sweep, timing phase (linux2, CPU 3): every config that run-static.sh
# built, 10 interleaved rounds per kernel, in the runs-lambda.csv session.
set -uo pipefail
cd /tmp/rmurra04/proj-lambda/advisor
ua() { python3 -m unroll_advisor "$@"; }
step() { local k=$1; shift; echo "+ [$k] $*"; "$@" || { echo "FAIL [$k] $*"; return 1; }; }

for k in $(ls out); do
  O=out/$k
  [ -e $O.static-failed ] && { echo "SKIP TIMING [$k]"; continue; }
  step $k ua oracle time $O --rounds 10 --cpu 3 --runs runs-lambda.csv &&
  step $k ua oracle report $O --runs runs-lambda.csv && echo "TIMED OK [$k]"
done
echo DONE
