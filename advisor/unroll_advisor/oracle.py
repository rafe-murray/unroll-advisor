"""The measured oracle: the best U for each loop, by timing.

build   After a sweep, compile one executable per (loop, U) that changes only
        that loop's factor, leaving every other loop at -O3's own choice, plus
        O3 (no decisions) and nounroll (every tagged loop at U=1). For each
        function whose loops' U choices multiply out to at most --max-combos
        (5 x 5 = 25 for gemm's two kernel loops), also one executable per
        combination of U across those loops, so interactions are measured.
        Configs whose assembly is identical share one executable and are timed
        once. --no-sweep builds only O3, nounroll and the --decisions files.
        Output: <out>/oracle/configs.csv, bin/, build/.
check   Rebuild every distinct config at the MEDIUM dataset with
        POLYBENCH_DUMP_ARRAYS and compare the dump with an -O0 reference.
        Output: <out>/oracle/check.csv.
time    Run the configs for R rounds, interleaved in a fresh random order each
        round so load drift on the shared server hits every config alike, each
        run pinned with taskset and logged with the load average. Appends to
        <out>/oracle/runs.csv as it goes and skips (round, config) pairs already
        there, so an interrupted session resumes.
report  Median time per config, ratio to O3 with a bootstrap 95% CI, and the
        best U per loop. For a function with combinations, the oracle is its
        fastest config among O3, its per-loop configs and its combinations,
        taken if the whole CI is below 1. Any other function falls back to the
        per-loop oracle: each loop whose best config beats O3 with the whole CI
        below 1. The picks go into <out>/decisions-oracle.txt; every other
        loop keeps -O3's choice.
        Output: <out>/oracle/summary[-<session>].csv for runs[-<session>].csv;
        only the main session (runs.csv) gets the per-loop table and decisions.

The oracle's decisions (and any advisor's) are built with
`build --decisions ...` and timed against O3 in its own session:
`time --only '^(O3|nounroll|decisions-.*)$' --runs runs-final.csv`. Its report
gives each advisor's headroom captured, (1 - ratio) / (1 - oracle's ratio).
"""

from __future__ import annotations

import csv
import hashlib
import itertools
import json
import math
import os
import random
import re
import shutil
import socket
import statistics
import subprocess
import sys
import time
from collections import defaultdict
from pathlib import Path

from . import advisor, pipeline
from .pipeline import Config
from .toolchain import Toolchain

CONFIG_FIELDS = ["config", "loop", "U", "combo", "decisions", "exe", "text_bytes", "asm_sha256", "same_as"]
RUN_FIELDS = ["round", "config", "seconds", "wall_s", "load1", "host", "unix_time"]
SUMMARY_FIELDS = ["config", "loop", "U", "combo", "same_as", "n", "median_s", "ratio_to_O3",
                  "ci_lo", "ci_hi", "text_bytes"]


def _read_csv(path: Path) -> list:
    if not path.exists():
        return []
    with path.open() as f:
        return list(csv.DictReader(f))


def _write_csv(path: Path, fields: list, rows: list) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        w.writerows(rows)


def candidates(out: Path, functions: str | None) -> list:
    """(loop, U) pairs to time: U was applied to the loop in the sweep, and the
    loop is in a matching function. By default, a PolyBench run keeps only the
    timed kernel_* functions, so init_array and print_array are not swept."""
    loops = json.loads((out / "loops.json").read_text())
    if functions is None:
        functions = r"^kernel_" if any(l["function"].startswith("kernel_") for l in loops) else ""
    wanted = {l["id"] for l in loops if re.search(functions, l["function"])}
    pairs = set()
    for r in _read_csv(out / "predictions.csv"):
        if (r["variant"] != "O3" and r["status"] == "ok" and (r.get("role") or "main") == "main"
                and r["applied_U"] == r["U"] and int(r["loop"]) in wanted):
            pairs.add((int(r["loop"]), int(r["U"])))
    return sorted(pairs)


