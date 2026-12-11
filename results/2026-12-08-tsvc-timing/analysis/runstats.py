"""Per session: program runs, wall time spent, span, and the 1-minute load.

usage: python3 runstats.py <linux2 dir>
"""

import csv
import statistics
import sys
from datetime import datetime
from pathlib import Path

root = Path(sys.argv[1])
for name in ("runs.csv", "runs-final.csv"):
    runs = {}  # (program, round, config) -> (wall_s, load1, unix_time)
    for f in sorted(root.glob(f"*/oracle/{name}")):
        with f.open() as fh:
            for r in csv.DictReader(fh):
                runs[f.parent.parent.name, r["round"], r["config"]] = (
                    float(r["wall_s"]), float(r["load1"]), int(r["unix_time"]))
    if not runs:
        continue
    wall = sum(w for w, _, _ in runs.values())
    loads = sorted(l for _, l, _ in runs.values())
    t = sorted(u for _, _, u in runs.values())
    q = lambda p: loads[int(p * (len(loads) - 1))]
    fmt = lambda u: datetime.fromtimestamp(u).strftime("%m-%d %H:%M")
    print(f"{name}: {len(runs)} program runs, {wall / 3600:.1f} h of runs, "
          f"{fmt(t[0])} to {fmt(t[-1])}; load1 median {statistics.median(loads):.2f}, "
          f"p5-p95 {q(0.05):.2f}-{q(0.95):.2f}, max {loads[-1]:.2f}")
