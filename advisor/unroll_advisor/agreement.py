"""Decision agreement: a confusion matrix of U* against -O3's own choice.

Rows are the factor -O3 applied to each loop's main body (the O3 variant's
`applied_U` in predictions.csv), columns the U* in a decisions file. Loops are
pooled over every output directory given, one count per loop. -O3 can apply
factors outside the swept set (x3, x5, ...), so the matrix need not be square.
Two extra labels keep every loop in the count:

  absent  -O3 left no main body (fully unrolled or deleted the loop).
  kept    the decisions file has no line for the loop, so it keeps -O3's
          choice: no main body was left to score, the model could not score
          every U, or (decisions-oracle) no U beat -O3.

-O3's factors can come from another sweep of the same benchmark (--o3-from),
e.g. the host whose executables were timed, when the decisions were made on a
host whose LLVM differs. Their loops.json must match.

Output: a Markdown table on stdout, and with --csv one row per loop.
"""

from __future__ import annotations

import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

from .advisor import decisions_name, paired

ABSENT, KEPT = "absent", "kept"
LOOP_FIELDS = ["bench", "loop", "function", "o3_U", "U_star"]


def o3_factors(out: Path) -> dict:
    """-O3's factor per loop: an int, ABSENT, or None if it was not measured."""
    o3: dict = {}
    with (out / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if r["variant"] != "O3" or (r.get("role") or "main") != "main":
                continue
            loop = int(r["loop"])
            if r["status"] == "absent":
                o3.setdefault(loop, ABSENT)
            elif r["status"] == "ok" and r["applied_U"]:
                o3[loop] = int(r["applied_U"])  # the same in every model's rows
            else:
                o3.setdefault(loop, None)
    return o3


def read_decisions(path: Path) -> dict:
    decisions = {}
    for line in path.read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            loop, u = line.split()
            decisions[int(loop)] = int(u)
    return decisions


def loop_pairs(out: Path, decisions_name: str, functions: str,
               o3_from: Path | None = None) -> list:
    """One row per loop in <out>/loops.json whose function matches, with -O3's
    factor from <o3_from>/<bench> if given, else from out."""
    path = out / decisions_name
    if not path.exists():
        sys.exit(f"{path} not found; run decide (or oracle report) first")
    decisions = read_decisions(path)
    o3 = o3_factors(paired(out, o3_from))
    bench = json.loads((out / "config.json").read_text())["bench"]["name"]
    rows = []
    for l in json.loads((out / "loops.json").read_text()):
        if not re.search(functions, l["function"]):
            continue
        rows.append({"bench": bench, "loop": l["id"], "function": l["function"],
                     "o3_U": o3.get(l["id"]), "U_star": decisions.get(l["id"], KEPT)})
    return rows


def _order(labels: set) -> list:
    nums = sorted(x for x in labels if isinstance(x, int))
    return nums + [x for x in (ABSENT, KEPT, None) if x in labels]


def _label(x) -> str:
    return "?" if x is None else str(x)


def matrix(rows: list) -> str:
    counts = Counter((r["o3_U"], r["U_star"]) for r in rows)
    rlabels = _order({r["o3_U"] for r in rows})
    clabels = _order({r["U_star"] for r in rows})
    lines = ["| -O3 U \\ U* | " + " | ".join(_label(c) for c in clabels) + " | total |",
             "| --: |" + " --: |" * (len(clabels) + 1)]
    for rl in rlabels:
        cells = [counts[(rl, c)] for c in clabels]
        lines.append(f"| {_label(rl)} | " + " | ".join(str(n) if n else "·" for n in cells)
                     + f" | {sum(cells)} |")
    totals = [sum(counts[(rl, c)] for rl in rlabels) for c in clabels]
    lines.append("| total | " + " | ".join(map(str, totals)) + f" | {len(rows)} |")

    # Agreement among loops where both sides chose a factor; KEPT means U* is
    # -O3's choice by construction, so it is counted on its own.
    both = [r for r in rows if isinstance(r["o3_U"], int) and isinstance(r["U_star"], int)]
    same = sum(r["o3_U"] == r["U_star"] for r in both)
    more = sum(r["U_star"] > r["o3_U"] for r in both)
    kept = sum(r["U_star"] == KEPT for r in rows)
    pct = f" ({100 * same / len(both):.0f}%)" if both else ""
    lines += ["", f"{len(rows)} loops. Of the {len(both)} where -O3 and U* both give a factor, "
                  f"U* = -O3 for {same}{pct}, U* > -O3 for {more}, U* < -O3 for "
                  f"{len(both) - same - more}. {kept} kept -O3's choice (no decision)."]
    return "\n".join(lines)


def agreement(outs: list, model: str, lam: float, functions: str,
              csv_path: Path | None, o3_from: Path | None = None) -> str:
    rows = [r for out in outs
            for r in loop_pairs(out, decisions_name(model, lam), functions, o3_from)]
    if not rows:
        sys.exit("no loops matched; check --functions")
    if csv_path:
        with csv_path.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=LOOP_FIELDS)
            w.writeheader()
            w.writerows({**r, "o3_U": _label(r["o3_U"])} for r in rows)
    return matrix(rows)