def combinations(out: Path, pairs: list, max_combos: int) -> tuple:
    """Every assignment of U across a function's candidate loops, for each
    function with at least two of them and at most max_combos assignments.
    Returns (combos, fallback): combos is a list of [(loop, U), ...] sorted by
    loop; fallback lists (function, number of assignments) for the functions
    left to the per-loop oracle."""
    func = {l["id"]: l["function"] for l in json.loads((out / "loops.json").read_text())}
    us = defaultdict(lambda: defaultdict(list))
    for l, u in pairs:
        us[func[l]][l].append(u)
    combos, fallback = [], []
    for f, per_loop in sorted(us.items()):
        if len(per_loop) < 2:
            continue
        n = math.prod(len(v) for v in per_loop.values())
        if n > max_combos:
            fallback.append((f, n))
            continue
        loops = sorted(per_loop)
        combos += [list(zip(loops, c)) for c in itertools.product(*(per_loop[l] for l in loops))]
    return combos, fallback


def _assignment(row: dict) -> dict:
    """{loop: U} that a config sets: one loop, a combination ("3:2 4:16"), or none."""
    if row["loop"]:
        return {int(row["loop"]): int(row["U"])}
    return {int(l): int(u) for l, u in (p.split(":") for p in (row.get("combo") or "").split())}


def build(tc: Toolchain, cfg: Config, out: Path, functions: str | None, extra: list,
          max_combos: int = 64, sweep: bool = True) -> Path:
    odir = out / "oracle"
    for d in ("decisions", "bin", "build"):
        (odir / d).mkdir(parents=True, exist_ok=True)
    loops = json.loads((out / "loops.json").read_text())
    pairs = candidates(out, functions) if sweep else []
    if sweep and not pairs:
        sys.exit(f"no loops to time in {out}; did the sweep run, and does --functions match?")
    combos, fallback = combinations(out, pairs, max_combos) if sweep else ([], [])
    print(f"{cfg.bench.name}: {len({l for l, _ in pairs})} loops, {len(pairs)} (loop, U) configs, "
          f"{len(combos)} combinations", file=sys.stderr)
    for f, n in fallback:
        print(f"{f}: {n} combinations > --max-combos {max_combos}; per-loop oracle only",
              file=sys.stderr)

    def decisions_file(name: str, lines: list) -> Path:
        path = odir / "decisions" / f"{name}.txt"
        path.write_text("".join(f"{l} {u}\n" for l, u in lines))
        return path

    configs = [("O3", None, None, "", None),
               ("nounroll", None, None, "",
                decisions_file("nounroll", [(l["id"], 1) for l in loops]))]
    configs += [(f"L{l}-U{u}", l, u, "", decisions_file(f"L{l}-U{u}", [(l, u)])) for l, u in pairs]
    for combo in combos:
        name = "+".join(f"L{l}-U{u}" for l, u in combo)
        configs.append((name, None, None, " ".join(f"{l}:{u}" for l, u in combo),
                        decisions_file(name, combo)))
    configs += [(Path(d).stem, None, None, "", Path(d).resolve()) for d in extra]
    return build_configs(tc, cfg, out, odir, configs)


def build_configs(tc: Toolchain, cfg: Config, out: Path, odir: Path, configs: list) -> Path:
    """Build (name, loop, U, combo, decisions file) configs into <odir>/bin and
    write <odir>/configs.csv. Configs with identical assembly share the first
    one's executable."""
    rows, first_with = [], {}
    for name, loop, u, combo, dec in configs:
        exe = odir / "bin" / name
        info = advisor.build(tc, cfg, out, dec, exe, bdir=odir / "build" / name)
        sha = hashlib.sha256(info["asm"].read_bytes()).hexdigest()
        same_as = first_with.setdefault(sha, name)
        if same_as != name:
            exe.unlink()  # identical code: time the first config's executable instead
        rows.append({"config": name, "loop": loop, "U": u, "combo": combo, "decisions": dec or "",
                     "exe": exe.relative_to(out) if same_as == name else "",
                     "text_bytes": info["text_bytes"], "asm_sha256": sha,
                     "same_as": "" if same_as == name else same_as})
    _write_csv(odir / "configs.csv", CONFIG_FIELDS, rows)
    distinct = sum(1 for r in rows if not r["same_as"])
    print(f"{len(rows)} configs, {distinct} distinct executables", file=sys.stderr)
    return odir / "configs.csv"


