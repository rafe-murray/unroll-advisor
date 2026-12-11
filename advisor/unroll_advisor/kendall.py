"""Kendall tau between predicted cycles and measured time, per loop across U.

For each loop the oracle timed, the predicted cost at each U is the one decide()
ranks by (weighted_cycles_per_orig_iter, else cycles_per_orig_iter), and the
measured cost is the median time of the L<loop>-U<U> config in summary.csv.
Every other loop is at -O3's choice in those configs, so the program's time
ranks the U of one loop the same way its time per source iteration would.

tau-b corrects for ties, which are common on both sides: llvm-mca often
predicts the same cost at every U, and configs with the same assembly share
one measurement (same_as). With every prediction tied, tau is undefined.

Over many loops, the pooled tau-b sums concordant and discordant pairs within
each loop (never across loops, whose times are not comparable) before
dividing. A loop with n U values contributes n(n-1)/2 pairs.

The predictions and the timings can come from different sweeps of the same
benchmark (--timings): e.g. a model that only runs on one host, scored there,
against the oracle timed on another. Their loops.json must match.
"""

from __future__ import annotations

import csv
import json
import math
from collections import Counter
from pathlib import Path

from . import advisor

FIELDS = ["kernel", "loop", "model", "n", "tau_b", "concordant", "discordant",
          "tied_pred", "tied_meas", "pred_best_U", "meas_best_U"]


def pair_counts(xs, ys) -> Counter:
    """Pairs that are concordant, discordant, and tied in x, in y, or in both."""
    c = Counter(concordant=0, discordant=0, tied_x=0, tied_y=0, tied_xy=0)
    for i in range(len(xs)):
        for j in range(i + 1, len(xs)):
            dx, dy = xs[i] - xs[j], ys[i] - ys[j]
            if dx == 0 and dy == 0:
                c["tied_xy"] += 1
            elif dx == 0:
                c["tied_x"] += 1
            elif dy == 0:
                c["tied_y"] += 1
            elif (dx > 0) == (dy > 0):
                c["concordant"] += 1
            else:
                c["discordant"] += 1
    return c


def tau_b(c: Counter) -> float | None:
    """(C - D) / sqrt((n0 - n1)(n0 - n2)): n1 and n2 are the pairs tied in x and
    in y (counting pairs tied in both). None if either side is all ties."""
    untied_x = c["concordant"] + c["discordant"] + c["tied_y"]
    untied_y = c["concordant"] + c["discordant"] + c["tied_x"]
    if not untied_x or not untied_y:
        return None
    return (c["concordant"] - c["discordant"]) / math.sqrt(untied_x * untied_y)


def _summary(out: Path) -> Path:
    # A sweep's work directory keeps it in oracle/; the committed results don't.
    path = out / "oracle" / "summary.csv"
    return path if path.exists() else out / "summary.csv"


def models_in(out: Path) -> list:
    with (out / "predictions.csv").open() as f:
        return sorted({r["model"] for r in csv.DictReader(f) if r["model"]})


def loop_taus(out: Path, model: str, timings: Path | None = None) -> list:
    """One row per loop with both predictions and timings at two or more U.
    The timings are read from <timings>/<bench> if given, else from out."""
    kernel = json.loads((out / "config.json").read_text())["bench"]["name"]
    measured: dict = {}
    with _summary(advisor.paired(out, timings)).open() as f:
        for r in csv.DictReader(f):
            if r["loop"] and r.get("median_s"):
                measured[(int(r["loop"]), int(r["U"]))] = float(r["median_s"])
    cands, _, partial, _ = advisor.scored_rows(out, model)
    rows = []
    for loop in sorted(cands.keys() - partial):
        key = advisor.cost_key(cands[loop])
        pts = sorted((int(r["U"]), float(r[key]), measured[(loop, int(r["U"]))])
                     for r in cands[loop] if (loop, int(r["U"])) in measured)
        if len(pts) < 2:
            continue
        _, pred, meas = zip(*pts)
        c = pair_counts(pred, meas)
        t = tau_b(c)
        # decide()'s choice at lambda=0: within TIE of the best, the smallest U.
        cutoff = min(pred) * (1 + advisor.TIE)
        rows.append({"kernel": kernel, "loop": loop, "model": model, "n": len(pts),
                     "tau_b": "" if t is None else f"{t:.4f}",
                     "concordant": c["concordant"], "discordant": c["discordant"],
                     "tied_pred": c["tied_x"] + c["tied_xy"],
                     "tied_meas": c["tied_y"] + c["tied_xy"],
                     "pred_best_U": min(u for u, cost, _ in pts if cost <= cutoff),
                     "meas_best_U": min(pts, key=lambda p: (p[2], p[0]))[0],
                     "counts": c})
    return rows


def pooled(rows: list) -> float | None:
    return tau_b(sum((r["counts"] for r in rows), Counter()))


def report(outs: list, models: list | None, csv_path: Path | None,
           timings: Path | None = None) -> list:
    rows = []
    for out in outs:
        for model in models or models_in(out):
            rows.extend(loop_taus(out, model, timings))
    if csv_path:
        with csv_path.open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=FIELDS, extrasaction="ignore")
            w.writeheader()
            w.writerows(rows)

    print(f"{'kernel':>16} {'loop':>4} {'model':>8} {'n':>2} {'tau_b':>7} {'C':>3} {'D':>3} "
          f"{'tied pred':>9} {'tied meas':>9} {'U* pred':>7} {'U* meas':>7}")
    for r in rows:
        print(f"{r['kernel']:>16} {r['loop']:>4} {r['model']:>8} {r['n']:>2} "
              f"{r['tau_b'] or '-':>7} {r['concordant']:>3} {r['discordant']:>3} "
              f"{r['tied_pred']:>9} {r['tied_meas']:>9} {r['pred_best_U']:>7} {r['meas_best_U']:>7}")
    for model in sorted({r["model"] for r in rows}):
        mine = [r for r in rows if r["model"] == model]
        taus = [float(r["tau_b"]) for r in mine if r["tau_b"]]
        p = pooled(mine)
        print(f"{model}: {len(mine)} loops, {len(mine) - len(taus)} with tau undefined; "
              + (f"mean tau_b {sum(taus) / len(taus):.3f}, " if taus else "")
              + ("pooled tau_b " + ("-" if p is None else f"{p:.3f}"))
              + f"; best U agrees on {sum(r['pred_best_U'] == r['meas_best_U'] for r in mine)}")
    return rows
