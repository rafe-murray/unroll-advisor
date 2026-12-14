"""Decision quality per model: tau, U* against the measured best U, agreement with
-O3, and oracle headroom captured, per loop and per kernel. run.sh calls it.

python3 quality.py <dir> --oracle <results dir>... --session name=dir:summary:template...

Reads <dir>/tau/<model>.csv and <dir>/agree/<model>.csv (from run.sh), each
oracle directory's <kernel>/summary.csv (the per-(loop, U) configs, and loop
combinations if any), and each session's <kernel>/<summary> for the configs
named by <template> with {m} the model. Writes <dir>/loops.csv, kernels.csv
and cdf.csv, and the Markdown tables to stdout.

Headroom captured is (t_O3 - t_adv) / (t_O3 - t_oracle), computed on ratios to
-O3: (1 - r_adv) / (1 - r_oracle). It is only defined where the oracle beats
-O3 with its whole 95% CI below 1; elsewhere the denominator is 0, negative or
noise, and the status column says which.
- Per loop: from the first oracle directory's summary.csv alone (one session).
  r_adv is the L<loop>-U<U*> config's ratio, or 1 if the loop kept -O3's
  choice; r_oracle the fastest L<loop>-U config.
- Per kernel: r_oracle is the fastest config with CI below 1 in any oracle
  directory (single loops or combinations); r_adv the decisions config in a
  session, timed separately from the oracle.
"""
import argparse
import csv
import math
from collections import defaultdict
from pathlib import Path

MODELS = ["mca", "ithemal", "ithemal-147", "uica", "uica-skl"]


def read(path: Path) -> list:
    with path.open() as f:
        return list(csv.DictReader(f))


def write(path: Path, rows: list) -> None:
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


def num(s: str):
    return int(s) if s.lstrip("-").isdigit() else s


def fmt(x, spec=".3f") -> str:
    return "" if x is None else format(x, spec)


def headroom(r_adv: float, r_oracle: float, ci_hi: float) -> tuple:
    if r_oracle >= 1:
        return None, "O3 fastest"
    if ci_hi >= 1:
        return None, "within noise"
    return (1 - r_adv) / (1 - r_oracle), "defined"


def per_loop(root: Path, oracle: Path) -> list:
    # Every timed loop's configs: U -> (ratio, ci_hi), from one oracle session.
    timed = defaultdict(dict)
    for kdir in sorted(p for p in oracle.iterdir() if (p / "summary.csv").exists()):
        for r in read(kdir / "summary.csv"):
            if r["loop"] and not r.get("combo") and r["median_s"]:
                timed[(kdir.name, int(r["loop"]))][int(r["U"])] = (
                    float(r["ratio_to_O3"]), float(r["ci_hi"]))
    rows = []
    for m in MODELS:
        taus = {(r["kernel"], int(r["loop"])): r for r in read(root / "tau" / f"{m}.csv")}
        agree = {(r["bench"], int(r["loop"])): r for r in read(root / "agree" / f"{m}.csv")}
        for key in sorted(timed):
            ratios = timed[key]
            # The measured best U; configs that share an executable tie, and the smaller U wins.
            u_or = min(ratios, key=lambda u: (ratios[u][0], u))
            r_or, ci_hi = ratios[u_or]
            a = agree.get(key)  # none: ithemal-147 has no decisions for jacobi-2d
            u_star = num(a["U_star"]) if a else "kept"
            o3 = num(a["o3_U"]) if a else ""
            r_adv = ratios[u_star][0] if isinstance(u_star, int) else 1.0
            h, status = headroom(r_adv, r_or, ci_hi)
            t = taus.get(key, {})
            if isinstance(u_star, int) and t:
                assert int(t["pred_best_U"]) == u_star, (m, key)
            rows.append({"kernel": key[0], "loop": key[1], "model": m, "o3_U": o3,
                         "U_star": u_star, "U_oracle": u_or,
                         "log2_ratio": (fmt(math.log2(u_star / u_or), ".0f")
                                        if isinstance(u_star, int) else ""),
                         "n": t.get("n", ""), "tau_b": t.get("tau_b", ""),
                         "r_adv": f"{r_adv:.4f}", "r_oracle": f"{r_or:.4f}",
                         "oracle_ci_hi": f"{ci_hi:.4f}", "headroom": fmt(h),
                         "headroom_status": status})
    return rows


