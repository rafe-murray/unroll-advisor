"""Markdown table of each kernel's summary-ithemal.csv: ratio to -O3 [95% CI] for
every decisions-* config, plus the geometric mean of the ratios over the kernels.
Usage: python3 suite_table.py <results dir with one subdirectory per kernel>"""
import csv
import math
import sys
from pathlib import Path

CONFIGS = ["decisions-mca", "decisions-oracle", "decisions-ithemal", "decisions-ithemal-147"]
# PolyBench's benchmark_list order, as in ../2026-11-30-polybench-9c0cc32.
ORDER = ["correlation", "covariance", "2mm", "3mm", "atax", "bicg", "doitgen", "mvt", "gemm",
         "gemver", "gesummv", "symm", "syr2k", "syrk", "trmm", "cholesky", "durbin", "gramschmidt",
         "lu", "ludcmp", "trisolv", "deriche", "floyd-warshall", "nussinov", "adi", "fdtd-2d",
         "heat-3d", "jacobi-1d", "jacobi-2d", "seidel-2d"]

root = Path(sys.argv[1])
logs = {c: [] for c in CONFIGS}
print("| kernel | `-O3` median (s) | " + " | ".join(c.removeprefix("decisions-") for c in CONFIGS)
      + " | `.text` O3 / ithemal / ithemal-147 (B) |")
print("| :-- | --: | " + " | ".join(":--" for _ in CONFIGS) + " | :-- |")
for k in ORDER:
    path = root / k / "summary-ithemal.csv"
    if not path.exists():
        continue
    rows = {r["config"]: r for r in csv.DictReader(open(path))}
    cells = []
    for c in CONFIGS:
        r = rows.get(c)
        if r is None:
            cells.append("—")
            continue
        ratio = float(r["ratio_to_O3"])
        logs[c].append(math.log(ratio))
        same = " (= O3)" if r["same_as"] == "O3" else ""
        cells.append(f"{ratio:.3f} [{float(r['ci_lo']):.3f}, {float(r['ci_hi']):.3f}]{same}")
    text = " / ".join(rows[c]["text_bytes"] if c in rows else "—"
                      for c in ("O3", "decisions-ithemal", "decisions-ithemal-147"))
    print(f"| {k} | {float(rows['O3']['median_s']):.4g} | " + " | ".join(cells) + f" | {text} |")
print()
for c in CONFIGS:
    xs = logs[c]
    if xs:
        print(f"- {c}: geometric mean {math.exp(sum(xs) / len(xs)):.3f} over {len(xs)} kernels")