def check(tc: Toolchain, cfg: Config, out: Path) -> Path:
    """Output check at the MEDIUM dataset. The check build is tagged separately,
    so first make sure its loop IDs are the timed build's."""
    odir, cdir = out / "oracle", out / "oracle" / "check"
    if "-DPOLYBENCH_TIME" not in cfg.bench.cflags:
        sys.exit("check needs a PolyBench sweep (it compares POLYBENCH_DUMP_ARRAYS output)")
    cdir.mkdir(parents=True, exist_ok=True)
    ccfg = Config.load(out)
    ccfg.bench.cflags = [f for f in ccfg.bench.cflags
                         if f != "-DPOLYBENCH_TIME" and not f.endswith("_DATASET")]
    ccfg.bench.cflags += ["-DMEDIUM_DATASET", "-DPOLYBENCH_DUMP_ARRAYS"]
    ccfg.save(cdir)
    pipeline.frontend(tc, ccfg.bench, cdir / "pre.bc")
    pipeline.tag(tc, cdir / "pre.bc", cdir / "tagged.bc", cdir / "loops.json")
    key = lambda path: [(l["id"], l["function"], l["loc"]) for l in json.loads(path.read_text())]
    if key(cdir / "loops.json") != key(out / "loops.json"):
        sys.exit(f"loop IDs differ between the MEDIUM check build and {out}; cannot check")

    ref = cdir / "ref"
    tc.run([tc.tool("clang"), f"--target={tc.target}", f"-march={tc.mcpu}", "-O0",
            *ccfg.bench.cflags, *ccfg.bench.srcs, *ccfg.bench.extra, *ccfg.bench.ldflags,
            "-o", ref])
    expected = subprocess.run([ref], capture_output=True, check=True).stderr

    rows, bad = [], 0
    for c in _read_csv(odir / "configs.csv"):
        if c["same_as"]:
            continue
        exe = cdir / "bin" / c["config"]
        exe.parent.mkdir(exist_ok=True)
        dec = Path(c["decisions"]) if c["decisions"] else None
        advisor.build(tc, ccfg, cdir, dec, exe, bdir=cdir / "build" / c["config"])
        proc = subprocess.run([exe], capture_output=True)
        ok = proc.returncode == 0 and proc.stderr == expected
        bad += not ok
        rows.append({"config": c["config"], "ok": ok, "returncode": proc.returncode})
    _write_csv(odir / "check.csv", ["config", "ok", "returncode"], rows)
    print(f"check: {len(rows) - bad}/{len(rows)} configs match the -O0 output (MEDIUM)",
          file=sys.stderr)
    if bad:
        sys.exit(f"{bad} configs differ from -O0; see {odir / 'check.csv'}")
    return odir / "check.csv"


def _run_once(cmd: list) -> tuple:
    """(seconds, wall seconds) for one run. POLYBENCH_TIME prints the kernel
    time as the last line of stdout; anything else is timed by wall clock."""
    t0 = time.perf_counter()
    proc = subprocess.run(cmd, capture_output=True, text=True)
    wall = time.perf_counter() - t0
    if proc.returncode != 0:
        sys.exit(f"{' '.join(map(str, cmd))} exited {proc.returncode}\n{proc.stderr}")
    lines = proc.stdout.strip().splitlines()
    try:
        return float(lines[-1]), wall
    except (IndexError, ValueError):
        return wall, wall


