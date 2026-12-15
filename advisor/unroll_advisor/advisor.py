"""sweep -> decide -> build.

sweep   Compile one variant per unroll factor U, with every tagged loop's main
        instance set to U (the models are block-local, so a loop's body does
        not depend on the other loops' factors), plus the untouched -O3
        variant. Epilogues and remainders keep -O3's choices. Extract the body
        of every instance of every loop and score it with each model; with a
        constant trip count, also combine the instances, weighted by the
        iterations each one runs. Output: <out>/predictions.csv.
decide  U* = argmin_U  cycles per source iteration + lambda * bytes(main body),
        per loop and model, using the combined cost when there is one, over
        the factors whose main body the model scored or left out of range.
        Output: <out>/decisions-<model>[-l<lambda>].txt.
build   Compile with a decisions file (or none, for the driver's own -O3).
"""

from __future__ import annotations

import csv
import json
import sys
import time
from collections import defaultdict
from pathlib import Path

from . import pipeline
from .asmblocks import encode, find_loop_body, inst_encodings, is_evex, is_jump, parse_asm
from .models import OUT_OF_RANGE, ModelUnavailable
from .pipeline import Config
from .toolchain import Toolchain

FIELDS = ["loop", "variant", "U", "role", "applied_U", "model", "cycles_per_iter",
          "cycles_per_orig_iter", "weighted_cycles_per_orig_iter", "coverage",
          "pre_step", "elements", "iterations", "insts", "bytes", "blocks", "bhive_insts",
          "bhive_bytes", "evex", "instance",
          "vectorized", "loc_ok", "names_ok", "status"]

# decide: scores within this fraction of the best count as ties.
TIE = 0.0025

# Order in which a loop's instances run through its iterations.
PART_ORDER = {"main": 0, "vector-epilogue": 1, "scalar-remainder": 2}


def choose_instance(instances: list) -> dict:
    """The instance that stands for the loop, among its main instances (inlined
    copies): the one with vector ops and the most IR."""
    return max(instances, key=lambda i: (i["vector_ops"], i["ir_insts"], -i["instance"]))


def loop_parts(instances: list) -> list:
    """The chosen main instance, then the epilogues and remainders in its
    function, fully unrolled ones included; [] if no main instance survives."""
    live = [i for i in instances if not i["fully_unrolled"]]
    mains = [i for i in live if i["role"] == "main"]
    if not mains:
        return []
    main = choose_instance(mains)
    return [main] + [i for i in instances if i["role"] in PART_ORDER and i["role"] != "main"
                     and i["function"] == main["function"]]


def split_trip(parts: list) -> bool:
    """Give each part the source iterations it runs (`elements`) and its own
    trip count (`iterations`): the main body takes whole multiples of its
    pre-unroll step, then the vector epilogue, and the last part the rest.
    Needs a constant trip count and a source step of 1, so that every step
    counts source iterations."""
    main = parts[0]
    if not main["trip"] or main["orig_step"] != 1 or not all(p["pre_step"] for p in parts):
        return False
    left = main["trip"]
    ordered = sorted(parts, key=lambda p: PART_ORDER[p["role"]])
    for k, p in enumerate(ordered):
        take = left if k == len(ordered) - 1 else left // p["pre_step"] * p["pre_step"]
        p["elements"] = take
        p["iterations"] = take / (p["pre_step"] * (p.get("factor") or 1))
        left -= take
    return True


def applied_factor(u: int, inst: dict) -> int | None:
    """The factor this instance was unrolled by: its induction step after
    unrolling over its step before, as the retag pass measured it."""
    if inst["factor"]:
        return inst["factor"]
    if u == 0 or inst["role"] != "main":
        return None  # -O3's own choice, unmeasured
    if u == 1:
        return 1
    # The unroller replaces llvm.loop.unroll.count with .disable when it acts.
    return u if inst["unroll_count_left"] is None and inst["unroll_disabled"] else 1


