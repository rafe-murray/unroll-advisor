"""TSVC timing: every test's time from one run of its program.

A TSVC program (llvm-test-suite's MultiSource/Benchmarks/TSVC) runs its
category's tests one after another. Swept with `--tsvc`, it is built with the
timer in harness/tsvc_clock.c, so each test prints its own time in ms. Each
test function holds its loop(s), so one executable with every kernel loop at U
gives every test's time at U in one run: the per-loop oracle needs one
executable per U, not one per (loop, U). A test with several innermost loops
has them all at the same U.

Kernel loops are those in test functions (the ones that print a test's time);
the harness (set1d, check, init, main, ...) runs outside the timed region and
keeps -O3's choice.

build   O3 and U1..U16 (every kernel loop at U), plus any decisions files.
        <out>/oracle/configs.csv and bin/, as for `oracle build`.
check   Run each distinct executable with llvm-test-suite's RUN_OPTIONS and
        compare its output, time column zeroed, with the program's
        .reference_output. <out>/oracle/check.csv.
time    R rounds, all configs in a fresh random order each round, pinned, at
        RUN_OPTIONS. One row per (round, config, test); resumable.
report  Per test and config: median, ratio to O3 with a bootstrap 95% CI.
        Per config: the geometric mean of its tests' ratios, and the program's
        total (the sum of its tests, run by run) with a CI. From runs.csv only:
        each test's best U goes into decisions-oracle.txt, for all of the
        test's loops, when its whole CI is below 1.
"""

from __future__ import annotations

import csv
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

from .oracle import _bootstrap_ratio, _read_csv, _write_csv, build_configs
from .pipeline import Config
from .toolchain import Toolchain

RUN_FIELDS = ["round", "config", "test", "seconds", "wall_s", "load1", "host", "unix_time"]
SUMMARY_FIELDS = ["config", "test", "U", "same_as", "n", "median_s", "ratio_to_O3", "ci_lo",
                  "ci_hi", "text_bytes"]
# "S331\t 12.34 \t\t<checksum>": test, time in ms (see harness/tsvc_clock.c), checksum.
TEST_LINE = re.compile(r"^(\S+)\t ([0-9.]+) \t\t")


def program_dir(cfg: Config) -> Path:
    return Path(cfg.bench.srcs[0]).parent


def run_options(cfg: Config) -> list:
    """llvm-test-suite's arguments for this program: ntimes and digits."""
    text = (program_dir(cfg) / "CMakeLists.txt").read_text()
    m = re.search(r"set\(RUN_OPTIONS ([^)]*)\)", text)
    if not m:
        sys.exit(f"no RUN_OPTIONS in {program_dir(cfg) / 'CMakeLists.txt'}")
    return m.group(1).split()


def test_labels(tsc_inc: Path) -> dict:
    """{function: printed test name} for every test function in tsc.inc."""
    current, labels = None, {}
    for line in tsc_inc.read_text().splitlines():
        m = re.match(r"^\w[\w\s\*]*?\b(\w+)\s*\([^;]*$", line)
        if m and not line.startswith(("#", " ", "\t")):
            current = m.group(1)
        m = re.search(r'printf\("(\w+)\\t', line)
        if m and current:
            labels.setdefault(current, m.group(1))
    return labels


def kernel_loops(cfg: Config, out: Path) -> dict:
    """{loop id: test name} for the loops in test functions."""
    labels = test_labels(program_dir(cfg).parent / "tsc.inc")
    loops = json.loads((out / "loops.json").read_text())
    return {l["id"]: labels[l["function"]] for l in loops if l["function"] in labels}


def build(tc: Toolchain, cfg: Config, out: Path, extra: list) -> Path:
    odir = out / "oracle"
    for d in ("decisions", "bin", "build"):
        (odir / d).mkdir(parents=True, exist_ok=True)
    kernel = kernel_loops(cfg, out)
    if not kernel:
        sys.exit(f"no loops in test functions in {out / 'loops.json'}")
    print(f"{cfg.bench.name}: {len(kernel)} kernel loops in {len(set(kernel.values()))} tests",
          file=sys.stderr)
    configs = [("O3", None, None, "", None)]
    for u in cfg.factors:
        dec = odir / "decisions" / f"U{u}.txt"
        dec.write_text("".join(f"{l} {u}\n" for l in sorted(kernel)))
        configs.append((f"U{u}", None, u, "", dec))
    configs += [(Path(d).stem, None, None, "", Path(d).resolve()) for d in extra]
    return build_configs(tc, cfg, out, odir, configs)


