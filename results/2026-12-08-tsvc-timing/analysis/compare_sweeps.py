"""How the timing build's sweep differs from the coverage run's (no timer flags).

usage: python3 compare_sweeps.py <coverage suite dir> <timing suite dir>

Per model: decisions that changed, rows whose status changed, and rows whose
predicted cycles changed, matching rows by (loop, variant, role, instance, model).
Also whether every program's loops.json (id, function, line) is the same.
"""

import csv
import json
import sys
from collections import Counter
from pathlib import Path

MODELS = ["mca", "ithemal", "ithemal-147", "uica", "uica-skl"]


def rows(path: Path) -> dict:
    with path.open() as f:
        return {(r["loop"], r["variant"], r["role"], r["instance"], r["model"]): r
                for r in csv.DictReader(f)}


def decisions(path: Path) -> dict:
    if not path.exists():
        return {}
    return dict(l.split() for l in path.read_text().splitlines() if l and l[0] != "#")


def loop_key(path: Path) -> list:
    return [(l["id"], l["function"], (l.get("loc") or {}).get("line"))
            for l in json.loads(path.read_text())]


old_dir, new_dir = Path(sys.argv[1]), Path(sys.argv[2])
c = Counter()
for new in sorted(new_dir.glob("*/predictions.csv")):
    p = new.parent.name
    old = old_dir / p / "predictions.csv"
    c["loops.json same"] += loop_key(old.parent / "loops.json") == loop_key(new.parent / "loops.json")
    a, b = rows(old), rows(new)
    c["rows only in one"] += len(a.keys() ^ b.keys())
    for k in a.keys() & b.keys():
        m = k[4] or "-"
        c[m, "rows"] += 1
        c[m, "status changed"] += a[k]["status"] != b[k]["status"]
        c[m, "cycles changed"] += a[k].get("cycles_per_iter") != b[k].get("cycles_per_iter")
        c[m, "bytes changed"] += a[k].get("bytes") != b[k].get("bytes")
    for m in MODELS:
        da, db = decisions(old.parent / f"decisions-{m}.txt"), decisions(new.parent / f"decisions-{m}.txt")
        c[m, "decided"] += len(db)
        c[m, "decisions changed"] += sum(da.get(l) != u for l, u in db.items()) + len(da.keys() - db.keys())
print(f"programs with the same loops.json: {c['loops.json same']}; rows in one run only: "
      f"{c['rows only in one']}")
for m in MODELS:
    print(f"{m:12} rows {c[m, 'rows']:5}  status changed {c[m, 'status changed']:4}  "
          f"cycles changed {c[m, 'cycles changed']:4}  bytes changed {c[m, 'bytes changed']:4}  "
          f"decisions changed {c[m, 'decisions changed']:3} of {c[m, 'decided']}")