def sweep(tc: Toolchain, cfg: Config, out: Path, models: list) -> Path:
    for m in models:
        try:
            m.check()
        except ModelUnavailable as e:
            sys.exit(f"model '{m.name}' unavailable: {e}")
    out.mkdir(parents=True, exist_ok=True)
    cfg.save(out)
    pre, tagged, loops_json = out / "pre.bc", out / "tagged.bc", out / "loops.json"
    pipeline.frontend(tc, cfg.bench, pre)
    pipeline.tag(tc, pre, tagged, loops_json)
    passes = pipeline.advised_pipeline(tc, tagged, cfg.bench)
    loops = json.loads(loops_json.read_text())
    print(f"{cfg.bench.name}: {len(loops)} innermost loops tagged", file=sys.stderr)

    # A found body's row holds the index of its (asm, encoding) in `bodies`
    # until every variant is built; then each model scores all bodies at once.
    rows, bodies, timings = [], [], []
    for variant, u in [("O3", 0)] + [(f"U{u}", u) for u in cfg.factors]:
        vdir = out / variant
        (vdir / "blocks").mkdir(parents=True, exist_ok=True)
        bc, asm, report = vdir / "variant.bc", vdir / "variant.s", vdir / "report.json"
        opt_s = pipeline.optimize(tc, passes, tagged, bc, all_u=u, report=report,
                                  remarks=vdir / "remarks.yaml")
        llc_s = pipeline.codegen(tc, bc, asm)
        timings.append({"variant": variant, "opt_s": f"{opt_s:.3f}", "llc_s": f"{llc_s:.3f}"})

        instances = defaultdict(list)
        for inst in json.loads(report.read_text()):
            instances[inst["id"]].append(inst)
        blocks = parse_asm(asm.read_text())
        for loop in loops:
            base = {"loop": loop["id"], "variant": variant, "U": u}
            parts = loop_parts(instances[loop["id"]])
            if not parts:
                rows.append({**base, "role": "main", "status": "absent"})  # fully unrolled or deleted
                continue
            split_trip(parts)
            for inst in parts:
                row = {**base, "role": inst["role"], "instance": inst["instance"],
                       "pre_step": inst["pre_step"], "elements": inst.get("elements"),
                       "iterations": _fmt(inst.get("iterations"))}
                if inst["fully_unrolled"]:
                    rows.append({**row, "status": "fully-unrolled"})
                    continue
                row.update(vectorized=inst["vectorized"], applied_U=applied_factor(u, inst))
                body = find_loop_body(blocks, loop["id"], inst["instance"])
                if body is None or not body.insts:
                    rows.append({**row, "status": "not-in-asm"})
                    continue
                name = f"L{loop['id']}" + ("" if inst is parts[0] else f"-{inst['role']}")
                (vdir / "blocks" / f"{name}.s").write_text(body.text)
                enc = encode(tc, body.text, vdir)
                # The body as BHive would measure it: jumps stripped.
                straight = [e for i, e in inst_encodings(tc, body.text) if not is_jump(i)]
                loc = loop["loc"]
                row.update(insts=len(body.insts), bytes=len(enc), blocks=len(body.blocks),
                           bhive_insts=len(straight), bhive_bytes=sum(map(len, straight)),
                           evex=sum(map(is_evex, straight)),
                           names_ok=body.names_ok,
                           loc_ok=body.loc_ok(loc["file"], loc["line"]) if loc else None)
                rows.append({**row, "body": len(bodies)})
                bodies.append((body.text, enc))

    scores, model_timings = {}, []
    for m in models:
        t0 = time.perf_counter()
        scores[m.name] = m.predict_all(bodies)
        model_timings.append({"model": m.name, "bodies": len(bodies),
                              "seconds": f"{time.perf_counter() - t0:.3f}"})
    rows = [scored for row in rows for scored in _score(row, models, scores)]
    _combine_parts(rows)
    _write_csv(out / "predictions.csv", FIELDS, rows)
    _write_csv(out / "timings.csv", ["variant", "opt_s", "llc_s"], timings)
    # Ithemal models share a cache, so a later one only pays for new bodies.
    _write_csv(out / "model_timings.csv", ["model", "bodies", "seconds"], model_timings)
    return out / "predictions.csv"


def _score(row: dict, models: list, scores: dict) -> list:
    """One row per model for a found body; other rows pass through."""
    if "body" not in row:
        return [row]
    i, rows = row.pop("body"), []
    for m in models:
        cyc = scores[m.name][i]
        if cyc is None:  # outside the model's coverage, e.g. EVEX for Ithemal
            rows.append({**row, "model": m.name, "status": "unscored"})
            continue
        if cyc is OUT_OF_RANGE:  # scorable, but outside what the model is meant for
            rows.append({**row, "model": m.name, "status": "out-of-range"})
            continue
        # Per source iteration: a trip covers pre_step x applied_U of them
        # (pre_step is VF x IC for a vector body). Without a pre_step, per
        # pre-unroll iteration as before.
        per_trip = (row["applied_U"] or 0) * (row["pre_step"] or 1)
        per_orig = cyc / per_trip if per_trip else None
        rows.append({**row, "model": m.name, "cycles_per_iter": f"{cyc:.3f}",
                     "cycles_per_orig_iter": _fmt(per_orig), "status": "ok"})
    return rows


