"""Kernel-loop decisions and coverage with the loop vectorizer off, against the
vectorized runs. Kernel loops: PolyBench's kernel_* functions, TSVC's test functions.

usage: python3 analysis/decisions.py <TSVC sources>   (from this directory)

Per suite and model: kernel loops decided, the U* histogram, and kernel bodies the
model scored (Mac sweep), with the vectorized runs' numbers alongside. Also -O3's own
factor on the kernel loops' main bodies (linux2 sweep).
"""
import csv
import json
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "advisor"))
from unroll_advisor.tsvc import test_labels  # noqa: E402

HERE = Path(__file__).resolve().parent.parent
R = HERE.parent
TS = Path(sys.argv[1])
MODELS = ["mca", "uica", "uica-skl", "ithemal", "ithemal-147"]
labels = test_labels(TS / "tsc.inc")

VEC = {  # model -> where the vectorized decisions are, per suite
    "polybench": {"mca": R / "2026-11-30-polybench-9c0cc32/{b}",
                  "uica": R / "2026-12-03-uica-suite/suite/{b}",
                  "uica-skl": R / "2026-12-03-uica-suite/suite/{b}",
                  "ithemal": R / "2026-11-30-ithemal-in-range/suite/{b}",
                  "ithemal-147": R / "2026-11-30-ithemal-in-range/suite/{b}"},
    "tsvc": {m: R / "2026-12-08-tsvc-timing/linux2/{b}" for m in MODELS},
}


def kernel_ids(suite, loops_json):
    loops = json.loads(Path(loops_json).read_text())
    ok = (lambda f: f.startswith("kernel_")) if suite == "polybench" else (lambda f: f in labels)
    return {l["id"] for l in loops if ok(l["function"])}


def decisions(path, ids):
    if not Path(path).exists():
        return {}
    d = dict(map(int, line.split()) for line in Path(path).read_text().split("\n")
             if line.strip() and not line.startswith("#"))
    return {i: u for i, u in d.items() if i in ids}


def hist(c):
    return " ".join(f"U{u}:{c[u]}" for u in sorted(c, key=lambda u: (isinstance(u, str), str(u).zfill(3))))


for suite in ("polybench", "tsvc"):
    benches = sorted(p.name for p in (HERE / "mac" / suite).iterdir())
    total = 0
    novec, vec, scored = ({m: Counter() for m in MODELS} for _ in range(3))
    bodies = Counter()
    o3 = Counter()
    for b in benches:
        ids = kernel_ids(suite, HERE / "mac" / suite / b / "loops.json")
        total += len(ids)
        for m in MODELS:
            novec[m].update(decisions(HERE / "mac" / suite / b / f"decisions-{m}.txt", ids).values())
            vec[m].update(decisions(str(VEC[suite][m]).format(b=b) + f"/decisions-{m}.txt",
                                    kernel_ids(suite, str(VEC[suite][m]).format(b=b) + "/loops.json")).values())
        for r in csv.DictReader(open(HERE / "mac" / suite / b / "predictions.csv")):
            if r["variant"] != "O3" and r["model"] in scored and int(r["loop"]) in ids:
                if r["model"] == "mca":
                    bodies[suite] += 1
                scored[r["model"]][r["status"] == "ok"] += 1
        for r in csv.DictReader(open(HERE / "linux2" / suite / b / "predictions.csv")):
            if (r["variant"] == "O3" and r["model"] == "mca" and r["role"] == "main"
                    and int(r["loop"]) in ids):
                o3[int(r["applied_U"]) if r["applied_U"] else "?"] += 1
    print(f"\n{suite}: {len(benches)} benchmarks, {total} kernel loops, {bodies[suite]} kernel bodies")
    print(f"  -O3's own factor (no vectorization): {hist(o3)}")
    print("  model         decided  U* (no vectorization)                    | decided  U* (vectorized)"
          "                         | bodies scored")
    for m in MODELS:
        print(f"  {m:12} {sum(novec[m].values()):5}    {hist(novec[m]):40} | {sum(vec[m].values()):5}"
              f"    {hist(vec[m]):40} | {scored[m][True]}")
