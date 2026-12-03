"""What uiCA's unscored bodies contain, which function they are in, and the kernel
loops where uica and mca pick different U*. Run from advisor/: python3 unscored.py <suite dir>"""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

root = Path(sys.argv[1])
CULPRITS = ("call", "mulx", "vpmuludq", "vpmullq", "vpmovqd")


def body(d: Path, r: dict) -> str:
    name = f"L{r['loop']}" + ("" if r["role"] == "main" else f"-{r['role']}")
    return (d / r["variant"] / "blocks" / f"{name}.s").read_text()


causes = Counter()
for d in sorted(p for p in root.iterdir() if p.is_dir()):
    fn = {str(l["id"]): l["function"] for l in json.loads((d / "loops.json").read_text())}
    for r in csv.DictReader((d / "predictions.csv").open()):
        if r["model"] != "uica" or r["variant"] == "O3" or r["status"] == "ok":
            continue
        ops = {l.split()[0] for l in body(d, r).splitlines() if l.strip() and not l.startswith(("#", "."))}
        hit = sorted({c for c in CULPRITS for o in ops if o.startswith(c)}) or ["other"]
        causes[fn[r["loop"]].split("_")[0], int(r["evex"]) > 0, ",".join(hit)] += 1
print("== uica (CLX) unscored bodies: (function prefix, evex, culprit opcodes): count")
for k, n in sorted(causes.items()):
    print(f"{n:4}  {k}")


def decisions(p: Path) -> dict:
    return {l.split()[0]: int(l.split()[1]) for l in p.read_text().splitlines()
            if l.strip() and not l.startswith("#")}


print("== kernel loops where uica U* != mca U*: bench loop mca uica, and uica cycles/orig iter per U")
for d in sorted(p for p in root.iterdir() if p.is_dir()):
    kern = {str(l["id"]) for l in json.loads((d / "loops.json").read_text())
            if l["function"].startswith("kernel_")}
    mca, uica = decisions(d / "decisions-mca.txt"), decisions(d / "decisions-uica.txt")
    for loop in sorted(kern & mca.keys() & uica.keys(), key=int):
        if mca[loop] != uica[loop]:
            # weighted is blank without a constant trip count; then the main instance alone
            per_u = {r["U"]: r["weighted_cycles_per_orig_iter"] or r["cycles_per_orig_iter"]
                     for r in csv.DictReader((d / "predictions.csv").open())
                     if r["model"] == "uica" and r["loop"] == loop and r["role"] == "main"
                     and r["variant"] != "O3" and r["instance"] == "0"}
            print(f"{d.name:15} L{loop:3} mca U{mca[loop]:<3} uica U{uica[loop]:<3}", per_u)