def best_oracle(oracles: list, kernel: str) -> tuple:
    """(fastest config with CI below 1, or None; fastest config by median)."""
    cands = []
    for o in oracles:
        path = o / kernel / "summary.csv"
        if path.exists():
            cands += [(float(r["ratio_to_O3"]), float(r["ci_hi"]), r["config"], o.name)
                      for r in read(path) if (r["loop"] or r.get("combo")) and r["median_s"]]
    sig = [c for c in cands if c[1] < 1]
    return (min(sig) if sig else None), min(cands)


def per_kernel(oracles: list, sessions: list) -> list:
    rows = []
    for name, sdir, summary, template in sessions:
        for kdir in sorted(p for p in sdir.iterdir() if (p / summary).exists()):
            sig, best = best_oracle(oracles, kdir.name)
            configs = {r["config"]: r for r in read(kdir / summary)}
            for m in MODELS + ["oracle"]:
                r = configs.get(template.replace("{m}", m)) or configs.get(f"decisions-{m}")
                if r is None or not r["median_s"]:
                    continue
                r_adv = float(r["ratio_to_O3"])
                o = sig or best
                h, status = headroom(r_adv, o[0], o[1])
                rows.append({"session": name, "kernel": kdir.name, "model": m,
                             "r_adv": f"{r_adv:.4f}", "ci_lo": r["ci_lo"], "ci_hi": r["ci_hi"],
                             "r_oracle": f"{o[0]:.4f}", "oracle_ci_hi": f"{o[1]:.4f}",
                             "oracle_config": o[2], "oracle_dir": o[3],
                             "headroom": fmt(h), "headroom_status": status})
    return rows


def pooled_tau(rows: list):
    c = d = ux = uy = 0
    for r in rows:
        pairs = int(r["n"]) * (int(r["n"]) - 1) // 2
        c, d = c + int(r["concordant"]), d + int(r["discordant"])
        ux, uy = ux + pairs - int(r["tied_pred"]), uy + pairs - int(r["tied_meas"])
    return (c - d) / math.sqrt(ux * uy) if ux and uy else None


