"""Compilation steps: frontend -> tag -> -O3 with apply and mark -> llc -> link.

The advised sources go through clang's frontend only and are linked into one
module, so every variant is optimized by `opt -passes=default<O3>` and lowered
by `llc` from the same tagged IR. Support code (e.g. polybench.c) is compiled
normally with `clang -O3` and only linked in.
"""

from __future__ import annotations

import json
import re
import shlex
from dataclasses import asdict, dataclass, field
from pathlib import Path

from .toolchain import Toolchain


@dataclass
class Benchmark:
    name: str
    srcs: list  # advised sources, linked into one module
    extra: list = field(default_factory=list)  # compiled normally, linked in
    cflags: list = field(default_factory=list)
    ldflags: list = field(default_factory=list)

    @classmethod
    def polybench(cls, root: Path, kernel: str, dataset: str) -> "Benchmark":
        root = root.resolve()
        matches = [p for p in root.rglob(f"{kernel}.c") if p.parent.name == kernel]
        if len(matches) != 1:
            raise SystemExit(f"expected one {kernel}/{kernel}.c under {root}, found {matches}")
        src = matches[0]
        return cls(
            name=kernel,
            srcs=[str(src)],
            extra=[str(root / "utilities" / "polybench.c")],
            # Same flags for sweep and build: POLYBENCH_TIME changes main(),
            # which the kernel is inlined into.
            cflags=[f"-I{root / 'utilities'}", f"-I{src.parent}",
                    f"-D{dataset}_DATASET", "-DPOLYBENCH_TIME"],
            ldflags=["-lm"],
        )

    @classmethod
    def tsvc(cls, root: Path, program: str) -> "Benchmark":
        """A TSVC program from llvm-test-suite's MultiSource/Benchmarks/TSVC,
        built as the suite builds it (tsc.c and dummy.c as separate TUs, C99,
        -lm), plus the per-test timer from harness/tsvc_clock.c."""
        pdir = root.resolve() / program
        if not (pdir / "tsc.c").exists():
            raise SystemExit(f"no {program}/tsc.c under {root}")
        clock = Path(__file__).resolve().parent.parent / "harness" / "tsvc_clock.c"
        return cls(
            name=program,
            srcs=[str(pdir / "tsc.c")],
            extra=[str(pdir / "dummy.c"), str(clock)],
            # Same flags for sweep and build: the timer calls are in the tests.
            cflags=["-std=c99", "-DUSE_CLOCK", "-Dclock=ua_tsvc_clock"],
            ldflags=["-lm"],
        )

    @classmethod
    def from_args(cls, srcs, extra, cflags, ldflags) -> "Benchmark":
        return cls(name=Path(srcs[0]).stem, srcs=[str(Path(s).resolve()) for s in srcs],
                   extra=[str(Path(s).resolve()) for s in extra],
                   cflags=shlex.split(cflags), ldflags=shlex.split(ldflags))


@dataclass
class Config:
    """Everything `decide` and `build` need from a sweep, saved as config.json."""
    bench: Benchmark
    target: str
    mcpu: str
    factors: list

    def save(self, out: Path) -> None:
        (out / "config.json").write_text(json.dumps(asdict(self), indent=2) + "\n")

    @classmethod
    def load(cls, out: Path) -> "Config":
        d = json.loads((out / "config.json").read_text())
        d["bench"] = Benchmark(**d["bench"])
        return cls(**d)


def _clang_base(tc: Toolchain) -> list:
    return [tc.tool("clang"), f"--target={tc.target}", f"-march={tc.mcpu}", "-O3"]


def frontend(tc: Toolchain, bench: Benchmark, out_bc: Path) -> float:
    """Frontend only (no LLVM passes), keeping -O3 function attributes.

    Line tables are kept so extracted blocks can be cross-checked against the
    source loop; they do not change .text.
    """
    parts, elapsed = [], 0.0
    for i, src in enumerate(bench.srcs):
        bc = out_bc.with_name(f"{out_bc.stem}.{i}.bc")
        elapsed += tc.run(_clang_base(tc) + ["-gline-tables-only", *bench.cflags,
                                             "-Xclang", "-disable-llvm-passes",
                                             "-emit-llvm", "-c", src, "-o", bc])
        parts.append(bc)
    elapsed += tc.run([tc.tool("llvm-link"), *parts, "-o", out_bc])
    return elapsed


