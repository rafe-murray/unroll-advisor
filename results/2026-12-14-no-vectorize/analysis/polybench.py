"""PolyBench with the loop vectorizer off: per config, the geometric mean over the 30
kernels of the ratio to -O3, kernels significantly faster or slower (whole 95% CI
below or above 1) and the .text ratio. Then -O3 without vectorization against -O3
with it (../2026-12-03-polybench-ithemal, 30 rounds), per kernel, across sessions.

usage: python3 analysis/polybench.py   (from this directory)
"""
import csv
import math
import statistics
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
CONFIGS = ["nounroll", "decisions-mca", "decisions-uica", "decisions-uica-skl",
           "decisions-ithemal", "decisions-ithemal-147"]


def gm(xs):
    return math.exp(statistics.fmean(map(math.log, xs)))


def rows(path):
    return {r["config"]: r for r in csv.DictReader(open(path))}


def timed(rs, c):
    """The row whose timing stands for config c (configs that share an executable)."""
    r = rs[c]
    while not r["ratio_to_O3"] and r["same_as"]:
        r = rs[r["same_as"]]
    return r


kernels = sorted((HERE / "linux2" / "polybench").iterdir())
print("| config | kernels | time / -O3 | faster | slower | .text / -O3 |")
print("| :-- | --: | --: | --: | --: | --: |")
for c in CONFIGS:
    ratio, text, fast, slow = [], [], 0, 0
    for k in kernels:
        rs = rows(k / "oracle" / "summary-final.csv")
        if c not in rs:
            continue
        r = timed(rs, c)
        ratio.append(float(r["ratio_to_O3"]))
        fast += float(r["ci_hi"]) < 1
        slow += float(r["ci_lo"]) > 1
        text.append(int(rs[c]["text_bytes"]) / int(rs["O3"]["text_bytes"]))
    print(f"| {c} | {len(ratio)} | {gm(ratio):.3f} | {fast} | {slow} | {gm(text):.3f} |")

print("\n-O3 without vectorization / -O3 with it (median times, separate sessions):")
both = []
for k in kernels:
    a = float(rows(k / "oracle" / "summary-final.csv")["O3"]["median_s"])
    b = float(rows(HERE.parent / "2026-12-03-polybench-ithemal" / k.name / "summary-ithemal.csv")["O3"]["median_s"])
    both.append((a / b, k.name))
print(f"  geomean {gm([x for x, _ in both]):.3f}; " +
      ", ".join(f"{n} {x:.2f}" for x, n in sorted(both)[:3]) + " ... " +
      ", ".join(f"{n} {x:.2f}" for x, n in sorted(both)[-5:]))
