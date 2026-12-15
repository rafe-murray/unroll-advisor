"""Command line: python3 -m unroll_advisor {sweep,decide,build,run,coverage,oracle,tau,agree,tsvc} ..."""

from __future__ import annotations

import argparse
import shlex
from pathlib import Path

from . import advisor, agreement, coverage, kendall, oracle, tsvc
from .pipeline import Benchmark, Config
from .toolchain import DEFAULT_PLUGIN, Toolchain, default_llvm_bin


def main() -> None:
    p = argparse.ArgumentParser(prog="unroll_advisor", description=__doc__)
    p.add_argument("--llvm-bin", type=Path, help="LLVM bin/ (default: $LLVM_BIN, then PATH)")
    p.add_argument("--plugin", type=Path, default=DEFAULT_PLUGIN)
    p.add_argument("-v", "--verbose", action="store_true", help="echo every command")
    sub = p.add_subparsers(dest="cmd", required=True)

    def add_sweep_args(sp):
        sp.add_argument("-o", "--out", type=Path, required=True, help="work directory")
        sp.add_argument("--polybench", type=Path, help="PolyBench/C root")
        sp.add_argument("--kernel", help="PolyBench kernel, e.g. gemm")
        sp.add_argument("--dataset", default="LARGE")
        sp.add_argument("--tsvc", type=Path, help="llvm-test-suite's MultiSource/Benchmarks/TSVC")
        sp.add_argument("--program", help="TSVC program, e.g. Searching-dbl")
        sp.add_argument("--src", nargs="+", help="advised sources (instead of --polybench)")
        sp.add_argument("--extra", nargs="*", default=[], help="support sources, plain -O3")
        sp.add_argument("--cflags", default="",
                        help="with --polybench/--tsvc: added to the benchmark's own flags")
        sp.add_argument("--ldflags", default="")
        sp.add_argument("--name", help="benchmark name (default: --kernel, or the first --src's stem)")
        sp.add_argument("--target", default="x86_64-unknown-linux-gnu")
        sp.add_argument("--mcpu", default="cascadelake")
        sp.add_argument("--factors", default="1,2,4,8,16")
        sp.add_argument("--models", default="mca",
                        help="comma-separated: mca, ithemal, ithemal-147, uica, uica-skl")

    def add_decide_args(sp, out_positional=True):
        if out_positional:
            sp.add_argument("out", type=Path)
        sp.add_argument("--model", default="mca")
        sp.add_argument("--lambda", dest="lam", type=float, default=0.0,
                        help="size penalty: cycles per source iteration, per byte of main body")

    add_sweep_args(sub.add_parser("sweep", help="compile variants and score loop bodies"))
    add_decide_args(sub.add_parser("decide", help="pick U* per loop from predictions.csv"))
    b = sub.add_parser("build", help="compile an executable with a decisions file")
    b.add_argument("out", type=Path)
    b.add_argument("--decisions", type=Path, help="omit for the driver's plain -O3")
    b.add_argument("-e", "--exe", type=Path, required=True)
    r = sub.add_parser("run", help="sweep, decide and build in one go")
    add_sweep_args(r)
    add_decide_args(r, out_positional=False)
    r.add_argument("-e", "--exe", type=Path, help="also build this executable")
    c = sub.add_parser("coverage", help="per model: bodies scored, unscored (EVEX or not), "
                       "out of range, and saturated")
    c.add_argument("outs", nargs="+", type=Path, help="sweep output directories")
    c.add_argument("--csv", type=Path, help="default: <out>/coverage.csv for a single sweep")
    o = sub.add_parser("oracle", help="time each loop at each U (after a sweep)")
    osub = o.add_subparsers(dest="ocmd", required=True)
    ob = osub.add_parser("build", help="one executable per (loop, U), plus O3 and nounroll")
    ob.add_argument("--functions", help="regex for the loops' functions (default: ^kernel_ "
                    "if there are any, else all)")
    ob.add_argument("--decisions", nargs="*", default=[], type=Path,
                    help="also build these decisions files (e.g. an advisor's) as configs")
    ob.add_argument("--max-combos", type=int, default=64,
                    help="time every combination of U across a function's loops when there "
                    "are at most this many (default 64); 0 for the per-loop oracle only")
    ob.add_argument("--no-sweep", action="store_true",
                    help="build only O3, nounroll and the --decisions files (e.g. a lambda sweep)")
    osub.add_parser("check", help="compare every config's output with -O0 (PolyBench, MEDIUM)")
    ot = osub.add_parser("time", help="interleaved, pinned timing runs; resumable")
    ot.add_argument("--rounds", type=int, default=30)
    ot.add_argument("--cpu", type=int, default=3, help="taskset core; -1 to not pin")
    ot.add_argument("--only", help="regex: time only matching configs")
    or_ = osub.add_parser("report", help="medians, CIs, best U per loop, decisions-oracle.txt")
    or_.add_argument("--max-load", type=float, help="drop runs taken above this load average")
    for sp in (ob, osub.choices["check"], ot, or_):
        sp.add_argument("out", type=Path)
    for sp in (ot, or_):
        sp.add_argument("--runs", default="runs.csv", help="runs file in <out>/oracle/")
        sp.add_argument("--seed", type=int, default=578)
    t = sub.add_parser("tau", help="Kendall tau of predicted cycles against measured time, "
                       "per loop across U (after an oracle report)")
    t.add_argument("outs", nargs="+", type=Path,
                   help="work directories, or committed results directories")
    t.add_argument("--model", action="append", dest="models",
                   help="repeatable (default: every model in predictions.csv)")
    t.add_argument("--csv", type=Path, help="also write the per-loop rows here")
    t.add_argument("--timings", type=Path, help="read each benchmark's summary.csv from "
                   "<TIMINGS>/<bench>/ (another sweep with the same loops.json)")
    a = sub.add_parser("agree", help="confusion matrix of U* against -O3's choice")
    a.add_argument("outs", type=Path, nargs="+", help="sweep directories, pooled")
    add_decide_args(a, out_positional=False)
    a.add_argument("--functions", default="", help="regex for the loops' functions (default: all)")
    a.add_argument("--csv", type=Path, help="also write one row per loop here")
    a.add_argument("--o3-from", type=Path, help="take -O3's factors from "
                   "<O3_FROM>/<bench>/predictions.csv (another sweep with the same loops.json)")
    t = sub.add_parser("tsvc", help="time each TSVC test at each U (after a --tsvc sweep)")
    tsub = t.add_subparsers(dest="tcmd", required=True)
    tb = tsub.add_parser("build", help="O3 and U1..U16 (every kernel loop at U)")
    tb.add_argument("--decisions", nargs="*", default=[], type=Path,
                    help="also build these decisions files (e.g. an advisor's) as configs")
    tsub.add_parser("check", help="compare every config's output with the reference output")
    tt = tsub.add_parser("time", help="interleaved, pinned timing runs; resumable")
    tt.add_argument("--rounds", type=int, default=30)
    tt.add_argument("--cpu", type=int, default=3, help="taskset core; -1 to not pin")
    tt.add_argument("--only", help="regex: time only matching configs")
    tr = tsub.add_parser("report", help="per-test medians and CIs, decisions-oracle.txt")
    tr.add_argument("--max-load", type=float, help="drop runs taken above this load average")
    for sp in (tb, tsub.choices["check"], tt, tr):
        sp.add_argument("out", type=Path)
    for sp in (tt, tr):
        sp.add_argument("--runs", default="runs.csv", help="runs file in <out>/oracle/")
        sp.add_argument("--seed", type=int, default=578)
    args = p.parse_args()

    def toolchain(target: str, mcpu: str) -> Toolchain:
        tc = Toolchain(args.llvm_bin or default_llvm_bin(), args.plugin.resolve(),
                       target, mcpu, args.verbose)
        tc.check()
        return tc

    if args.cmd in ("sweep", "run"):
        if args.polybench:
            if not args.kernel:
                p.error("--polybench needs --kernel")
            bench = Benchmark.polybench(args.polybench, args.kernel, args.dataset)
        elif args.tsvc:
            if not args.program:
                p.error("--tsvc needs --program")
            bench = Benchmark.tsvc(args.tsvc, args.program)
        elif args.src:
            bench = Benchmark.from_args(args.src, args.extra, args.cflags, args.ldflags)
        else:
            p.error("give --polybench/--kernel, --tsvc/--program or --src")
        if args.polybench or args.tsvc:
            # E.g. -fsanitize=undefined. Kept in config.json, so build and check use them too.
            bench.cflags += shlex.split(args.cflags)
            bench.ldflags += shlex.split(args.ldflags)
        if args.name:
            bench.name = args.name
        cfg = Config(bench, args.target, args.mcpu,
                     [int(u) for u in args.factors.split(",")])
        tc = toolchain(cfg.target, cfg.mcpu)
        print(advisor.sweep(tc, cfg, args.out, advisor.make_models(tc, args.models.split(","))))
        if args.cmd == "run":
            decisions = advisor.decide(args.out, args.model, args.lam)
            print(decisions)
            if args.exe:
                advisor.build(tc, cfg, args.out, decisions, args.exe)
    elif args.cmd == "oracle":
        out = args.out.resolve()
        if args.ocmd == "time":
            print(oracle.time_configs(out, args.rounds, None if args.cpu < 0 else args.cpu,
                                      args.seed, args.only, args.runs))
        elif args.ocmd == "report":
            print(oracle.report(out, args.runs, args.max_load, args.seed))
        else:
            cfg = Config.load(out)
            tc = toolchain(cfg.target, cfg.mcpu)
            if args.ocmd == "build":
                print(oracle.build(tc, cfg, out, args.functions, args.decisions,
                                   args.max_combos, not args.no_sweep))
            else:
                print(oracle.check(tc, cfg, out))
    elif args.cmd == "tsvc":
        out = args.out.resolve()
        cfg = Config.load(out)
        if args.tcmd == "time":
            print(tsvc.time_configs(cfg, out, args.rounds, None if args.cpu < 0 else args.cpu,
                                    args.seed, args.only, args.runs))
        elif args.tcmd == "report":
            print(tsvc.report(cfg, out, args.runs, args.max_load, args.seed))
        elif args.tcmd == "check":
            print(tsvc.check(cfg, out))
        else:
            print(tsvc.build(toolchain(cfg.target, cfg.mcpu), cfg, out, args.decisions))
    elif args.cmd == "coverage":
        if not args.csv and len(args.outs) > 1:
            p.error("give --csv for several sweeps")
        print(coverage.coverage(args.outs, args.csv or args.outs[0] / "coverage.csv"))
    elif args.cmd == "tau":
        kendall.report(args.outs, args.models, args.csv, args.timings)
    elif args.cmd == "agree":
        print(agreement.agreement(args.outs, args.model, args.lam, args.functions, args.csv,
                                        args.o3_from))
    elif args.cmd == "decide":
        print(advisor.decide(args.out, args.model, args.lam))
    elif args.cmd == "build":
        cfg = Config.load(args.out)
        advisor.build(toolchain(cfg.target, cfg.mcpu), cfg, args.out,
                      args.decisions.resolve() if args.decisions else None, args.exe)


if __name__ == "__main__":
    main()
