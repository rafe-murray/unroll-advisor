"""Kernel loops only (kernel_* functions): how many Ithemal can decide. Arg: out/suite."""
import csv
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

root = Path(sys.argv[1])
loops = Counter()
status = defaultdict(set)  # (bench, loop) -> statuses of ithemal main rows over U variants
bodies = Counter()
for d in sorted(p for p in root.iterdir() if p.is_dir()):
    kern = {str(l["id"]) for l in json.loads((d / "loops.json").read_text())
            if l["function"].startswith("kernel_")}
    for r in csv.DictReader((d / "predictions.csv").open()):
        if r["loop"] not in kern or r["variant"] == "O3":
            continue
        if r["model"] == "ithemal":
            bodies["all"] += 1
            bodies["evex"] += int(r["evex"]) > 0
            bodies["unscored"] += r["status"] == "unscored"
            bodies["saturated"] += (r["status"] == "ok" and
                                    float(r["cycles_per_iter"]) < int(r["bhive_insts"]) / 4)
            bodies["at_ceiling"] += r["status"] == "ok" and float(r["cycles_per_iter"]) >= 20.9
            bodies["scored"] += r["status"] == "ok"
            if r["role"] == "main":
                status[d.name, r["loop"]].add(r["status"])
        elif r["model"] == "mca" and r["role"] == "main":
            status.setdefault((d.name, r["loop"]), set())
decided = {m: sum(1 for p in root.glob(f"*/decisions-{m}.txt")
                  for l in p.read_text().splitlines()
                  if not l.startswith("#") and l.split()[0] in
                  {str(x["id"]) for x in json.loads((p.parent / "loops.json").read_text())
                   if x["function"].startswith("kernel_")})
           for m in ("ithemal", "ithemal-147")}
print("kernel loops with a main body:", len(status))
print("  some U unscored (EVEX):", sum("unscored" in s for s in status.values()))
print("kernel-loop bodies:", dict(bodies))
print("kernel loops decided:", decided)
