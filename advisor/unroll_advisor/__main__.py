"""Command line: python3 -m unroll_advisor {sweep,decide,build,run} ..."""

from __future__ import annotations

import argparse
from pathlib import Path

from . import advisor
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
        sp.add_argument("--src", nargs="+", help="advised sources (instead of --polybench)")
        sp.add_argument("--extra", nargs="*", default=[], help="support sources, plain -O3")
        sp.add_argument("--cflags", default="")
        sp.add_argument("--ldflags", default="")
        sp.add_argument("--target", default="x86_64-unknown-linux-gnu")
        sp.add_argument("--mcpu", default="cascadelake")
        sp.add_argument("--factors", default="1,2,4,8,16")
        sp.add_argument("--models", default="mca", help="comma-separated: mca, ithemal")

    def add_decide_args(sp, out_positional=True):
        if out_positional:
            sp.add_argument("out", type=Path)
        sp.add_argument("--model", default="mca")
        sp.add_argument("--lambda", dest="lam", type=float, default=0.0,
                        help="size penalty, cycles per byte of loop body")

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
        elif args.src:
            bench = Benchmark.from_args(args.src, args.extra, args.cflags, args.ldflags)
        else:
            p.error("give --polybench/--kernel or --src")
        cfg = Config(bench, args.target, args.mcpu,
                     [int(u) for u in args.factors.split(",")])
        tc = toolchain(cfg.target, cfg.mcpu)
        print(advisor.sweep(tc, cfg, args.out, advisor.make_models(tc, args.models.split(","))))
        if args.cmd == "run":
            decisions = advisor.decide(args.out, args.model, args.lam)
            print(decisions)
            if args.exe:
                advisor.build(tc, cfg, args.out, decisions, args.exe)
    elif args.cmd == "decide":
        print(advisor.decide(args.out, args.model, args.lam))
    elif args.cmd == "build":
        cfg = Config.load(args.out)
        advisor.build(toolchain(cfg.target, cfg.mcpu), cfg, args.out,
                      args.decisions.resolve() if args.decisions else None, args.exe)


if __name__ == "__main__":
    main()