def _normalize(stdout: str, returncode: int) -> str:
    """The output as llvm-test-suite records it, with every test's time zeroed."""
    lines = [TEST_LINE.sub(lambda m: f"{m.group(1)}\t 0.00 \t\t", l) for l in stdout.splitlines()]
    return "\n".join(lines + [f"exit {returncode}"]) + "\n"


def _same_output(got: str, expected: str) -> bool:
    """Token by token, numbers by value: llvm-test-suite compares TSVC with
    fpcmp at a tolerance of 0, since glibc prints %G as 7.4503E+07 where the
    reference has 7.4503e+07."""
    a, b = got.split(), expected.split()
    if len(a) != len(b):
        return False
    for x, y in zip(a, b):
        if x == y:
            continue
        try:
            if float(x) != float(y):
                return False
        except ValueError:
            return False
    return True


def check(cfg: Config, out: Path) -> Path:
    odir = out / "oracle"
    ref_path = program_dir(cfg) / f"{program_dir(cfg).name}.reference_output"
    expected = ref_path.read_text().rstrip("\n") + "\n"
    args = run_options(cfg)
    rows, bad = [], 0
    for c in _read_csv(odir / "configs.csv"):
        if c["same_as"]:
            continue
        proc = subprocess.run([out / c["exe"], *args], capture_output=True, text=True)
        ok = _same_output(_normalize(proc.stdout, proc.returncode), expected)
        bad += not ok
        rows.append({"config": c["config"], "ok": ok, "returncode": proc.returncode})
    _write_csv(odir / "check.csv", ["config", "ok", "returncode"], rows)
    print(f"check: {len(rows) - bad}/{len(rows)} configs match {ref_path.name}", file=sys.stderr)
    if bad:
        sys.exit(f"{bad} configs differ from the reference; see {odir / 'check.csv'}")
    return odir / "check.csv"


def _run_once(cmd: list) -> tuple:
    """({test: seconds}, wall seconds) for one run of a program."""
    t0 = time.perf_counter()
    proc = subprocess.run(cmd, capture_output=True, text=True)
    wall = time.perf_counter() - t0
    if proc.returncode != 0:
        sys.exit(f"{' '.join(map(str, cmd))} exited {proc.returncode}\n{proc.stderr}")
    tests = {m.group(1): float(m.group(2)) / 1000
             for m in map(TEST_LINE.match, proc.stdout.splitlines()) if m}
    if not tests:
        sys.exit(f"no test times in the output of {' '.join(map(str, cmd))}")
    return tests, wall


def time_configs(cfg: Config, out: Path, rounds: int, cpu: int | None, seed: int,
                 only: str | None, runs_name: str) -> Path:
    odir = out / "oracle"
    all_configs = _read_csv(odir / "configs.csv")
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
    args = run_options(cfg)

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
                tests, wall = _run_once(pin + [out / c["exe"], *args])
                load, now = f"{os.getloadavg()[0]:.2f}", f"{time.time():.0f}"
                w.writerows({"round": r, "config": c["config"], "test": t, "seconds": f"{s:.6f}",
                             "wall_s": f"{wall:.6f}", "load1": load,
                             "host": socket.gethostname(), "unix_time": now}
                            for t, s in tests.items())
                f.flush()
            if todo:
                left = (time.time() - t_start) / (r + 1) * (rounds - r - 1)
                print(f"{cfg.bench.name}: round {r + 1}/{rounds} done, ~{left / 60:.0f} min left",
                      file=sys.stderr)
    return runs_csv


