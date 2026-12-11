"""Loop coverage, decisions and timing over a TSVC suite sweep.

usage: python3 tsvc_summary.py <suite dir> <tsc.inc> <run.log> <out dir>

<suite dir> holds one sweep per TSVC program (run.sh's out/tsvc). Writes to
<out dir>:

  loop_coverage.csv  per program and scope (kernel, harness, all): how far each
                     tagged loop gets through the driver, and how many loops
                     each model decides
  decisions.csv      per model and scope: U* histogram and agreement with
                     -O3's own factor, over the loops the model decides
  timing.csv         per program: sweep wall time, opt and llc seconds summed
                     over the variants, and each model's scoring seconds

Kernel loops are those in TSVC's test functions (s000, vpv, ...): the
functions that call init("<name>"). The rest (set1d, check, sum1d, main, ...)
is harness code that sets up and checksums the arrays.

Loop stages, each a subset of the one before:
  tagged      innermost loops the plugin tagged
  main_body   a main instance survives in every U variant (not deleted or
              fully unrolled by -O3) and its body is found in the assembly
  ok_checks   ... and names_ok and loc_ok hold in every U variant
  single_blk  ... and the main body is one machine block in every U variant
  const_trip  ... main_body loops whose trip split gives a weighted cost
  some_U      not main_body, but a main body is found at some U (`decide`
              still uses those factors); lost_<status> counts the rest by the
              first failing U's status
Then per model, `<model>`: loops in that model's decisions file.
"""

import csv
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

MODELS = ["mca", "ithemal", "ithemal-147", "uica", "uica-skl"]
FACTORS = ["1", "2", "4", "8", "16"]
SCOPES = ["kernel", "harness", "all"]


def kernel_functions(tsc_inc: Path) -> set:
    """Functions whose body calls init("..."): TSVC's tests."""
    current, names = None, set()
    for line in tsc_inc.read_text().splitlines():
        m = re.match(r"^\w[\w\s\*]*?\b(\w+)\s*\([^;]*$", line)
        if m and not line.startswith(("#", " ", "\t")):
            current = m.group(1)
        if re.search(r'\binit\(\s*"', line) and current:
            names.add(current)
    return names


def read_decisions(path: Path) -> dict:
    if not path.exists():
        return {}
    out = {}
    for line in path.read_text().splitlines():
        if line and not line.startswith("#"):
            loop, u = line.split()
            out[int(loop)] = u
    return out


def sweep_seconds(log: Path) -> dict:
    """Program -> wall seconds of its last (successful) sweep, from `time -p`."""
    secs, prog = {}, None
    for line in log.read_text().splitlines():
        m = re.search(r"--name (\S+)", line)
        if m:
            prog = m.group(1)
        m = re.match(r"real (\S+)", line)
        if m and prog:
            secs[prog] = float(m.group(1))
    return secs


def program(d: Path, kernels: set) -> tuple:
    loops = json.loads((d / "loops.json").read_text())
    scope = {l["id"]: "kernel" if l["function"] in kernels else "harness" for l in loops}
    mains = defaultdict(dict)  # loop -> U -> mca main row
    o3_u = {}
    with (d / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if r["role"] != "main" or r["model"] not in ("", "mca"):
                continue
            loop = int(r["loop"])
            if r["variant"] == "O3":
                o3_u[loop] = r["applied_U"] if r["status"] == "ok" else r["status"]
            else:
                mains[loop][r["U"]] = r
    decisions = {m: read_decisions(d / f"decisions-{m}.txt") for m in MODELS}

    stage = defaultdict(Counter)
    for l in loops:
        i = l["id"]
        rs = [mains[i].get(u) for u in FACTORS]
        st = Counter(tagged=1)
        if all(r and r["status"] == "ok" for r in rs):
            st["main_body"] = 1
            if all(r["names_ok"] == "True" and r["loc_ok"] == "True" for r in rs):
                st["ok_checks"] = 1
                if all(r["blocks"] == "1" for r in rs):
                    st["single_blk"] = 1
            if all(r["weighted_cycles_per_orig_iter"] for r in rs):
                st["const_trip"] = 1
        elif any(r and r["status"] == "ok" for r in rs):
            st["some_U"] = 1
        else:
            why = next((r["status"] if r else "missing") for r in rs
                       if not (r and r["status"] == "ok"))
            st[f"lost_{why}"] = 1
        for m in MODELS:
            st[m] = int(i in decisions[m])
        for s in (scope[i], "all"):
            stage[s].update(st)

    dec = defaultdict(Counter)
    for m in MODELS:
        for loop, u in decisions[m].items():
            for s in (scope[loop], "all"):
                dec[m, s][f"U{u}"] += 1
                dec[m, s]["decided"] += 1
                dec[m, s]["same_as_O3"] += int(o3_u.get(loop) == u)

    timing = {"opt_s": 0.0, "llc_s": 0.0}
    with (d / "timings.csv").open() as f:
        for r in csv.DictReader(f):
            timing["opt_s"] += float(r["opt_s"])
            timing["llc_s"] += float(r["llc_s"])
    with (d / "model_timings.csv").open() as f:
        for r in csv.DictReader(f):
            timing[f"{r['model']}_s"] = float(r["seconds"])
            timing["bodies"] = int(r["bodies"])
    return stage, dec, timing


def write(path: Path, fields: list, rows: list) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)


def main() -> None:
    suite, tsc_inc, log, out = map(Path, sys.argv[1:5])
    kernels = kernel_functions(tsc_inc)
    secs = sweep_seconds(log)
    progs = sorted(p.parent for p in suite.glob("*/predictions.csv"))
    stage_cols = ["tagged", "main_body", "ok_checks", "single_blk", "const_trip", "some_U"]
    cov_rows, dec_total, time_rows = [], defaultdict(Counter), []
    stage_total, lost = defaultdict(Counter), set()
    for d in progs:
        stage, dec, timing = program(d, kernels)
        for s in SCOPES:
            cov_rows.append({"program": d.name, "scope": s, **stage[s]})
            stage_total[s].update(stage[s])
            lost |= {k for k in stage[s] if k.startswith("lost_")}
        for k, c in dec.items():
            dec_total[k].update(c)
        time_rows.append({"program": d.name, "sweep_s": secs.get(d.name), **timing})
    lost = sorted(lost)
    cov_rows += [{"program": "total", "scope": s, **stage_total[s]} for s in SCOPES]
    out.mkdir(parents=True, exist_ok=True)
    cov_fields = ["program", "scope"] + stage_cols + lost + MODELS
    write(out / "loop_coverage.csv", cov_fields,
          [{k: r.get(k, 0) for k in cov_fields} for r in cov_rows])
    dec_fields = ["model", "scope", "decided", "same_as_O3"] + [f"U{u}" for u in FACTORS]
    write(out / "decisions.csv", dec_fields,
          [{"model": m, "scope": s, **{k: dec_total[m, s].get(k, 0) for k in dec_fields[2:]}}
           for m in MODELS for s in SCOPES])
    time_fields = ["program", "sweep_s", "bodies", "opt_s", "llc_s"] + [f"{m}_s" for m in MODELS]
    total = {"program": "total"}
    for k in time_fields[1:]:
        total[k] = sum(r.get(k) or 0 for r in time_rows)
    for r in time_rows + [total]:
        for k in time_fields[1:]:
            if isinstance(r.get(k), float):
                r[k] = f"{r[k]:.2f}"
    write(out / "timing.csv", time_fields, time_rows + [total])
    print(f"{len(progs)} programs, {len(kernels)} kernel functions in {tsc_inc.name}")


if __name__ == "__main__":
    main()