def _combine_parts(rows: list) -> None:
    """On each main row: the cost of all of the loop's parts per source
    iteration, sum(cycles x iterations) / sum(elements) over the parts that
    are still loops, and the share of the trip count those parts cover. Fully
    unrolled parts run once and are not steady-state loops, so they are left
    out (the coverage says how much). Blank unless every surviving part was
    scored and the trip count was split."""
    by_variant = defaultdict(list)
    for r in rows:
        by_variant[r["loop"], r["variant"]].append(r)
    for vrows in by_variant.values():
        # Rows without a model (fully unrolled, not in the asm) belong to every model.
        shared = [r for r in vrows if "model" not in r]
        for model in {r["model"] for r in vrows if "model" in r}:
            group = shared + [r for r in vrows if r.get("model") == model]
            main = next((r for r in group if r["role"] == "main" and r["status"] == "ok"), None)
            live = [r for r in group if r["status"] != "fully-unrolled"]
            if (main is None or main["elements"] is None
                    or any(r["status"] != "ok" for r in live)):
                continue
            cycles = sum(float(r["cycles_per_iter"]) * float(r["iterations"]) for r in live)
            elements = sum(r["elements"] for r in live)
            if elements:
                main["weighted_cycles_per_orig_iter"] = f"{cycles / elements:.4f}"
                main["coverage"] = f"{elements / main_trip(group):.4f}"


def main_trip(group: list) -> int:
    return sum(r["elements"] for r in group if r["elements"] is not None)


def _fmt(x: float | None) -> str:
    return "" if x is None else f"{x:.4f}"


def _write_csv(path: Path, fields: list, rows: list) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)


def decisions_name(model: str, lam: float) -> str:
    return f"decisions-{model}" + (f"-l{lam:g}" if lam else "") + ".txt"


def _loop_keys(out: Path) -> list:
    # Source paths differ between hosts, so compare the basename only.
    return [(l["id"], l["function"], Path(l["loc"]["file"]).name, l["loc"]["line"], l["blocks"])
            for l in json.loads((out / "loops.json").read_text())]


def paired(out: Path, root: Path | None) -> Path:
    """<root>/<bench of out>, the same benchmark swept elsewhere (another host's
    sweep, or its oracle timings), or out itself if root is None. Exits unless
    both loops.json name the same loops, so loop IDs mean the same in both."""
    if root is None:
        return out
    bench = json.loads((out / "config.json").read_text())["bench"]["name"]
    other = root / bench
    if not (other / "loops.json").exists():
        sys.exit(f"{other}/loops.json not found")
    if _loop_keys(out) != _loop_keys(other):
        sys.exit(f"{out} and {other} have different loops.json")
    return other


