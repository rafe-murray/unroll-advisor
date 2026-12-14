"""Session 1 over the suite: every kernel loop at U, per test, against -O3.

usage: python3 session1.py <linux2 dir>

<linux2 dir> holds one directory per TSVC program, with oracle/summary.csv from
`tsvc report` and decisions-oracle.txt. Prints, per U, the geometric mean over
tests of the time ratio to -O3, and how many tests are significantly faster or
slower (whole 95% CI below or above 1); then the per-test oracle: tests where
some U beats -O3 significantly, and the distribution of their best ratio.
"""

import csv
import math
import statistics
import sys
from collections import Counter
from pathlib import Path

root = Path(sys.argv[1])
by_u = {u: [] for u in ("1", "2", "4", "8", "16")}
faster, slower = Counter(), Counter()
best = {}  # (program, test) -> (ratio, U, significant)
untimed = []
for s in sorted(root.glob("*/oracle/summary.csv")):
    prog = s.parent.parent.name
    with s.open() as f:
        rows = [r for r in csv.DictReader(f) if r["test"] != "total"]
    for r in rows:
        if r["config"] == "O3":
            continue
        if not r["ratio_to_O3"]:
            if r["config"] == "U1":
                untimed.append(f"{prog}/{r['test']}")
            continue
        ratio, u = float(r["ratio_to_O3"]), r["U"]
        by_u[u].append(ratio)
        faster[u] += float(r["ci_hi"]) < 1
        slower[u] += float(r["ci_lo"]) > 1
        key = (prog, r["test"])
        cand = (ratio, int(u), float(r["ci_hi"]) < 1)
        if key not in best or cand[:2] < best[key][:2]:
            best[key] = cand

n = len(next(iter(by_u.values())))
print(f"{len(best)} timed tests in {len(set(p for p, _ in best))} programs; untimed: {untimed}")
print(f"{'U':>3} {'geomean':>8} {'faster*':>8} {'slower*':>8}  (of {n} tests; * = whole CI past 1)")
for u, xs in by_u.items():
    gm = math.exp(statistics.fmean(map(math.log, xs)))
    print(f"{u:>3} {gm:8.3f} {faster[u]:8} {slower[u]:8}")

sig = sorted(r for r, u, s in best.values() if s)
print(f"\noracle: {len(sig)} of {len(best)} tests have a U beating -O3 with the whole CI below 1")
if sig:
    print(f"  their best ratio: min {sig[0]:.3f}, median {statistics.median(sig):.3f}, "
          f"max {sig[-1]:.3f}; best U: "
          + ", ".join(f"U{u}: {c}" for u, c in sorted(Counter(
              u for r, u, s in best.values() if s).items())))
    gm = math.exp(statistics.fmean(math.log(r if s else 1.0) for r, u, s in best.values()))
    print(f"  geomean over all tests, taking the oracle's ratio where significant and 1 "
          f"elsewhere: {gm:.3f}")
    print("  largest wins: " + ", ".join(
        f"{p}/{t} U{u} {r:.3f}" for (p, t), (r, u, s) in
        sorted(best.items(), key=lambda kv: kv[1][0])[:8] if s))
loops = sum(1 for d in root.glob("*/decisions-oracle.txt")
            for l in d.read_text().splitlines() if l and l[0] != "#")
print(f"decisions-oracle.txt lines (loops) over the suite: {loops}")