def time_configs(out: Path, rounds: int, cpu: int | None, seed: int, only: str | None,
                 runs_name: str) -> Path:
    odir = out / "oracle"
    all_configs = _read_csv(odir / "configs.csv")
    # A selected config may share another's executable; time that one.
    wanted = {c["same_as"] or c["config"] for c in all_configs
              if only is None or re.search(only, c["config"])}
    configs = [c for c in all_configs if c["config"] in wanted]
    if not configs:
        sys.exit(f"no configs to time in {odir / 'configs.csv'}")
    runs_csv = odir / runs_name
    done = {(int(r["round"]), r["config"]) for r in _read_csv(runs_csv)}
    taskset = shutil.which("taskset")
    if cpu is not None and not taskset:
        print("warning: no taskset here; runs are not pinned", file=sys.stderr)
    pin = [taskset, "-c", str(cpu)] if cpu is not None and taskset else []

    new = not runs_csv.exists()
    with runs_csv.open("a", newline="") as f:
        w = csv.DictWriter(f, fieldnames=RUN_FIELDS)
        if new:
            w.writeheader()
        t_start = time.time()
        for r in range(rounds):
            todo = [c for c in configs if (r, c["config"]) not in done]
            random.Random(seed * 100003 + r).shuffle(todo)
            for c in todo:
                secs, wall = _run_once(pin + [out / c["exe"]])
                w.writerow({"round": r, "config": c["config"], "seconds": f"{secs:.6f}",
                            "wall_s": f"{wall:.6f}", "load1": f"{os.getloadavg()[0]:.2f}",
                            "host": socket.gethostname(), "unix_time": f"{time.time():.0f}"})
                f.flush()
            if todo:
                left = (time.time() - t_start) / (r + 1) * (rounds - r - 1)
                print(f"round {r + 1}/{rounds} done, ~{left / 60:.0f} min left", file=sys.stderr)
    return runs_csv


def _bootstrap_ratio(xs: list, base: list, rng: random.Random, n: int = 2000) -> tuple:
    """95% percentile CI of median(xs) / median(base), resampling each independently."""
    ratios = sorted(statistics.median(rng.choices(xs, k=len(xs)))
                    / statistics.median(rng.choices(base, k=len(base))) for _ in range(n))
    return ratios[int(0.025 * n)], ratios[int(0.975 * n) - 1]


