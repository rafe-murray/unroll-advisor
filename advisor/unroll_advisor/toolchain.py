"""Locating and running the LLVM tools and the UnrollAdvisor plugin."""

from __future__ import annotations

import os
import shutil
import subprocess
import sys
import time
from dataclasses import dataclass
from pathlib import Path

ADVISOR_DIR = Path(__file__).resolve().parent.parent
DEFAULT_PLUGIN = ADVISOR_DIR / "plugin" / "build" / "UnrollAdvisor.so"

# Blocks are scored and encoded as ELF whatever the target: x86 timing does not
# depend on the object format, and Mach-O's L-prefixed labels would be
# undefined assembler-local symbols in a lone block.
BLOCK_TRIPLE = "x86_64-unknown-linux-gnu"


def default_llvm_bin() -> Path:
    if "LLVM_BIN" in os.environ:
        return Path(os.environ["LLVM_BIN"])
    opt = shutil.which("opt")
    if opt is None:
        sys.exit("cannot find LLVM: put its bin/ on PATH or set LLVM_BIN")
    return Path(opt).parent


@dataclass
class Toolchain:
    llvm_bin: Path
    plugin: Path
    target: str  # target triple for every compile, e.g. x86_64-unknown-linux-gnu
    mcpu: str  # e.g. cascadelake
    verbose: bool = False

    def tool(self, name: str) -> str:
        return str(self.llvm_bin / name)

    def run(self, args: list, stdout=None) -> float:
        """Run a command, failing loudly; returns its wall-clock time in seconds."""
        args = [str(a) for a in args]
        if self.verbose:
            print("+ " + " ".join(args), file=sys.stderr)
        t0 = time.perf_counter()
        proc = subprocess.run(args, stdout=stdout or subprocess.PIPE,
                              stderr=subprocess.PIPE, text=True)
        elapsed = time.perf_counter() - t0
        if proc.returncode != 0:
            sys.exit(f"command failed ({proc.returncode}): {' '.join(args)}\n{proc.stderr}")
        return elapsed

    def output(self, args: list, input: str | None = None) -> str:
        args = [str(a) for a in args]
        proc = subprocess.run(args, input=input, capture_output=True, text=True)
        if proc.returncode != 0:
            raise RuntimeError(f"{' '.join(args)}: {proc.stderr.strip()}")
        return proc.stdout

    def check(self) -> None:
        for name in ("clang", "opt", "llc", "llvm-link", "llvm-mca", "llvm-mc",
                     "llvm-objcopy", "llvm-size"):
            if not (self.llvm_bin / name).exists():
                sys.exit(f"missing {name} in {self.llvm_bin}")
        if not self.plugin.exists():
            sys.exit(f"missing plugin {self.plugin}; build it with cmake (see README)")
