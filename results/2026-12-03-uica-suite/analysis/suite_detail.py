"""Numbers behind the uiCA suite README. Run from advisor/: python3 suite_detail.py <suite dir>"""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

root = Path(sys.argv[1])
MODELS = ("mca", "uica", "uica-skl")
rows = []
kernel = set()  # (bench, loop id) of loops in kernel_* functions
for d in sorted(p for p in root.iterdir() if p.is_dir()):
    kernel |= {(d.name, str(l["id"])) for l in json.loads((d / "loops.json").read_text())
               if l["function"].startswith("kernel_")}
    for r in csv.DictReader((d / "predictions.csv").open()):
        if r["model"] and r["variant"] != "O3":
            r["bench"] = d.name
            r["kernel"] = (d.name, r["loop"]) in kernel
            rows.append(r)


def key(r):
    return r["bench"], r["variant"], r["loop"], r["role"]


by = {m: {key(r): r for r in rows if r["model"] == m} for m in MODELS}

print("== bodies scored per model (all loops / kernel loops)")
for m in MODELS:
    for scope, keep in (("all", lambda r: True), ("kernel", lambda r: r["kernel"])):
        rs = [r for r in by[m].values() if keep(r)]
        st = Counter(r["status"] for r in rs)
        print(f"{m:9} {scope:6} bodies {len(rs):4}  " + "  ".join(f"{s}:{n}" for s, n in sorted(st.items())))

print("== uica unscored bodies: EVEX or not")
for m in ("uica", "uica-skl"):
    c = Counter((int(r["evex"]) > 0) for r in by[m].values() if r["status"] != "ok")
    print(f"{m:9} unscored with EVEX {c[True]}, without {c[False]}")

print("== SKL / CLX on bodies both score")
for scope, keep in (("all", lambda r: True), ("kernel", lambda r: r["kernel"])):
    ratios = [float(by["uica-skl"][k]["cycles_per_iter"]) / float(r["cycles_per_iter"])
              for k, r in by["uica"].items()
              if keep(r) and r["status"] == "ok" and by["uica-skl"].get(k, {}).get("status") == "ok"]
    diff = [x for x in ratios if abs(x - 1) > 1e-9]
    print(f"{scope:6} both scored {len(ratios)}  differ {len(diff)}"
          + (f"  min {min(diff):.3f} max {max(diff):.3f}" if diff else ""))

print("== uica / mca per body (scored by both), main bodies")
for scope, keep in (("all", lambda r: True), ("kernel", lambda r: r["kernel"])):
    rs = sorted(float(r["cycles_per_iter"]) / float(by["mca"][k]["cycles_per_iter"])
                for k, r in by["uica"].items()
                if keep(r) and r["role"] == "main" and r["status"] == "ok")
    print(f"{scope:6} n={len(rs)}  p10 {rs[len(rs)//10]:.2f}  median {rs[len(rs)//2]:.2f}  p90 {rs[9*len(rs)//10]:.2f}")

print("== decisions: loops decided and U* (all loops / kernel loops)")
dec = {}
for m in ("mca", "uica", "uica-skl"):
    dec[m] = {}
    for p in root.glob(f"*/decisions-{m}.txt"):
        for l in p.read_text().splitlines():
            if l.strip() and not l.startswith("#"):
                dec[m][p.parent.name, l.split()[0]] = int(l.split()[1])
    for scope, keep in (("all", lambda k: True), ("kernel", lambda k: k in kernel)):
        us = Counter(u for k, u in dec[m].items() if keep(k))
        print(f"{m:9} {scope:6} loops {sum(us.values()):4}  " + "  ".join(f"U{u}:{n}" for u, n in sorted(us.items())))

print("== agreement on kernel loops decided by both")
for a, b in (("uica", "uica-skl"), ("uica", "mca")):
    common = [k for k in dec[a] if k in dec[b] and k in kernel]
    same = sum(dec[a][k] == dec[b][k] for k in common)
    print(f"{a} vs {b}: {same} of {len(common)} same U*")

print("== -O3's own U on kernel main bodies vs uica U*")
o3 = {}
for d in sorted(p for p in root.iterdir() if p.is_dir()):
    for r in csv.DictReader((d / "predictions.csv").open()):
        if r["variant"] == "O3" and r["role"] == "main" and r["model"] == "uica":
            o3[d.name, r["loop"]] = int(r["applied_U"])
pairs = Counter((o3.get(k), u) for k, u in dec["uica"].items() if k in kernel)
print("(O3 U, uica U*):", dict(sorted(pairs.items(), key=lambda x: (str(x[0][0]), x[0][1]))))
