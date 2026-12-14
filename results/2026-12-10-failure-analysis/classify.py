"""Classify every PolyBench kernel loop where an advisor loses to -O3.

A model *loses* on a loop when its U* (decisions at lambda = 0) differs from
-O3's own factor and the single-loop config L<loop>-U<U*> of the 11-30 oracle
(every other loop at -O3's choice) has a median above -O3's. The loss is
*significant* when the whole 95% CI of the ratio is above 1.

Each loss gets one class (see README.md for the reasoning):

  noise          the loop is cold (< COLD of the kernel's estimated time), or
                 the measured CI contains the ratio the model itself
                 predicted, or a significant loss the model did not predict
                 does not reproduce in any timing of the whole decisions
                 executable (code placement).
  memory-bound   the model's predicted gain failed, and either the loop needs
                 more than FAR_BW bytes/cycle from beyond L2 at llvm-mca's
                 best predicted speed (static), or it has >= DOMINANT of its
                 kernel's estimated cycles and -O3's kernel runs >= L1_GAP
                 times slower than llvm-mca's L1-hit estimate (measured).
  multi-block    the predicted gain failed, and the cost the model ranked
                 covers < COVERAGE_MIN of the loop's iterations at U* or at
                 -O3's factor, or either main body has internal control
                 flow (more than 2 machine blocks: a constant trip count
                 that U does not divide adds one block, the early exit).
  model error    the predicted gain failed in a hot, single-block,
                 compute-bound loop.
  multiple       two or more of memory-bound, multi-block and a model defect
                 (Ithemal saturated or at its ceiling at U* or -O3's body).

Writes failures.csv next to this script and prints the summary tables.

    python3 classify.py [--polybench ../../third_party/polybench-c-4.2.1-beta]
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import sys
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
RESULTS = HERE.parent
REPO = RESULTS.parent
sys.path.insert(0, str(REPO / "advisor"))
from unroll_advisor import advisor, coverage, kendall  # noqa: E402

ORACLE = RESULTS / "2026-11-30-polybench-9c0cc32"
SWEEPS = {
    "mca": ORACLE,
    "ithemal": RESULTS / "2026-11-30-ithemal-in-range" / "suite",
    "ithemal-147": RESULTS / "2026-11-30-ithemal-in-range" / "suite",
    "uica": RESULTS / "2026-12-03-uica-suite" / "suite",
    "uica-skl": RESULTS / "2026-12-03-uica-suite" / "suite",
}
FACTORS = (1, 2, 4, 8, 16)
FAR_BW = 8.0         # bytes/cycle one core can draw from beyond L2 (optimistic)
COLD = 0.01          # share of the kernel's estimated cycles
COVERAGE_MIN = 0.9   # share of iterations the ranked cost must cover
F_HZ = 2.8e9         # linux2's nominal (TSC) clock, for measured cycles only
L1_GAP = 2.0         # measured / L1-hit cycles that marks a kernel memory-bound
DOMINANT = 0.9       # share above which the kernel's gap is the loop's
ELEM = {"DOUBLE": 8, "FLOAT": 4, "INT": 4}
CLASSES = ["memory-bound", "multi-block", "model error", "multiple", "noise"]

FIELDS = ["model", "kernel", "loop", "function", "line", "O3_U", "U_star", "oracle_U",
          "ratio", "ci_lo", "ci_hi", "outcome", "class", "share", "pred_ratio", "tau_b",
          "flat", "far_B_per_iter", "req_B_per_cycle", "measured_over_L1", "coverage", "memory", "multiblock",
          "model_defect", "replicate", "kernel_level", "evidence"]


def sizes(polybench: Path, c_file: str) -> dict:
    """The LARGE_DATASET sizes and the element size from a kernel's header."""
    h = (polybench.parent / c_file).with_suffix(".h").read_text()
    large = re.search(r"#\s*ifdef LARGE_DATASET(.*?)#\s*endif", h, re.S).group(1)
    env = {k: int(v) for k, v in re.findall(r"#\s*define\s+(\w+)\s+(\d+)", large)}
    # The first definition is the header's default type.
    env["ELEM"] = ELEM[re.search(r"#\s*define DATA_TYPE_IS_(\w+)", h).group(1)]
    return env


def read_decisions(path: Path) -> dict:
    if not path.exists():
        return {}
    out = {}
    for line in path.read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            loop, u = line.split()
            out[int(loop)] = int(u)
    return out