def report(out: Path, runs_name: str, max_load: float | None, seed: int) -> Path:
    odir = out / "oracle"
    configs = _read_csv(odir / "configs.csv")
    times = defaultdict(list)
    dropped = 0
    for r in _read_csv(odir / runs_name):
        if max_load is not None and float(r["load1"]) > max_load:
            dropped += 1
            continue
        times[r["config"]].append(float(r["seconds"]))
    if not times.get("O3"):
        sys.exit(f"no O3 runs in {odir / runs_name}")
    o3 = times["O3"]
    o3_med = statistics.median(o3)
    rng = random.Random(seed)

    rows, by_name = [], {}
    for c in configs:
        xs = times.get(c["same_as"] or c["config"], [])
        row = {k: c.get(k, "") for k in ("config", "loop", "U", "combo", "same_as", "text_bytes")}
        row["n"] = len(xs)
        if xs:
            lo, hi = _bootstrap_ratio(xs, o3, rng)
            med = statistics.median(xs)
            row.update(median_s=f"{med:.6f}", ratio_to_O3=f"{med / o3_med:.4f}",
                       ci_lo=f"{lo:.4f}", ci_hi=f"{hi:.4f}")
        rows.append(row)
        by_name[c["config"]] = row
    summary = odir / f"summary{Path(runs_name).stem.removeprefix('runs')}.csv"
    _write_csv(summary, SUMMARY_FIELDS, rows)

    print(f"{summary}\nO3 median {o3_med:.4f} s over {len(o3)} runs"
          + (f"; {dropped} runs above load {max_load} dropped" if dropped else ""), file=sys.stderr)
    if runs_name != "runs.csv":
        # Another session (the oracle's decisions, advisors): compare whole
        # configs only, with headroom captured when the oracle beats O3 here.
        orc = by_name.get("decisions-oracle", {})
        headroom = 1 - float(orc["ratio_to_O3"]) if orc.get("n") else 0.0
        for row in rows:
            if row["n"] and row["config"] != "O3":
                ratio = float(row["ratio_to_O3"])
                captured = (f"  headroom captured {(1 - ratio) / headroom:.0%}"
                            if headroom > 0 and row["config"].startswith("decisions-") else "")
                print(f"{row['config']:>24}: {ratio:.3f} x O3 time "
                      f"[{float(row['ci_lo']):.3f}, {float(row['ci_hi']):.3f}]  "
                      f".text {row['text_bytes']} B{captured}", file=sys.stderr)
        return summary

    o3_u = {}
    for r in _read_csv(out / "predictions.csv"):
        if r["variant"] == "O3" and r["status"] == "ok" and (r.get("role") or "main") == "main":
            o3_u[int(r["loop"])] = r["applied_U"] or "?"
    per_loop = defaultdict(list)
    for row in rows:
        if row["loop"] and row.get("median_s"):
            per_loop[int(row["loop"])].append(row)

    print(f"{'loop':>4} {'O3 U':>5} {'best U':>6} {'time / O3':>10} {'95% CI':>17}  per-U time / O3",
          file=sys.stderr)
    decisions = {}
    for loop in sorted(per_loop):
        cands = per_loop[loop]
        best = min(cands, key=lambda r: (float(r["median_s"]), int(r["U"])))
        significant = float(best["ci_hi"]) < 1.0
        if significant:
            decisions[loop] = int(best["U"])
        per_u = "  ".join(f"U{r['U']}={float(r['ratio_to_O3']):.3f}"
                          for r in sorted(cands, key=lambda r: int(r["U"])))
        print(f"{loop:>4} {o3_u.get(loop, '-'):>5} {best['U']:>6} {float(best['ratio_to_O3']):>10.3f} "
              f"[{float(best['ci_lo']):.3f}, {float(best['ci_hi']):.3f}]{'*' if significant else ' '} "
              f"{per_u}", file=sys.stderr)
    if "nounroll" in by_name and by_name["nounroll"].get("median_s"):
        nr = by_name["nounroll"]
        print(f"nounroll: {float(nr['ratio_to_O3']):.3f} x O3 time "
              f"[{float(nr['ci_lo']):.3f}, {float(nr['ci_hi']):.3f}]", file=sys.stderr)
    print("* = whole CI below 1: goes into decisions-oracle.txt, unless the loop's function "
          "has combinations", file=sys.stderr)

    # A function with combinations: its oracle is the fastest of O3, its
    # per-loop configs and its combinations, replacing the per-loop picks.
    func = {l["id"]: l["function"] for l in json.loads((out / "loops.json").read_text())}
    by_func = defaultdict(list)
    for row in rows:
        if row["combo"] and row.get("median_s"):
            by_func[func[min(_assignment(row))]].append(row)
    for f, combo_rows in sorted(by_func.items()):
        f_loops = sorted({l for row in combo_rows for l in _assignment(row)})
        cands = combo_rows + [by_name["O3"]] + [r for l in f_loops for r in per_loop.get(l, [])]
        ranked = sorted(cands, key=lambda r: (float(r["median_s"]), int(r["text_bytes"]),
                                              r["config"]))
        best = ranked[0]
        significant = best["config"] != "O3" and float(best["ci_hi"]) < 1.0
        for l in f_loops:
            decisions.pop(l, None)
        if significant:
            decisions.update(_assignment(best))
        print(f"{f}: {len(combo_rows)} combinations of loops {f_loops}; fastest configs:",
              file=sys.stderr)
        for r in ranked[:5]:
            print(f"{r['config']:>28}: {float(r['ratio_to_O3']):.3f} x O3 time "
                  f"[{float(r['ci_lo']):.3f}, {float(r['ci_hi']):.3f}]"
                  f"{'*' if r is best and significant else ' '} .text {r['text_bytes']} B",
                  file=sys.stderr)

    path = out / "decisions-oracle.txt"
    path.write_text("# measured oracle: best U per function's loop combination (else per loop) "
                    "where it beats -O3 (95% bootstrap CI)\n"
                    + "".join(f"{l} {u}\n" for l, u in sorted(decisions.items())))
    return path
