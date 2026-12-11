"""The lambda trade-off curve: for each model and lambda, speedup over -O3
against .text size relative to -O3.

python3 curve.py [dir]   (default: this file's directory)

Reads <dir>/<kernel>/configs.csv and, once timed, summary-lambda.csv.
Writes <dir>/points.csv (one row per kernel, model and lambda, plus nounroll)
and <dir>/curve.csv (geometric means over the kernels). A time ratio below 1
is faster than -O3; speedup is its inverse.
"""
import csv
import math
import re
import sys
from collections import defaultdict
from pathlib import Path

NAME = re.compile(r"^decisions-(?P<model>.+)-l(?P<lam>[0-9.e-]+)$")


def read(path: Path) -> list:
    with path.open() as f:
        return list(csv.DictReader(f))


def geomean(xs: list) -> float:
    return math.exp(sum(map(math.log, xs)) / len(xs))


def main(root: Path) -> None:
    points = []
    for kdir in sorted(p for p in root.iterdir() if (p / "configs.csv").exists()):
        configs = {c["config"]: c for c in read(kdir / "configs.csv")}
        summary = kdir / "summary-lambda.csv"
        times = {s["config"]: s for s in read(summary)} if summary.exists() else {}
        o3_text = int(configs["O3"]["text_bytes"])
        for name, c in configs.items():
            m = NAME.match(name)
            if m:
                model, lam = m["model"], float(m["lam"])
            elif name == "nounroll":
                model, lam = "nounroll", ""
            else:
                continue
            s = times.get(name, {})
            points.append({"kernel": kdir.name, "model": model, "lambda": lam,
                           "text_bytes": c["text_bytes"],
                           "text_ratio": f"{int(c['text_bytes']) / o3_text:.4f}",
                           "same_as": c["same_as"],
                           "time_ratio": s.get("ratio_to_O3", ""),
                           "ci_lo": s.get("ci_lo", ""), "ci_hi": s.get("ci_hi", "")})
    with (root / "points.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(points[0]))
        w.writeheader()
        w.writerows(points)

    groups = defaultdict(list)
    for p in points:
        groups[(p["model"], p["lambda"])].append(p)
    rows = []
    for (model, lam), ps in sorted(groups.items(), key=lambda kv: (kv[0][0], kv[0][1] or 0)):
        timed = [p for p in ps if p["time_ratio"]]
        t = geomean([float(p["time_ratio"]) for p in timed]) if timed else None
        rows.append({"model": model, "lambda": lam, "kernels": len(ps), "timed": len(timed),
                     "text_ratio": f"{geomean([float(p['text_ratio']) for p in ps]):.4f}",
                     "time_ratio": f"{t:.4f}" if t else "",
                     "speedup": f"{1 / t:.4f}" if t else ""})
    with (root / "curve.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    for r in rows:
        print(f"{r['model']:>12} λ={str(r['lambda']):>7}  n={r['kernels']:>2} "
              f"timed={r['timed']:>2}  .text×{r['text_ratio']}  speedup {r['speedup'] or '-'}")


if __name__ == "__main__":
    main(Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).parent)
