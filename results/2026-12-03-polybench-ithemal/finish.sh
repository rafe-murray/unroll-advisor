#!/bin/bash
# Runs detached on linux2 next to run-ithemal.sh, so the run finishes without the Mac:
# waits for run-ithemal.sh to exit, copies each kernel's results out of tmpfs /tmp into
# $HOME (persistent), builds the suite table, and marks linux2 free for the next session.
set -uo pipefail
S=/tmp/rmurra04/proj-ithemal-suite
D=$HOME/ithemal-results/2026-12-03-polybench-ithemal
while pgrep -f -x '/bin/bash ./run-ithemal.sh' > /dev/null; do sleep 60; done
mkdir -p $D
cp $S/run-ithemal.sh $S/run-ithemal.log $S/same_loops.py $S/suite_table.py $S/finish.sh $D/
for k in $(ls $S/advisor/out); do
  [ -d $S/advisor/out/$k ] || continue
  O=$S/advisor/out/$k
  mkdir -p $D/$k
  cp $O/config.json $O/loops.json $O/decisions-*.txt $O/oracle/configs.csv $O/oracle/check.csv $D/$k/
  cp $O/oracle/runs-ithemal.csv $O/oracle/summary-ithemal.csv $D/$k/ 2>/dev/null
done
python3 $D/suite_table.py $D > $D/table.md 2>&1
if grep -q '^DONE' $S/run-ithemal.log; then status=finished; else status=stopped-early; fi
echo "$status $(date '+%F %T %Z'): Ithemal suite timing is over; linux2 is free. Results in $D" \
  | tee $D/STATUS /tmp/rmurra04/LINUX2-FREE-ithemal