def report(cfg: Config, out: Path, runs_name: str, max_load: float | None, seed: int) -> Path:
    odir = out / "oracle"
    configs = _read_csv(odir / "configs.csv")
    times = defaultdict(lambda: defaultdict(list))  # config -> test -> seconds
    totals = defaultdict(dict)  # config -> round -> summed seconds
    dropped = 0
    for r in _read_csv(odir / runs_name):
        if max_load is not None and float(r["load1"]) > max_load:
            dropped += 1
            continue
        times[r["config"]][r["test"]].append(float(r["seconds"]))
        totals[r["config"]][r["round"]] = totals[r["config"]].get(r["round"], 0) + float(r["seconds"])
    if "O3" not in times:
        sys.exit(f"no O3 runs in {odir / runs_name}")
    tests = sorted(times["O3"])
    rng = random.Random(seed)

    def ratio_row(base: dict, test: str, xs: list, o3: list) -> dict:
        row = {**base, "test": test, "n": len(xs)}
        # A test can do no work at RUN_OPTIONS: s176 runs 4*(ntimes/LEN) = 0
        # outer iterations at Symbolics' ntimes of 9090, and prints 0.00.
        if xs and o3 and min(o3) > 0:
            lo, hi = _bootstrap_ratio(xs, o3, rng)
            med = statistics.median(xs)
            row.update(median_s=f"{med:.6f}", ratio_to_O3=f"{med / statistics.median(o3):.4f}",
                       ci_lo=f"{lo:.4f}", ci_hi=f"{hi:.4f}")
        return row

    rows, by = [], {}
    for c in configs:
        src = c["same_as"] or c["config"]
        base = {"config": c["config"], "U": c["U"], "same_as": c["same_as"],
                "text_bytes": c["text_bytes"]}
        for t in tests:
            row = ratio_row(base, t, times[src].get(t, []), times["O3"][t])
            rows.append(row)
            by[c["config"], t] = row
        row = ratio_row(base, "total", list(totals[src].values()), list(totals["O3"].values()))
        ratios = [float(by[c["config"], t]["ratio_to_O3"]) for t in tests
                  if by[c["config"], t].get("ratio_to_O3")]
        if ratios:
            row["geomean_ratio"] = f"{math.exp(statistics.fmean(map(math.log, ratios))):.4f}"
        rows.append(row)
        by[c["config"], "total"] = row
    summary = odir / f"summary{Path(runs_name).stem.removeprefix('runs')}.csv"
    _write_csv(summary, SUMMARY_FIELDS + ["geomean_ratio"], rows)

    o3_total = statistics.median(totals["O3"].values())
    print(f"{summary}\n{cfg.bench.name}: {len(tests)} tests; O3 total median {o3_total:.4f} s "
          f"over {len(totals['O3'])} runs"
          + (f"; {dropped} rows above load {max_load} dropped" if dropped else ""),
          file=sys.stderr)
    for c in configs:
        r = by[c["config"], "total"]
        if c["config"] != "O3" and r.get("ratio_to_O3"):
            print(f"{c['config']:>22}: total {float(r['ratio_to_O3']):.3f} x O3 "
                  f"[{float(r['ci_lo']):.3f}, {float(r['ci_hi']):.3f}]  "
                  f"geomean over tests {r.get('geomean_ratio', '-')}  .text {r['text_bytes']} B"
                  + (f"  (= {c['same_as']})" if c["same_as"] else ""), file=sys.stderr)
    if runs_name != "runs.csv":
        return summary

    # The per-test oracle: the fastest of O3 and U1..U16 for each test, taken
    # when its whole CI is below 1; the test's loops all get that U.
    by_test = defaultdict(list)
    for loop, t in kernel_loops(cfg, out).items():
        by_test[t].append(loop)
    decisions = {}
    print(f"{'test':>8} {'best':>5} {'time / O3':>10} {'95% CI':>17}  per-U time / O3",
          file=sys.stderr)
    for t in tests:
        cands = [by[c["config"], t] for c in configs
                 if c["U"] and by[c["config"], t].get("median_s")]
        if not cands:
            continue
        best = min(cands, key=lambda r: (float(r["median_s"]), int(r["U"])))
        significant = float(best["ci_hi"]) < 1.0
        if significant:
            decisions.update((l, int(best["U"])) for l in by_test.get(t, []))
        per_u = "  ".join(f"U{r['U']}={float(r['ratio_to_O3']):.3f}" for r in cands)
        print(f"{t:>8} {'U' + best['U']:>5} {float(best['ratio_to_O3']):>10.3f} "
              f"[{float(best['ci_lo']):.3f}, {float(best['ci_hi']):.3f}]{'*' if significant else ' '} "
              f"{per_u}", file=sys.stderr)
    print("* = whole CI below 1: the test's loops go into decisions-oracle.txt", file=sys.stderr)
    path = out / "decisions-oracle.txt"
    path.write_text("# measured oracle: best U per TSVC test (all of its loops) where it beats "
                    "-O3 (95% bootstrap CI)\n"
                    + "".join(f"{l} {u}\n" for l, u in sorted(decisions.items())))
    return path
