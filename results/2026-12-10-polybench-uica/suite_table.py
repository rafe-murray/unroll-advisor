"""Markdown table of each kernel's summary-uica.csv: ratio to -O3 [95% CI] for every
decisions-* config, plus the geometric mean of the ratios over the kernels with a 95%
bootstrap CI. The CI resamples each kernel's runs as `oracle report` does (config and
O3 independently, 2000 times) and takes the geometric mean of the resampled ratios.
Usage: python3 suite_table.py <results dir with one subdirectory per kernel>"""
import csv
import math
import random
import statistics
import sys
from collections import defaultdict
from pathlib import Path

CONFIGS = ["decisions-mca", "decisions-oracle", "decisions-uica", "decisions-uica-skl",
           "decisions-ithemal", "decisions-ithemal-147"]
TEXT = ["O3", "decisions-uica", "decisions-uica-skl"]
# PolyBench's benchmark_list order, as in ../2026-11-30-polybench-9c0cc32.
ORDER = ["correlation", "covariance", "2mm", "3mm", "atax", "bicg", "doitgen", "mvt", "gemm",
         "gemver", "gesummv", "symm", "syr2k", "syrk", "trmm", "cholesky", "durbin", "gramschmidt",
         "lu", "ludcmp", "trisolv", "deriche", "floyd-warshall", "nussinov", "adi", "fdtd-2d",
         "heat-3d", "jacobi-1d", "jacobi-2d", "seidel-2d"]
N = 2000

root = Path(sys.argv[1])
logs = {c: [] for c in CONFIGS}
samples = {c: [] for c in CONFIGS}  # per kernel: (config runs, O3 runs)
short = lambda c: c.removeprefix("decisions-")
print("| kernel | `-O3` median (s) | " + " | ".join(short(c) for c in CONFIGS)
      + " | `.text` " + " / ".join(short(c) for c in TEXT) + " (B) |")
print("| :-- | --: | " + " | ".join(":--" for _ in CONFIGS) + " | :-- |")
for k in ORDER:
    path = root / k / "summary-uica.csv"
    if not path.exists():
        continue
    rows = {r["config"]: r for r in csv.DictReader(open(path))}
    times = defaultdict(list)
    for r in csv.DictReader(open(root / k / "runs-uica.csv")):
        times[r["config"]].append(float(r["seconds"]))
    cells = []
    for c in CONFIGS:
        r = rows.get(c)
        if r is None:
            cells.append("—")
            continue
        ratio = float(r["ratio_to_O3"])
        logs[c].append(math.log(ratio))
        samples[c].append((times[r["same_as"] or c], times["O3"]))
        same = f" (= {short(r['same_as'])})" if r["same_as"] else ""
        cells.append(f"{ratio:.3f} [{float(r['ci_lo']):.3f}, {float(r['ci_hi']):.3f}]{same}")
    text = " / ".join(rows[c]["text_bytes"] if c in rows else "—" for c in TEXT)
    print(f"| {k} | {float(rows['O3']['median_s']):.4g} | " + " | ".join(cells) + f" | {text} |")
print()
rng = random.Random(0)
med = lambda xs: statistics.median(rng.choices(xs, k=len(xs)))
for c in CONFIGS:
    xs = logs[c]
    if not xs:
        continue
    boot = sorted(math.exp(statistics.fmean(math.log(med(a) / med(b)) for a, b in samples[c]))
                  for _ in range(N))
    print(f"- {c}: geometric mean {math.exp(statistics.fmean(xs)):.3f} "
          f"[{boot[int(0.025 * N)]:.3f}, {boot[int(0.975 * N) - 1]:.3f}] over {len(xs)} kernels")
