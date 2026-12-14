"""Session 2 over the suite: -O3 against the oracle's and each advisor's decisions.

usage: python3 session2.py <linux2 dir> [--csv out.csv]

Reads each program's oracle/summary-final.csv (session 2) and
oracle/summary.csv (session 1). Per config, over all timed tests: the
geometric mean of the per-test ratio to -O3, tests significantly faster or
slower (whole 95% CI below or above 1), the geometric mean of the programs'
total-time ratios, programs significantly faster or slower, the geometric
mean .text ratio, and headroom captured, (1 - geomean) / (1 - oracle's
geomean). Then the oracle's tests (those it changed): their session-1 ratio
against their re-timed session-2 ratio.
"""

import csv
import math
import statistics
import sys
from collections import defaultdict
from pathlib import Path

CONFIGS = ["decisions-oracle", "decisions-mca", "decisions-uica", "decisions-uica-skl",
           "decisions-ithemal", "decisions-ithemal-147"]


def gm(xs):
    return math.exp(statistics.fmean(map(math.log, xs))) if xs else float("nan")


def read(path):
    with path.open() as f:
        return {(r["config"], r["test"]): r for r in csv.DictReader(f)}


root = Path(sys.argv[1])
progs = sorted(p.parent.parent for p in root.glob("*/oracle/summary-final.csv"))
per_test = defaultdict(list)    # config -> [ratio]
sig = defaultdict(lambda: [0, 0])
totals = defaultdict(list)
tot_sig = defaultdict(lambda: [0, 0])
text = defaultdict(list)
oracle_tests = []               # (session-1 best ratio, session-2 ratio)
rows_out = []
for p in progs:
    s2 = read(p / "oracle" / "summary-final.csv")
    s1 = read(p / "oracle" / "summary.csv")
    tests = sorted({t for c, t in s2 if c == "O3" and t != "total"})
    oracle_loops = [l for l in (p / "decisions-oracle.txt").read_text().splitlines()
                    if l and l[0] != "#"]
    o3_text = int(s2["O3", "total"]["text_bytes"])
    for c in CONFIGS:
        if (c, "total") not in s2:
            continue
        tot = s2[c, "total"]
        if tot["ratio_to_O3"]:
            totals[c].append(float(tot["ratio_to_O3"]))
            tot_sig[c][0] += float(tot["ci_hi"]) < 1
            tot_sig[c][1] += float(tot["ci_lo"]) > 1
        text[c].append(int(tot["text_bytes"]) / o3_text)
        rows_out.append({"program": p.name, "config": c, "total_ratio": tot["ratio_to_O3"],
                         "ci_lo": tot["ci_lo"], "ci_hi": tot["ci_hi"],
                         "geomean_ratio": tot["geomean_ratio"],
                         "text_ratio": f"{int(tot['text_bytes']) / o3_text:.4f}"})
        for t in tests:
            r = s2.get((c, t))
            if r and r["ratio_to_O3"]:
                per_test[c].append(float(r["ratio_to_O3"]))
                sig[c][0] += float(r["ci_hi"]) < 1
                sig[c][1] += float(r["ci_lo"]) > 1
    # Tests the oracle changed: the best significant U in session 1.
    if oracle_loops:
        for t in tests:
            best = [s1[c, t] for c in ("U1", "U2", "U4", "U8", "U16")
                    if (c, t) in s1 and s1[c, t]["ratio_to_O3"]]
            if not best:
                continue
            b = min(best, key=lambda r: float(r["median_s"]))
            r2 = s2.get(("decisions-oracle", t))
            if float(b["ci_hi"]) < 1 and r2 and r2["ratio_to_O3"]:
                oracle_tests.append((float(b["ratio_to_O3"]), float(r2["ratio_to_O3"]),
                                     float(r2["ci_hi"]) < 1))

o_gm = gm(per_test["decisions-oracle"])
o_tot = gm(totals["decisions-oracle"])
n_tests = len(per_test["decisions-oracle"])
print(f"{len(progs)} programs, {n_tests} timed tests")
print(f"{'config':>22} {'tests gm':>9} {'faster*':>8} {'slower*':>8} {'programs gm':>12} "
      f"{'faster*':>8} {'slower*':>8} {'.text gm':>9} {'captured':>9}")
for c in CONFIGS:
    g, tg = gm(per_test[c]), gm(totals[c])
    cap = (1 - g) / (1 - o_gm) if c != "decisions-oracle" and o_gm < 1 else float("nan")
    print(f"{c:>22} {g:9.4f} {sig[c][0]:8} {sig[c][1]:8} {tg:12.4f} {tot_sig[c][0]:8} "
          f"{tot_sig[c][1]:8} {gm(text[c]):9.3f} {cap:9.0%}")
if oracle_tests:
    s1r = [a for a, b, s in oracle_tests]
    s2r = [b for a, b, s in oracle_tests]
    print(f"\noracle's {len(oracle_tests)} tests: session-1 best geomean {gm(s1r):.4f}, "
          f"re-timed in session 2 {gm(s2r):.4f}; still significant in session 2: "
          f"{sum(s for a, b, s in oracle_tests)}; re-timed slower than -O3: "
          f"{sum(b > 1 for b in s2r)}")
if len(sys.argv) > 3 and sys.argv[2] == "--csv":
    with open(sys.argv[3], "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows_out[0]))
        w.writeheader()
        w.writerows(rows_out)
