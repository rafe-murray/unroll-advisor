"""Basic-block throughput models.

Every model answers the BHive question: how many cycles does one iteration of
this block take when it runs repeatedly in steady state, with L1-resident data?
"""

from __future__ import annotations

import re

from .toolchain import BLOCK_TRIPLE, Toolchain


class ThroughputModel:
    name = "?"

    def __init__(self, tc: Toolchain):
        self.tc = tc

    def check(self) -> None:
        """Raise if the model cannot run here; called once before a sweep."""

    def predict(self, asm: str, encoding: bytes) -> float:
        """Steady-state cycles per iteration of the block.

        `asm` is AT&T syntax, one instruction per line, ending with the loop's
        branch; `encoding` is the same block as x86-64 machine code.
        """
        raise NotImplementedError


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
    """Ithemal's BHive-trained Skylake model (proposal §4).

    STUB: the Ithemal setup (Docker image, model weights from
    ithemal/Ithemal-models) is being done separately; see ../ithemal/. Fill in
    check() and predict() once it can score a block. Both forms of the block
    are passed in, so use whichever input Ithemal's predictor takes.
    """
    name = "ithemal"

    def check(self) -> None:
        raise NotImplementedError("the Ithemal model is a stub until ithemal/ is set up")

    def predict(self, asm: str, encoding: bytes) -> float:
        raise NotImplementedError("the Ithemal model is a stub until ithemal/ is set up")


MODELS = {m.name: m for m in (LlvmMca, Ithemal)}