def tag(tc: Toolchain, pre_bc: Path, tagged_bc: Path, loops_json: Path) -> float:
    return tc.run([tc.tool("opt"), f"-load-pass-plugin={tc.plugin}",
                   f"-unroll-advisor-list={loops_json}", "-passes=unroll-advisor-tag",
                   pre_bc, "-o", tagged_bc])


def advised_pipeline(tc: Toolchain, bc: Path, bench: Benchmark | None = None) -> str:
    """opt's -O3 pipeline with unroll-advisor-trip right before loop-vectorize,
    unroll-advisor-apply right before loop-unroll and unroll-advisor-retag
    right after it.

    Applying counts any earlier would also change the vectorizer's interleave
    count (it backs off when a loop carries unroll metadata) and the full
    unroller. With no decisions the result is bit-identical to default<O3>.

    -fno-vectorize in the benchmark's cflags only reaches clang, which never
    runs these passes, so it is applied here the way clang applies it: the
    loop vectorizer only vectorizes loops whose metadata forces it.
    """
    o3 = tc.output([tc.tool("opt"), "-passes=default<O3>", "-print-pipeline-passes",
                    "-disable-output", bc]).strip()

    def one(name: str) -> str:
        found = re.findall(rf"(?<![\w-]){name}<[^>]*>", o3)
        if len(found) != 1:
            raise SystemExit(f"expected one {name} in the -O3 pipeline, found {found}")
        return found[0]

    vectorize, unroll = one("loop-vectorize"), one("loop-unroll")
    if bench and "-fno-vectorize" in bench.cflags:
        if "no-vectorize-forced-only" not in vectorize:
            raise SystemExit(f"cannot turn off vectorization in {vectorize}")
        o3 = o3.replace(vectorize, vectorize.replace("no-vectorize-forced-only",
                                                     "vectorize-forced-only"))
        vectorize = one("loop-vectorize")
    return (o3.replace(vectorize, f"unroll-advisor-trip,{vectorize}")
            .replace(unroll, f"unroll-advisor-apply,{unroll},unroll-advisor-retag")
            + ",unroll-advisor-mark")


def optimize(tc: Toolchain, pipeline: str, tagged_bc: Path, out_bc: Path, *,
             all_u: int = 0, decisions: Path | None = None, report: Path | None = None,
             remarks: Path | None = None) -> float:
    """-O3 with the given unroll counts applied to tagged loops."""
    args = [tc.tool("opt"), f"-load-pass-plugin={tc.plugin}", f"-passes={pipeline}"]
    if all_u:
        args.append(f"-unroll-advisor-all={all_u}")
    if decisions:
        args.append(f"-unroll-advisor-decisions={decisions}")
    if report:
        args.append(f"-unroll-advisor-report={report}")
    if remarks:
        args += [f"-pass-remarks-output={remarks}", "-pass-remarks-filter=loop-unroll"]
    return tc.run(args + [tagged_bc, "-o", out_bc])


def codegen(tc: Toolchain, bc: Path, out_s: Path) -> float:
    # Verbose asm (llc's default) carries the MachineLoopInfo comments and IR
    # block names that asmblocks.py relies on. PIC matches clang's PIE default.
    return tc.run([tc.tool("llc"), "-O3", f"-mcpu={tc.mcpu}", "-relocation-model=pic",
                   bc, "-o", out_s])


def compile_extra(tc: Toolchain, bench: Benchmark, outdir: Path) -> list:
    objs = []
    for src in bench.extra:
        obj = outdir / (Path(src).stem + ".o")
        tc.run(_clang_base(tc) + bench.cflags + ["-c", src, "-o", obj])
        objs.append(obj)
    return objs


def link(tc: Toolchain, asm: Path, objs: list, bench: Benchmark, exe: Path) -> float:
    return tc.run(_clang_base(tc) + [asm, *objs, *bench.ldflags, "-o", exe])


def text_size(tc: Toolchain, exe: Path) -> int:
    for line in tc.output([tc.tool("llvm-size"), "-A", exe]).splitlines():
        cols = line.split()
        if cols and cols[0] in (".text", "__text"):
            return int(cols[1])
    raise RuntimeError(f"no .text section in {exe}")