def scored_rows(out: Path, model: str) -> tuple:
    """The model's main-body rows per loop, one per candidate U; -O3's applied
    factor per loop; the loops the model could not score at some U; and, per
    loop, the U left out as out of the model's range."""
    cands: dict = defaultdict(list)
    o3: dict = {}
    partial: set = set()  # loops the model could not score at some U
    out_of_range: dict = defaultdict(set)  # loop -> U left out by design
    with (out / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if r["model"] == model and r["status"] == "unscored" and r["variant"] != "O3":
                partial.add(int(r["loop"]))
            if (r["model"] == model and r["status"] == "out-of-range" and r["variant"] != "O3"
                    and (r.get("role") or "main") == "main" and r["applied_U"] == r["U"]):
                out_of_range[int(r["loop"])].add(int(r["U"]))
            if r["model"] != model or r["status"] != "ok" or (r.get("role") or "main") != "main":
                continue
            loop = int(r["loop"])
            if r["variant"] == "O3":
                o3[loop] = r["applied_U"] or "?"
                continue
            # A variant whose U was rejected duplicates U=1; skip it.
            if r["applied_U"] != r["U"]:
                continue
            cands[loop].append(r)
    return cands, o3, partial, out_of_range


def cost_key(rs: list) -> str:
    """The cost over all of the loop's parts if every U has one, else the main
    body's alone: never a mix of the two."""
    return ("weighted_cycles_per_orig_iter"
            if all(r.get("weighted_cycles_per_orig_iter") for r in rs) else "cycles_per_orig_iter")


def decide(out: Path, model: str, lam: float) -> Path:
    best: dict = {}
    cands, o3, partial, out_of_range = scored_rows(out, model)
    for loop, rs in cands.items():
        key = cost_key(rs)
        scored = sorted((float(r[key]) + lam * int(r["bytes"]), int(r["U"]), float(r[key]))
                        for r in rs)
        # Ties (e.g. a latency-bound loop at every U) go to the smallest U
        # within TIE of the best, not to noise in the last digits.
        cutoff = scored[0][0] * (1 + TIE)
        best[loop] = min((x for x in scored if x[0] <= cutoff), key=lambda x: x[1])
    # Choosing among only the scored U would bias U*; a missing line in the
    # decisions file keeps -O3's choice.
    for loop in sorted(partial & best.keys()):
        print(f"loop {loop}: '{model}' could not score every U; left at -O3's choice",
              file=sys.stderr)
        del best[loop]
    # Unlike unscored bodies, out-of-range ones are left out on purpose: U* is
    # chosen among the factors the model is meant for.
    for loop in sorted(out_of_range.keys() - partial):
        us = ",".join(map(str, sorted(out_of_range[loop])))
        what = "chose among the rest" if loop in best else "left at -O3's choice"
        print(f"loop {loop}: U={us} out of '{model}' range; {what}", file=sys.stderr)
    if not best:
        sys.exit(f"no usable '{model}' predictions in {out / 'predictions.csv'}")

    path = out / decisions_name(model, lam)
    lines = [f"# model={model} lambda={lam:g}; '<loop id> <U>', read by unroll-advisor-apply"]
    print(f"{'loop':>4} {'O3 U':>5} {'U*':>4} {'pred cyc/orig iter':>19}", file=sys.stderr)
    for loop in sorted(best):
        _, u, cyc = best[loop]
        lines.append(f"{loop} {u}")
        print(f"{loop:>4} {o3.get(loop, '-'):>5} {u:>4} {cyc:>19.3f}", file=sys.stderr)
    path.write_text("\n".join(lines) + "\n")
    return path


def build(tc: Toolchain, cfg: Config, out: Path, decisions: Path | None, exe: Path,
          bdir: Path | None = None) -> dict:
    """Compile <out>/tagged.bc with a decisions file into exe; returns its assembly
    path, .text size and compile times."""
    bdir = bdir or out / f"build-{decisions.stem if decisions else 'O3'}"
    bdir.mkdir(parents=True, exist_ok=True)
    bc, asm, report = bdir / "final.bc", bdir / "final.s", bdir / "report.json"
    tagged = out / "tagged.bc"
    opt_s = pipeline.optimize(tc, pipeline.advised_pipeline(tc, tagged, cfg.bench), tagged, bc,
                              decisions=decisions, report=report, remarks=bdir / "remarks.yaml")
    llc_s = pipeline.codegen(tc, bc, asm)
    objs = pipeline.compile_extra(tc, cfg.bench, bdir)
    link_s = pipeline.link(tc, asm, objs, cfg.bench, exe)
    for inst in json.loads(report.read_text()):
        if inst.get("unroll_count_left") not in (None, 1):  # fully unrolled: no field
            print(f"warning: loop {inst['id']} instance {inst['instance']} kept "
                  f"unroll.count={inst['unroll_count_left']} (not applied)", file=sys.stderr)
    text = pipeline.text_size(tc, exe)
    print(f"{exe}: .text={text} B  opt={opt_s:.2f}s llc={llc_s:.2f}s "
          f"link={link_s:.2f}s", file=sys.stderr)
    return {"asm": asm, "text_bytes": text, "opt_s": opt_s, "llc_s": llc_s, "link_s": link_s}


def make_models(tc: Toolchain, names: list) -> list:
    from .models import MODELS
    unknown = [n for n in names if n not in MODELS]
    if unknown:
        sys.exit(f"unknown model(s) {unknown}; choose from {sorted(MODELS)}")
    return [MODELS[n](tc) for n in names]
