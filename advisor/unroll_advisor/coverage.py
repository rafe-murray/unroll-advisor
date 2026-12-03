"""coverage: how much of a sweep each model scores, and how often its
predictions are impossible.

Counted per model over every loop body in the U variants (the O3 variant
repeats one of them), split by BHive size: at most 147 bytes once the jumps
are stripped (the p99 of BHive's Skylake blocks), or more.

  bodies          loop bodies found in the assembly
  evex            bodies with at least one EVEX-encoded (AVX-512) instruction
  scored          bodies the model predicted
  unscored_evex   bodies it could not score, with EVEX
  unscored_other  bodies it could not score, without EVEX
  out_of_range    bodies it left out by design (ithemal-147)
  saturated       scored bodies predicted faster than the rename stage
                  allows. Skylake and Cascade Lake rename at most 4 fused-
                  domain uops a cycle and every instruction takes a slot (with
                  the jumps stripped, nothing macro-fuses), so a block of n
                  instructions needs at least n/4 cycles. A prediction below
                  that is the model's ceiling, not the block.
  at_ceiling      scored bodies predicted within 5% of the model's ceiling
                  (Ithemal's ~22 cycles; models without one count 0). A block
                  may really take that long, so this is an upper bound on
                  saturation where `saturated` is a lower one.
"""

from __future__ import annotations

import csv
import json
from collections import Counter
from pathlib import Path

from .models import MODELS, IthemalInRange

RENAME_WIDTH = 4
NEAR_CEILING = 0.95
COUNTS = ["bodies", "evex", "scored", "unscored_evex", "unscored_other", "out_of_range",
          "saturated", "at_ceiling"]
FIELDS = ["bench", "model", "size"] + COUNTS
SIZES = (f"<={IthemalInRange.max_bytes}", f">{IthemalInRange.max_bytes}", "all")


def _order(item) -> tuple:
    (model, size), _ = item
    return model, SIZES.index(size)


def saturated(r: dict) -> bool:
    return (r["status"] == "ok"
            and float(r["cycles_per_iter"]) < int(r["bhive_insts"]) / RENAME_WIDTH)


def at_ceiling(r: dict) -> bool:
    ceiling = getattr(MODELS.get(r["model"]), "ceiling", None)
    return (r["status"] == "ok" and ceiling is not None
            and float(r["cycles_per_iter"]) >= NEAR_CEILING * ceiling)


def counts(out: Path) -> list:
    """FIELDS rows for one sweep's predictions.csv."""
    bench = json.loads((out / "config.json").read_text())["bench"]["name"]
    with (out / "predictions.csv").open() as f:
        rows = [r for r in csv.DictReader(f) if r["model"] and r["variant"] != "O3"]
    if rows and "evex" not in rows[0]:
        raise SystemExit(f"{out}: predictions.csv predates the evex column; sweep again")
    tally: dict = {}
    for r in rows:
        small = int(r["bhive_bytes"]) <= IthemalInRange.max_bytes
        for size in (SIZES[0] if small else SIZES[1], SIZES[2]):
            c = tally.setdefault((r["model"], size), Counter())
            evex = int(r["evex"]) > 0
            c["bodies"] += 1
            c["evex"] += evex
            c["scored"] += r["status"] == "ok"
            c["unscored_evex"] += r["status"] == "unscored" and evex
            c["unscored_other"] += r["status"] == "unscored" and not evex
            c["out_of_range"] += r["status"] == "out-of-range"
            c["saturated"] += saturated(r)
            c["at_ceiling"] += at_ceiling(r)
    return [{"bench": bench, "model": m, "size": s, **{k: c[k] for k in COUNTS}}
            for (m, s), c in sorted(tally.items(), key=_order)]


def coverage(outs: list, path: Path) -> Path:
    """Write the counts for each sweep, and their total over several, to path."""
    rows = [r for out in outs for r in counts(out)]
    if len(outs) > 1:
        total: dict = {}
        for r in rows:
            c = total.setdefault((r["model"], r["size"]), Counter())
            c.update({k: r[k] for k in COUNTS})
        rows += [{"bench": "total", "model": m, "size": s, **{k: c[k] for k in COUNTS}}
                 for (m, s), c in sorted(total.items(), key=_order)]
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS)
        w.writeheader()
        w.writerows(rows)
    widths = [max(len(str(r[k])) for r in rows + [dict(zip(FIELDS, FIELDS))]) for k in FIELDS]
    for r in [dict(zip(FIELDS, FIELDS))] + rows:
        print("  ".join(str(r[k]).rjust(w) for k, w in zip(FIELDS, widths)))
    return path
