"""Details behind the suite coverage totals. Run from advisor/: python3 suite_detail.py out/suite"""
import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path

root = Path(sys.argv[1])
rows = []
for p in sorted(root.glob("*/predictions.csv")):
    for r in csv.DictReader(p.open()):
        if r["model"] and r["variant"] != "O3":
            r["bench"] = p.parent.name
            rows.append(r)


def body(r):
    name = f"L{r['loop']}" + ("" if r["role"] == "main" else f"-{r['role']}")
    return (root / r["bench"] / r["variant"] / "blocks" / f"{name}.s").read_text()


print("== how far under the rename bound (prediction / bound), saturated bodies")
for m in ("ithemal", "mca"):
    ratios = sorted(float(r["cycles_per_iter"]) / (int(r["bhive_insts"]) / 4) for r in rows
                    if r["model"] == m and r["status"] == "ok"
                    and float(r["cycles_per_iter"]) < int(r["bhive_insts"]) / 4)
    if ratios:
        print(f"{m:8} n={len(ratios):3}  min {ratios[0]:.2f}  median {ratios[len(ratios)//2]:.2f}  max {ratios[-1]:.2f}")

print("== Ithemal unscored without EVEX: what the block contains")
causes = Counter()
for r in rows:
    if r["model"] == "ithemal" and r["status"] == "unscored" and int(r["evex"]) == 0:
        ops = {l.split()[0] for l in body(r).splitlines() if l.strip()}
        cause = ("call" if any(o.startswith("call") for o in ops) else
                 "ret" if "retq" in ops else "other:" + ",".join(sorted(ops))[:200])
        causes[cause, r["bench"]] += 1
for (c, b), n in sorted(causes.items()):
    print(f"{n:4}  {b:16} {c}")

print("== Ithemal scored bodies by size: share at the ceiling (>= 20.9 cycles)")
for lo, hi in ((0, 64), (64, 100), (100, 147), (147, 300), (300, 10**6)):
    s = [r for r in rows if r["model"] == "ithemal" and r["status"] == "ok"
         and lo < int(r["bhive_bytes"]) <= hi]
    at = sum(float(r["cycles_per_iter"]) >= 20.9 for r in s)
    print(f"({lo:4},{hi:7}] B  scored {len(s):4}  at ceiling {at:4}")

print("== decisions: loops decided, and U* distribution")
for m in ("ithemal", "ithemal-147"):
    us = Counter()
    for p in root.glob(f"*/decisions-{m}.txt"):
        for l in p.read_text().splitlines():
            if not l.startswith("#"):
                us[int(l.split()[1])] += 1
    print(f"{m:12} loops {sum(us.values()):4}  " + "  ".join(f"U{u}:{n}" for u, n in sorted(us.items())))

print("== in-range factors per loop for ithemal-147 (main bodies, U variants)")
inr = defaultdict(set)
for r in rows:
    if r["model"] == "ithemal-147" and r["role"] == "main" and r["applied_U"] == r["U"]:
        inr[r["bench"], r["loop"]]
        if int(r["bhive_bytes"]) <= 147:
            inr[r["bench"], r["loop"]].add(int(r["U"]))
c = Counter(max(v) if v else 0 for v in inr.values())
print("largest in-range U per loop:", dict(sorted(c.items())), " (0 = none in range)")
