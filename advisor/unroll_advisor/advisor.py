"""sweep -> decide -> build.

sweep   Compile one variant per unroll factor U, with every tagged loop set to
        U (the models are block-local, so a loop's body does not depend on the
        other loops' factors), plus the untouched -O3 variant. Extract each
        loop's body from every variant and score it with each model.
        Output: <out>/predictions.csv.
decide  U* = argmin_U  T(B_U) / U + lambda * bytes(B_U)   per loop and model.
        Output: <out>/decisions-<model>[-l<lambda>].txt.
build   Compile with a decisions file (or none, for the driver's own -O3).
"""

from __future__ import annotations

import csv
import json
import sys
from collections import defaultdict
from pathlib import Path

from . import pipeline
from .asmblocks import encode, find_loop_body, parse_asm
from .models import ModelUnavailable
from .pipeline import Config
from .toolchain import Toolchain

FIELDS = ["loop", "variant", "U", "applied_U", "model", "cycles_per_iter",
          "cycles_per_orig_iter", "insts", "bytes", "blocks", "instance",
          "vectorized", "loc_ok", "names_ok", "status"]


def choose_instance(instances: list) -> dict:
    """The instance that stands for the loop: the main vector body if there is
    one. It is the largest vector instance, since it covers VF x IC elements
    per iteration; static block frequency ranks the vector epilogue above it."""
    return max(instances, key=lambda i: (i["vector_ops"], i["ir_insts"], -i["instance"]))


def applied_factor(u: int, inst: dict) -> int | None:
    if u == 0:
        return None  # -O3's own choice; inferred later by matching bodies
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
    passes = pipeline.advised_pipeline(tc, tagged)
    loops = json.loads(loops_json.read_text())
    print(f"{cfg.bench.name}: {len(loops)} innermost loops tagged", file=sys.stderr)

    # A found body's row holds the index of its (asm, encoding) in `bodies`
    # until every variant is built; then each model scores all bodies at once.
    rows, bodies, opcodes, timings = [], [], {}, []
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
            row = {"loop": loop["id"], "variant": variant, "U": u}
            if not instances[loop["id"]]:
                rows.append({**row, "status": "absent"})  # fully unrolled or deleted
                continue
            inst = choose_instance(instances[loop["id"]])
            body = find_loop_body(blocks, loop["id"], inst["instance"])
            row.update(instance=inst["instance"], vectorized=inst["vectorized"],
                       applied_U=applied_factor(u, inst))
            if body is None or not body.insts:
                rows.append({**row, "status": "not-in-asm"})
                continue
            (vdir / "blocks" / f"L{loop['id']}.s").write_text(body.text)
            opcodes[loop["id"], variant] = body.opcodes()
            enc = encode(tc, body.text, vdir)
            loc = loop["loc"]
            row.update(insts=len(body.insts), bytes=len(enc), blocks=len(body.blocks),
                       names_ok=body.names_ok,
                       loc_ok=body.loc_ok(loc["file"], loc["line"]) if loc else None)
            rows.append({**row, "body": len(bodies)})
            bodies.append((body.text, enc))

    scores = {m.name: m.predict_all(bodies) for m in models}
    rows = [scored for row in rows for scored in _score(row, models, scores)]
    _infer_o3_factor(rows, opcodes, cfg.factors)
    _write_csv(out / "predictions.csv", FIELDS, rows)
    _write_csv(out / "timings.csv", ["variant", "opt_s", "llc_s"], timings)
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
        per_orig = cyc / row["applied_U"] if row["applied_U"] else None
        rows.append({**row, "model": m.name, "cycles_per_iter": f"{cyc:.3f}",
                     "cycles_per_orig_iter": "" if per_orig is None else f"{per_orig:.3f}",
                     "status": "ok"})
    return rows


def _infer_o3_factor(rows: list, opcodes: dict, factors: list) -> None:
    """-O3 chose U if its body has the same opcode sequence as variant U's."""
    for row in rows:
        if row["variant"] != "O3" or row.get("status") != "ok":
            continue
        ops = opcodes[row["loop"], "O3"]
        match = [u for u in factors if opcodes.get((row["loop"], f"U{u}")) == ops]
        if match:
            row["applied_U"] = match[0]
            row["cycles_per_orig_iter"] = f"{float(row['cycles_per_iter']) / match[0]:.3f}"


def _write_csv(path: Path, fields: list, rows: list) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)


def decide(out: Path, model: str, lam: float) -> Path:
    best: dict = {}
    o3: dict = {}
    partial: set = set()  # loops the model could not score at some U
    with (out / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if r["model"] == model and r["status"] == "unscored" and r["variant"] != "O3":
                partial.add(int(r["loop"]))
            if r["model"] != model or r["status"] != "ok":
                continue
            loop = int(r["loop"])
            if r["variant"] == "O3":
                o3[loop] = r["applied_U"] or "?"
                continue
            # A variant whose U was rejected duplicates U=1; skip it.
            if r["applied_U"] != r["U"]:
                continue
            u = int(r["U"])
            # Round so that ties (e.g. a latency-bound loop at every U) go to
            # the smaller U instead of to noise in the third decimal.
            score = round(float(r["cycles_per_orig_iter"]) + lam * int(r["bytes"]), 2)
            if loop not in best or (score, u) < best[loop][:2]:
                best[loop] = (score, u, float(r["cycles_per_orig_iter"]))
    # Choosing among only the scored U would bias U*; a missing line in the
    # decisions file keeps -O3's choice.
    for loop in sorted(partial & best.keys()):
        print(f"loop {loop}: '{model}' could not score every U; left at -O3's choice",
              file=sys.stderr)
        del best[loop]
    if not best:
        sys.exit(f"no usable '{model}' predictions in {out / 'predictions.csv'}")

    suffix = f"-l{lam:g}" if lam else ""
    path = out / f"decisions-{model}{suffix}.txt"
    lines = [f"# model={model} lambda={lam:g}; '<loop id> <U>', read by unroll-advisor-apply"]
    print(f"{'loop':>4} {'O3 U':>5} {'U*':>4} {'pred cyc/orig iter':>19}", file=sys.stderr)
    for loop in sorted(best):
        score, u, cyc = best[loop]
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
    opt_s = pipeline.optimize(tc, pipeline.advised_pipeline(tc, tagged), tagged, bc,
                              decisions=decisions, report=report, remarks=bdir / "remarks.yaml")
    llc_s = pipeline.codegen(tc, bc, asm)
    objs = pipeline.compile_extra(tc, cfg.bench, bdir)
    link_s = pipeline.link(tc, asm, objs, cfg.bench, exe)
    for inst in json.loads(report.read_text()):
        if inst["unroll_count_left"] not in (None, 1):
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
