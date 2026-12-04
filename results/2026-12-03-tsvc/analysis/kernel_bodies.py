"""Body-level coverage of TSVC's kernel loops only, -O3's own factors, and
per-program sweep wall times.

usage: python3 kernel_bodies.py <suite dir> <tsc.inc> <timing.csv>

Bodies are counted as `coverage` counts them: one per (loop, U variant,
instance), O3 variant left out.
"""

import csv
import json
import statistics
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from tsvc_summary import MODELS, kernel_functions  # noqa: E402

suite, tsc_inc, timing = Path(sys.argv[1]), Path(sys.argv[2]), Path(sys.argv[3])
kernels = kernel_functions(tsc_inc)
c = Counter()
o3 = Counter()
for d in sorted(p.parent for p in suite.glob("*/predictions.csv")):
    fn = {l["id"]: l["function"] for l in json.loads((d / "loops.json").read_text())}
    with (d / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if fn[int(r["loop"])] not in kernels:
                continue
            if r["variant"] == "O3":
                if r["role"] == "main" and r["model"] in ("", "mca"):
                    o3[r["applied_U"] if r["status"] == "ok" else r["status"]] += 1
                continue
            if r["model"] not in MODELS:
                continue
            m = r["model"]
            c[m, "bodies"] += 1
            c[m, "evex"] += int(r["evex"] not in ("", "0"))
            c[m, r["status"]] += 1
for m in MODELS:
    n = c[m, "bodies"]
    print(f"{m:12} kernel bodies {n}  evex {c[m, 'evex']} ({c[m, 'evex'] / n:.0%})  "
          f"ok {c[m, 'ok']} ({c[m, 'ok'] / n:.0%})  unscored {c[m, 'unscored']}  "
          f"out-of-range {c[m, 'out-of-range']}")
print("O3's own factor on kernel loops' main body:", dict(o3.most_common()))
with timing.open() as f:
    rows = [r for r in csv.DictReader(f) if r["program"] != "total"]
s = sorted(float(r["sweep_s"]) for r in rows)
print(f"sweep wall s: min {s[0]:.0f} median {statistics.median(s):.0f} max {s[-1]:.0f}; "
      f"programs over 120 s: {sum(x > 120 for x in s)}")
model_s = [sum(float(r[f"{m}_s"]) for m in MODELS) for r in rows]
print(f"model scoring s per program: median {statistics.median(model_s):.0f}; "
      f"opt+llc median {statistics.median(float(r['opt_s']) + float(r['llc_s']) for r in rows):.2f}")