def main_coverage(trips: list, step: int) -> float:
    """Share of iterations the main body runs when the trip count is not a
    compile-time constant: whole multiples of step per execution."""
    total = sum(t * m for t, m in trips)
    return sum(t // step * step * m for t, m in trips) / total if total else 1.0


def o3_row(out: Path, model: str, loop: int) -> dict | None:
    with (out / "predictions.csv").open() as f:
        for r in csv.DictReader(f):
            if (r["model"] == model and r["variant"] == "O3" and int(r["loop"]) == loop
                    and r["role"] == "main"):
                return r
    return None


def cost(r: dict | None, key: str) -> float | None:
    if not r or r["status"] != "ok":
        return None
    return float(r.get(key) or r["cycles_per_orig_iter"])


def kernel_level(kernel: str, model: str) -> list:
    """Every timing of the whole decisions-<model> executable (lambda = 0) in
    results/*/<kernel>/summary*.csv: (directory, ratio, lo, hi)."""
    names = {f"decisions-{model}", f"decisions-{model}-l0"}
    found = []
    for path in sorted(RESULTS.glob(f"*/{kernel}/summary*.csv")):
        with path.open() as f:
            for r in csv.DictReader(f):
                if r["config"] in names and r.get("ratio_to_O3"):
                    found.append((path.parent.parent.name, float(r["ratio_to_O3"]),
                                  float(r["ci_lo"]), float(r["ci_hi"])))
    return found


def replicates(kernel: str, config: str) -> list:
    """The same single-loop config timed in another session (summary.csv of
    any other results directory with the same loop IDs)."""
    found = []
    for path in sorted(RESULTS.glob(f"*/{kernel}/summary.csv")):
        if path.parent.parent == ORACLE:
            continue
        with path.open() as f:
            for r in csv.DictReader(f):
                if r["config"] == config and not r.get("combo") and r.get("ratio_to_O3"):
                    found.append((path.parent.parent.name, float(r["ratio_to_O3"]),
                                  float(r["ci_lo"]), float(r["ci_hi"])))
    return found


def fmt(timings: list) -> str:
    return "; ".join(f"{d[11:]} {r:.3f} [{a:.3f}, {b:.3f}]" for d, r, a, b in timings)


def analyse(polybench: Path) -> list:
    access = {}
    with (HERE / "access.csv").open() as f:
        for r in csv.DictReader(f):
            access[(r["kernel"], int(r["loop"]))] = r
    rows = []
    for kdir in sorted(p for p in ORACLE.iterdir() if (p / "summary.csv").exists()):
        kernel = kdir.name
        loops_json = {l["id"]: l for l in json.loads((kdir / "loops.json").read_text())}
        env = sizes(polybench, loops_json[0]["loc"]["file"])
        with (kdir / "summary.csv").open() as f:
            summ = {r["config"]: r for r in csv.DictReader(f)}
        loops = sorted({int(r["loop"]) for r in summ.values() if r["loop"]})

        # Loop properties shared by every model, from the linux2 mca sweep.
        mca_cands, _, _, _ = advisor.scored_rows(kdir, "mca")
        props = {}
        for loop in loops:
            a = access[(kernel, loop)]
            trips = eval(a["trips"], {"range": range, **env})  # noqa: S307
            key = advisor.cost_key(mca_cands[loop])
            o3 = o3_row(kdir, "mca", loop)
            c_mca = {int(r["U"]): float(r[key]) for r in mca_cands[loop]}
            far = float(a["far_elems"]) * env["ELEM"]
            step = {int(r["U"]): int(r["pre_step"]) * int(r["U"]) for r in mca_cands[loop]}
            step["O3"] = int(o3["pre_step"]) * int(o3["applied_U"])
            if key == "weighted_cycles_per_orig_iter":
                cov = {int(r["U"]): float(r["coverage"]) for r in mca_cands[loop]}
                cov["O3"] = float(o3["coverage"])
            else:  # decide ranks the main body alone
                cov = {u: main_coverage(trips, s) for u, s in step.items()}
            props[loop] = dict(
                o3_u=int(o3["applied_U"]), trips=trips, far=far, cov=cov,
                req_bw=far / min(c_mca.values()),
                cycles=sum(t * m for t, m in trips) * max(cost(o3, key), far / FAR_BW),
                l1_cycles=sum(t * m for t, m in trips) * cost(o3, key),
                blocks={int(r["U"]): int(r["blocks"]) for r in mca_cands[loop]}
                | {"O3": int(o3["blocks"])}, access=a["access"])
        total = sum(p["cycles"] for p in props.values())
        # Measured -O3 cycles over llvm-mca's L1-hit estimate for the whole kernel.
        l1_gap = float(summ["O3"]["median_s"]) * F_HZ / sum(p["l1_cycles"] for p in props.values())

        def meas(cfg):
            r = summ.get(cfg)
            if not r or not r.get("ratio_to_O3"):
                return None
            return (float(r["ratio_to_O3"]), float(r["ci_lo"]), float(r["ci_hi"]),
                    float(r["median_s"]), r["same_as"])

        for loop in loops:
            p = props[loop]
            p["share"] = p["cycles"] / total
            configs = {"O3": meas("O3")} | {u: meas(f"L{loop}-U{u}") for u in FACTORS}
            configs = {u: m for u, m in configs.items() if m}
            p["flat"] = max(m[1] for m in configs.values()) <= min(m[2] for m in configs.values())
            best = min(configs, key=lambda u: (configs[u][3], u != "O3"))
            p["oracle_u"] = p["o3_u"] if best == "O3" else best
            p["configs"] = configs

        for model, sweep in SWEEPS.items():
            decided = read_decisions(sweep / kernel / f"decisions-{model}.txt")
            cands, _, _, _ = advisor.scored_rows(sweep / kernel, model)
            for loop in loops:
                p = props[loop]
                if loop not in decided or decided[loop] == p["o3_u"]:
                    continue
                u = decided[loop]
                ratio, lo, hi, _, same = p["configs"][u]
                if same == "O3" or ratio <= 1:
                    rows.append(dict(model=model, kernel=kernel, loop=loop, ratio=ratio,
                                     ci_lo=lo, ci_hi=hi, outcome="same code" if same == "O3"
                                     else ("faster" if hi < 1 else "faster, n.s.")))
                    continue
                key = advisor.cost_key(cands[loop])
                pred = {int(r["U"]): float(r[key]) for r in cands[loop]}
                urow = {int(r["U"]): r for r in cands[loop]}[u]
                orow = o3_row(sweep / kernel, model, loop)
                c_o3 = cost(orow, key)
                gain = 1 - pred[u] / c_o3 if c_o3 else 0.0
                rho = 1 - p["share"] * gain
                pts = sorted((v, pred[v], p["configs"][v][3]) for v in pred if v in p["configs"])
                tau = kendall.tau_b(kendall.pair_counts([x[1] for x in pts], [x[2] for x in pts]))
                tie = (max(pred.values()) - min(pred.values())) <= advisor.TIE * min(pred.values())
                # The 9c0cc32 sweep predates bhive_insts; only Ithemal has a ceiling.
                defect = [f"{what} at {where}" for where, r in (("U*", urow), ("-O3", orow))
                          if r and "bhive_insts" in r
                          for what, test in (("saturated", coverage.saturated),
                                             ("ceiling", coverage.at_ceiling)) if test(r)]
                kl = kernel_level(kernel, model)
                cov = min(p["cov"][u], p["cov"]["O3"])
                mem_static = p["req_bw"] > FAR_BW
                mem_measured = p["share"] >= DOMINANT and l1_gap >= L1_GAP
                mem = mem_static or mem_measured
                mb = cov < COVERAGE_MIN or max(p["blocks"][u], p["blocks"]["O3"]) > 2

                if p["share"] < COLD:
                    cls, why = "noise", "cold loop"
                elif lo <= rho <= hi:
                    cls, why = "noise", "predicted ratio inside the measured CI"
                elif rho > hi:
                    cls, why = "noise", "model predicted a larger loss (-O3's factor not a candidate)"
                elif lo > 1 and gain <= advisor.TIE and not any(k[2] > 1 for k in kl):
                    cls, why = "noise", "code placement: no slowdown in the whole decisions executable"
                else:
                    flags = [n for n, f in (("memory-bound", mem), ("multi-block", mb),
                                            ("model defect", bool(defect))) if f]
                    if len(flags) >= 2:
                        cls = "multiple"
                    elif flags and flags[0] != "model defect":
                        cls = flags[0]
                    else:
                        cls = "model error"
                    why = "predicted gain not measured" + (f" ({', '.join(flags)})" if flags else "")

                ev = [why, f"share {p['share']:.1%}",
                      f"{model} {'tie at every U' if tie else f'U*/-O3 cost {pred[u] / c_o3:.2f}' if c_o3 else '-O3 body not scored'}",
                      "flat across U" if p["flat"] else "U matters",
                      f"{p['req_bw']:.1f} B/cycle from beyond L2"
                      + (" (memory-bound)" if mem_static else ""),
                      f"kernel {l1_gap:.1f}x llvm-mca's L1 cycles"
                      + (" (memory-bound)" if mem_measured else ""),
                      f"coverage {cov:.2f}"]
                if tau is not None:
                    ev.append(f"tau {tau:+.2f}")
                ev += defect
                rows.append(dict(
                    model=model, kernel=kernel, loop=loop,
                    function=loops_json[loop]["function"], line=loops_json[loop]["loc"]["line"],
                    O3_U=p["o3_u"], U_star=u, oracle_U=p["oracle_u"], ratio=ratio, ci_lo=lo,
                    ci_hi=hi, outcome="slower" if lo > 1 else "no difference", **{"class": cls},
                    share=f"{p['share']:.4f}", pred_ratio=f"{rho:.3f}",
                    tau_b="" if tau is None else f"{tau:.3f}", flat=p["flat"],
                    far_B_per_iter=f"{p['far']:g}", req_B_per_cycle=f"{p['req_bw']:.2f}",
                    measured_over_L1=f"{l1_gap:.2f}",
                    coverage=f"{cov:.3f}", memory=mem, multiblock=mb,
                    model_defect="; ".join(defect),
                    kernel_level=fmt(kl), replicate=fmt(replicates(kernel, f"L{loop}-U{u}")),
                    evidence="; ".join(ev)))
    return rows


def report(rows: list) -> None:
    losses = [r for r in rows if "class" in r]
    print("| model | U* ≠ -O3 | faster (sig.) | faster, n.s. | slower, n.s. | slower (sig.) |")
    print("|---|--:|--:|--:|--:|--:|")
    for model in SWEEPS:
        c = Counter(r["outcome"] for r in rows if r["model"] == model)
        print(f"| {model} | {sum(c.values())} | {c['faster']} | "
              f"{c['faster, n.s.']} | {c['no difference']} | {c['slower']} |")
        if c["same code"]:  # a different U that compiles to -O3's code
            print(f"{model}: {c['same code']} of these compile to -O3's own code")
    print()
    print("| model | losses | " + " | ".join(CLASSES) + " |")
    print("|---|--:|" + "--:|" * len(CLASSES))
    for model in SWEEPS:
        mine = [r for r in losses if r["model"] == model]
        c = Counter(r["class"] for r in mine)
        sig = Counter(r["class"] for r in mine if r["outcome"] == "slower")
        cell = lambda k: f"{c[k]}" + (f" ({sig[k]})" if sig[k] else "")  # noqa: E731
        print(f"| {model} | {len(mine)} ({sum(sig.values())}) | "
              + " | ".join(cell(k) for k in CLASSES) + " |")
    print()
    print("| model | predicted ratio in CI | cold loop | code placement |")
    print("|---|--:|--:|--:|")
    for model in SWEEPS:
        why = Counter(r["evidence"].split(";")[0] for r in losses
                      if r["model"] == model and r["class"] == "noise")
        print(f"| {model} | {why['predicted ratio inside the measured CI']} | {why['cold loop']} | "
              f"{why['code placement: no slowdown in the whole decisions executable']} |")
    print()
    print("| model | kernel | loop | -O3 U | U* | oracle U | ratio [95% CI] | class | share | pred. ratio |"
          " B/cycle | kernel / L1 | flags |")
    print("|---|---|--:|--:|--:|--:|---|---|--:|--:|--:|--:|---|")
    for r in losses:
        if r["class"] == "noise" and r["outcome"] != "slower":
            continue
        flags = [f for f, on in (("coverage " + r["coverage"], r["multiblock"]),
                                 (r["model_defect"], r["model_defect"])) if on]
        print(f"| {r['model']} | {r['kernel']} | {r['loop']} | {r['O3_U']} | {r['U_star']} | "
              f"{r['oracle_U']} | {r['ratio']:.3f} [{r['ci_lo']:.3f}, {r['ci_hi']:.3f}] | "
              f"{r['class']} | {float(r['share']):.0%} | {r['pred_ratio']} | {r['req_B_per_cycle']} | "
              f"{r['measured_over_L1']} | {'; '.join(flags)} |")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--polybench", type=Path,
                    default=REPO / "third_party" / "polybench-c-4.2.1-beta")
    args = ap.parse_args()
    rows = analyse(args.polybench)
    with (HERE / "failures.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS, extrasaction="ignore")
        w.writeheader()
        w.writerows(r for r in rows if "class" in r)
    report(rows)


if __name__ == "__main__":
    main()
