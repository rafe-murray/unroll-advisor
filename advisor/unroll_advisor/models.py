"""Basic-block throughput models.

Every model answers the BHive question: how many cycles does one iteration of
this block take when it runs repeatedly in steady state, with L1-resident data?
"""

from __future__ import annotations

import re
import subprocess
import tempfile
from pathlib import Path

from .asmblocks import encode
from .toolchain import ADVISOR_DIR, BLOCK_TRIPLE, Toolchain


class ModelUnavailable(Exception):
    """The model cannot run on this machine."""


class ThroughputModel:
    name = "?"

    def __init__(self, tc: Toolchain):
        self.tc = tc

    def check(self) -> None:
        """Raise ModelUnavailable if the model cannot run here; called once
        before a sweep."""

    def predict(self, asm: str, encoding: bytes) -> float | None:
        """Steady-state cycles per iteration of the block, or None if the model
        cannot score it.

        `asm` is AT&T syntax, one instruction per line, ending with the loop's
        branch; `encoding` is the same block as x86-64 machine code.
        """
        raise NotImplementedError

    def predict_all(self, blocks: list) -> list:
        """predict() over (asm, encoding) pairs; override to batch."""
        return [self.predict(asm, enc) for asm, enc in blocks]


class LlvmMca(ThroughputModel):
    name = "mca"
    # Steady state is the slope between two runs, which cancels the pipeline
    # fill that would otherwise make larger blocks look cheaper per iteration.
    iterations = (100, 600)

    def predict(self, asm: str, encoding: bytes) -> float:
        lo, hi = (self._total_cycles(asm, n) for n in self.iterations)
        return (hi - lo) / (self.iterations[1] - self.iterations[0])

    def _total_cycles(self, asm: str, iterations: int) -> int:
        out = self.tc.output([self.tc.tool("llvm-mca"), f"-mtriple={BLOCK_TRIPLE}",
                              f"-mcpu={self.tc.mcpu}", f"-iterations={iterations}",
                              "--all-views=false", "--summary-view", "-"], input=asm)
        m = re.search(r"^Total Cycles:\s+(\d+)", out, re.M)
        if not m:
            raise RuntimeError(f"unexpected llvm-mca output:\n{out}")
        return int(m.group(1))


class Ithemal(ThroughputModel):
    """Ithemal's BHive-trained Skylake model (proposal §4), run through
    ../ithemal/predict.sh in the ithemal:skl Docker image.

    BHive blocks contain no branches (the harness unrolls them), so the loop's
    jumps are stripped and the rest re-encoded before scoring. The tokenizer
    (DynamoRIO 7.0) cannot decode EVEX, so AVX-512-encoded blocks come back
    unscored. Starting the container dominates the cost, so a sweep scores all
    of its blocks in one predict.sh call.
    """
    name = "ithemal"
    script = ADVISOR_DIR.parent / "ithemal" / "predict.sh"
    image = "ithemal:skl"
    weights = ADVISOR_DIR.parent / "third_party" / "Ithemal-models" / "bhive" / "skl.mdl"

    def check(self) -> None:
        if not self.weights.exists():
            raise ModelUnavailable(f"missing {self.weights}; run ithemal/setup.sh")
        try:
            subprocess.run(["docker", "image", "inspect", self.image],
                           capture_output=True, check=True)
        except (OSError, subprocess.CalledProcessError):
            raise ModelUnavailable(f"no Docker image {self.image}; run ithemal/setup.sh")

    def predict(self, asm: str, encoding: bytes) -> float | None:
        return self.predict_all([(asm, encoding)])[0]

    def predict_all(self, blocks: list) -> list:
        with tempfile.TemporaryDirectory() as tmp:
            hexes = [self._bhive_hex(asm, Path(tmp)) for asm, _ in blocks]
        todo = sorted({h for h in hexes if h})
        if not todo:
            return [None] * len(hexes)
        out = subprocess.run([str(self.script), "skl"], input="\n".join(todo) + "\n",
                             capture_output=True, text=True)
        cycles: dict = {}
        for line in out.stdout.splitlines():
            h, _, pred = line.rpartition(",")
            # BHive units: cycles per 100 iterations
            cycles[h] = None if pred == "fail" else float(pred) / 100
        # predict.sh exits 0 even when its workers die (e.g. missing weights),
        # so a block with no line at all means the predictor broke, not that
        # the block is outside Ithemal's coverage.
        missing = [h for h in todo if h not in cycles]
        if out.returncode != 0 or missing:
            raise RuntimeError(f"{self.script}: no prediction for {len(missing)} of "
                               f"{len(todo)} blocks\n{out.stderr.strip()[-2000:]}")
        return [cycles.get(h) for h in hexes]

    def _bhive_hex(self, asm: str, workdir: Path) -> str:
        body = "".join(line + "\n" for line in asm.splitlines() if not _JUMP.match(line))
        return encode(self.tc, body, workdir).hex() if body else ""


_JUMP = re.compile(r"^\s*j[a-z]*\b")

MODELS = {m.name: m for m in (LlvmMca, Ithemal)}
