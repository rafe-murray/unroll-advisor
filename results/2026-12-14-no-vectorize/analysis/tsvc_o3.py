"""TSVC: -O3 without vectorization against -O3 with it, per test, from each run's
session 2 (../2026-12-08-tsvc-timing/linux2). Separate sessions, so drift between them
is included.

usage: python3 analysis/tsvc_o3.py   (from this directory)
"""
import csv
import math
import statistics
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
VEC = HERE.parent / "2026-12-08-tsvc-timing" / "linux2"


def o3(path):
    return {r["test"]: float(r["median_s"]) for r in csv.DictReader(open(path))
            if r["config"] == "O3" and r["test"] != "total" and r["median_s"]}


ratios = []
for p in sorted((HERE / "linux2" / "tsvc").iterdir()):
    a, b = o3(p / "oracle" / "summary-final.csv"), o3(VEC / p.name / "oracle" / "summary-final.csv")
    ratios += [a[t] / b[t] for t in a if t in b and a[t] > 0 and b[t] > 0]
print(f"{len(ratios)} tests: geomean {math.exp(statistics.fmean(map(math.log, ratios))):.3f}, "
      f"{sum(x > 1.05 for x in ratios)} more than 5% slower without vectorization, "
      f"{sum(x < 0.95 for x in ratios)} more than 5% faster")
