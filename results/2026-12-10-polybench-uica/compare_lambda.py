"""This session (30 rounds) against the lambda session's lambda = 0 points (10 rounds,
../2026-12-03-lambda/points.csv), for the models both timed. The decisions files are
byte-identical between the two (mca against ../2026-11-30-polybench-9c0cc32).
Prints, per model: geometric mean of the ratio to -O3 in each session, the median and
largest per-kernel change, and how many 30-round ratios fall inside the 10-round CI.
Usage: python3 compare_lambda.py <this results dir> <lambda results dir>"""
import csv
import math
import statistics
import sys
from pathlib import Path

MODELS = ["mca", "uica", "uica-skl", "ithemal", "ithemal-147"]
here, lam = Path(sys.argv[1]), Path(sys.argv[2])
old = {(p["kernel"], p["model"]): p for p in csv.DictReader(open(lam / "points.csv"))
       if p["lambda"] in ("0", "0.0") and p["time_ratio"]}
gm = lambda xs: math.exp(statistics.fmean(map(math.log, xs)))
print("| model | kernels | 10 rounds (λ session) | 30 rounds (this session) "
      "| median per-kernel change | largest change | 30-round ratio in 10-round CI |")
print("| :-- | --: | --: | --: | --: | :-- | --: |")
for m in MODELS:
    a, b, inside, diffs = [], [], 0, []
    for kdir in sorted(p for p in here.iterdir() if (p / "summary-uica.csv").exists()):
        rows = {r["config"]: r for r in csv.DictReader(open(kdir / "summary-uica.csv"))}
        r, p = rows.get(f"decisions-{m}"), old.get((kdir.name, m))
        if r is None or p is None:
            continue
        x, y = float(p["time_ratio"]), float(r["ratio_to_O3"])
        a.append(x); b.append(y); diffs.append((y / x, kdir.name))
        inside += float(p["ci_lo"]) <= y <= float(p["ci_hi"])
    if not a:
        continue
    big = max(diffs, key=lambda d: abs(math.log(d[0])))
    print(f"| {m} | {len(a)} | {gm(a):.3f} | {gm(b):.3f} "
          f"| {statistics.median(abs(d - 1) for d, _ in diffs):.1%} "
          f"| {big[1]} {big[0]:.3f}× | {inside} of {len(a)} |")