def headroom_summary(rows: list) -> str:
    """Pooled, sum(1 - r_adv) / sum(1 - r_oracle), and the median, over the
    rows where headroom is defined; their count in parentheses."""
    defined = [r for r in rows if r["headroom_status"] == "defined"]
    if not defined:
        return "– (0)"
    num_ = sum(1 - float(r["r_adv"]) for r in defined)
    den = sum(1 - float(r["r_oracle"]) for r in defined)
    hs = sorted(float(r["headroom"]) for r in defined)
    med = (hs[(len(hs) - 1) // 2] + hs[len(hs) // 2]) / 2
    return f"{num_ / den:.2f} / {med:.2f} ({len(defined)})"


def cdf(loops: list) -> list:
    rows = []
    for m in ["-O3"] + MODELS:
        xs = []
        for r in loops:
            if r["model"] != (m if m != "-O3" else "mca"):
                continue
            u = r["o3_U"] if m == "-O3" else r["U_star"]
            if isinstance(u, int):
                xs.append(math.log2(u / r["U_oracle"]))
        for x in sorted(set(xs)):
            k = sum(v <= x for v in xs)
            rows.append({"model": m, "log2_ratio": f"{x:.3f}", "loops": k, "of": len(xs),
                         "cum_fraction": f"{k / len(xs):.4f}"})
    return rows


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("dir", type=Path)
    p.add_argument("--oracle", type=Path, action="append", required=True)
    p.add_argument("--session", action="append", default=[])
    a = p.parse_args()
    sessions = []
    for s in a.session:
        name, rest = s.split("=", 1)
        sdir, summary, template = rest.split(":")
        sessions.append((name, Path(sdir), summary, template))

    loops = per_loop(a.dir, a.oracle[0])
    kernels = per_kernel(a.oracle, sessions)
    write(a.dir / "loops.csv", loops)
    write(a.dir / "kernels.csv", kernels)
    write(a.dir / "cdf.csv", cdf(loops))

    def kernel_cells(m):
        cells = []
        for s in sessions:
            mine = [r for r in kernels if r["session"] == s[0] and r["model"] == m]
            cells.append(headroom_summary(mine) if mine else "not timed")
        return cells

    def u_cells(rows, key):
        """U = the measured best U, and |log2(U / best U)| <= 1."""
        decided = [r for r in rows if isinstance(r[key], int)]
        best = sum(r[key] == r["U_oracle"] for r in decided)
        near = sum(abs(math.log2(r[key] / r["U_oracle"])) <= 1 for r in decided)
        return [f"{len(decided)} of {len(rows)}", f"{best} ({100 * best / len(decided):.0f}%)",
                f"{near} ({100 * near / len(decided):.0f}%)"]

    print("| model | τ loops | τ undefined | mean τ-b | pooled τ-b | decided | U* = best U "
          "| within 2× | U* = -O3 | headroom, loops | "
          + " | ".join(f"headroom, kernels ({s[0]})" for s in sessions) + " |")
    print("| :-- |" + " --: |" * (9 + len(sessions)))
    for m in MODELS:
        mine = [r for r in loops if r["model"] == m]
        taus = read(a.dir / "tau" / f"{m}.csv")
        defined = [float(r["tau_b"]) for r in taus if r["tau_b"]]
        both = [r for r in mine if isinstance(r["U_star"], int) and isinstance(r["o3_U"], int)]
        same = sum(r["U_star"] == r["o3_U"] for r in both)
        pt = pooled_tau(taus)
        cells = [f"{len(taus)}", f"{len(taus) - len(defined)}",
                 fmt(sum(defined) / len(defined)) if defined else "–",
                 "–" if pt is None else fmt(pt)] + u_cells(mine, "U_star") + [
                 f"{same} of {len(both)} ({100 * same / len(both):.0f}%)",
                 headroom_summary(mine)] + kernel_cells(m)
        print(f"| {m} | " + " | ".join(cells) + " |")
    o3 = [r for r in loops if r["model"] == "mca"]
    print("| `-O3` | | | | | " + " | ".join(u_cells(o3, "o3_U")) + " | | 0 |"
          + " |" * len(sessions))
    print("| oracle, re-timed | | | | | | | | | | " + " | ".join(kernel_cells("oracle")) + " |")

    print("\nPer-loop headroom status (the same for every model):")
    status = defaultdict(int)
    for r in loops:
        if r["model"] == "mca":
            status[r["headroom_status"]] += 1
    print(", ".join(f"{k}: {v}" for k, v in sorted(status.items())))

    print("\nPer-kernel headroom status, per session:")
    for s in sessions:
        ks = {}
        for r in kernels:
            if r["session"] == s[0]:
                ks[r["kernel"]] = r["headroom_status"]
        counts = defaultdict(int)
        for v in ks.values():
            counts[v] += 1
        print(f"- {s[0]}: " + ", ".join(f"{k}: {v}" for k, v in sorted(counts.items())))

    print("\nPer-loop headroom captured, where defined (r = ratio to -O3 in the oracle session):")
    print("\n| kernel | loop | `-O3` U | best U (r) | " + " | ".join(MODELS) + " |")
    print("| :-- | --: | --: | :-- |" + " :-- |" * len(MODELS))
    for key in sorted({(r["kernel"], r["loop"]) for r in loops
                       if r["headroom_status"] == "defined"}):
        rs = {r["model"]: r for r in loops if (r["kernel"], r["loop"]) == key}
        r0 = rs["mca"]
        print(f"| {key[0]} | {key[1]} | {r0['o3_U']} | {r0['U_oracle']} ({r0['r_oracle']}) | "
              + " | ".join(f"U{rs[m]['U_star']}: {rs[m]['headroom']}" for m in MODELS) + " |")

    for s in sessions:
        mine = [r for r in kernels if r["session"] == s[0]]
        ms = [m for m in MODELS + ["oracle"] if any(r["model"] == m for r in mine)]
        print(f"\nPer-kernel headroom captured, where defined, {s[0]} session "
              "(r_oracle from the oracle sessions):")
        print("\n| kernel | oracle config (r) | " + " | ".join(ms) + " |")
        print("| :-- | :-- |" + " --: |" * len(ms))
        for k in sorted({r["kernel"] for r in mine if r["headroom_status"] == "defined"}):
            rs = {r["model"]: r for r in mine if r["kernel"] == k}
            r0 = next(iter(rs.values()))
            print(f"| {k} | {r0['oracle_config']} ({r0['r_oracle']}) | "
                  + " | ".join(rs[m]["headroom"] if m in rs else "–" for m in ms) + " |")


if __name__ == "__main__":
    main()
