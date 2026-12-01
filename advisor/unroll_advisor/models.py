"""Basic-block throughput models.

Every model answers the BHive question: how many cycles does one iteration of
this block take when it runs repeatedly in steady state, with L1-resident data?
"""

from __future__ import annotations

import re
import subprocess
import sys
import tempfile
from pathlib import Path

from .asmblocks import encode, is_jump
from .toolchain import ADVISOR_DIR, BLOCK_TRIPLE, Toolchain


class ModelUnavailable(Exception):
    """The model cannot run on this machine."""


class OutOfRange:
    """predict()'s answer for a block the model could score but is not meant
    for, as opposed to None, a block it cannot score at all."""

    def __repr__(self) -> str:
        return "OUT_OF_RANGE"


OUT_OF_RANGE = OutOfRange()


class ThroughputModel:
    name = "?"

    def __init__(self, tc: Toolchain):
        self.tc = tc

    def check(self) -> None:
        """Raise ModelUnavailable if the model cannot run here; called once
        before a sweep."""

    def predict(self, asm: str, encoding: bytes) -> float | None:
        """Steady-state cycles per iteration of the block, None if the model
        cannot score it, or OUT_OF_RANGE if the model leaves it out by design.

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

    Jumps are stripped before scoring, as for every BHive-style model (see
    _run_batch). The tokenizer (DynamoRIO 7.0) cannot decode EVEX, so AVX-512-encoded blocks come back
    unscored. Starting the container dominates the cost, so a sweep scores all
    of its blocks in one predict.sh call, and predictions are cached for the
    process, so ithemal and ithemal-147 in one sweep share that call.
    """
    name = "ithemal"
    script = ADVISOR_DIR.parent / "ithemal" / "predict.sh"
    image = "ithemal:skl"
    weights = ADVISOR_DIR.parent / "third_party" / "Ithemal-models" / "bhive" / "skl.mdl"
    _cache: dict = {}  # BHive hex -> cycles per iteration, or None; shared by subclasses
    # Predictions level off here whatever the block: 30, 60 and 100 dependent
    # adds get 20.7, 21.7 and 21.8, gemm's U=8 and U=16 bodies 22.0-22.1.
    ceiling = 22.0

    def check(self) -> None:
        if not self.weights.exists():
            raise ModelUnavailable(f"missing {self.weights}; run ithemal/setup.sh")
        # Not `docker image inspect`: with the containerd image store it looks
        # for the host's platform and misses this amd64-only tag.
        try:
            found = subprocess.run(["docker", "image", "ls", "-q", self.image],
                                   capture_output=True, text=True, check=True).stdout.strip()
        except (OSError, subprocess.CalledProcessError):
            found = ""
        if not found:
            raise ModelUnavailable(f"no Docker image {self.image}; run ithemal/setup.sh")

    def predict(self, asm: str, encoding: bytes) -> float | None:
        return self.predict_all([(asm, encoding)])[0]

    def predict_all(self, blocks: list) -> list:
        hexes = _bhive_hexes(self.tc, blocks)
        return self._predict_hexes(hexes)

    def _predict_hexes(self, hexes: list) -> list:
        todo = [h for h in hexes if h and h not in self._cache]
        preds = _run_hexes([str(self.script), "skl"], todo)
        # BHive units: cycles per 100 iterations
        self._cache.update((h, None if p == "fail" else float(p) / 100)
                           for h, p in zip(todo, preds))
        return [self._cache.get(h) for h in hexes]


class IthemalInRange(Ithemal):
    """Ithemal on blocks within BHive's size range only: at most 147 bytes
    once the jumps are stripped, the 99th percentile of BHive's Skylake
    blocks (median 15). Past that, Ithemal's prediction levels off near 22
    cycles whatever the block's length, so larger bodies are OUT_OF_RANGE,
    and decide picks among the factors whose bodies are in range.
    """
    name = "ithemal-147"
    max_bytes = 147

    def predict_all(self, blocks: list) -> list:
        hexes = _bhive_hexes(self.tc, blocks)
        inside = [h if len(h) // 2 <= self.max_bytes else "" for h in hexes]
        preds = self._predict_hexes(inside)
        return [p if h == i else OUT_OF_RANGE for h, i, p in zip(hexes, inside, preds)]


class UiCA(ThroughputModel):
    """uiCA (proposal §4) for the server's Cascade Lake, at commit 6ebeeab, run
    through ../uica/predict.py.

    Bodies are scored the same way as Ithemal's: jumps stripped, so uiCA
    simulates the block in its unrolled, BHive-style mode instead of as a loop
    (no LSD, no loop-alignment effects). A block comes back unscored if uiCA's
    tables lack one of its instructions, which uiCA would count as zero uops.
    """
    name = "uica"
    arch = "CLX"
    script = ADVISOR_DIR.parent / "uica" / "predict.py"
    root = ADVISOR_DIR.parent / "third_party" / "uiCA"

    def check(self) -> None:
        if not (self.root / "instrData" / f"{self.arch}_data.py").exists():
            raise ModelUnavailable(f"no uiCA {self.arch} tables in {self.root}; "
                                   "run uica/setup.sh")

    def predict(self, asm: str, encoding: bytes) -> float | None:
        return self.predict_all([(asm, encoding)])[0]

    def predict_all(self, blocks: list) -> list:
        preds = _run_batch(self.tc, [sys.executable, str(self.script), self.arch], blocks)
        return [None if p in (None, "unknown", "undecodable") else float(p) for p in preds]


class UiCASkl(UiCA):
    """uiCA on client Skylake, the microarchitecture of Ithemal's BHive training
    data, on the same blocks: the gap to `uica` estimates what the Skylake proxy
    costs (proposal §6, risk 2). Client Skylake has no AVX-512, so EVEX blocks
    come back unscored, as they do for Ithemal."""
    name = "uica-skl"
    arch = "SKL"


def _run_batch(tc: Toolchain, cmd: list, blocks: list) -> list:
    """Score each body's branch-free encoding with a script that reads hex
    blocks on stdin and prints '<hex>,<prediction>' lines. Returns the raw
    prediction strings, None for a body with nothing left to score.

    BHive blocks contain no branches (the harness unrolls them), so the loop's
    jumps are stripped and the rest re-encoded before scoring.
    """
    hexes = _bhive_hexes(tc, blocks)
    todo = sorted({h for h in hexes if h})
    preds = dict(zip(todo, _run_hexes(cmd, todo)))
    return [preds.get(h) for h in hexes]


def _run_hexes(cmd: list, hexes: list) -> list:
    """The raw prediction string for each distinct hex block, in order."""
    todo = sorted(set(hexes))
    if not todo:
        return [None] * len(hexes)
    out = subprocess.run(cmd, input="\n".join(todo) + "\n", capture_output=True, text=True)
    preds: dict = {}
    for line in out.stdout.splitlines():
        h, _, pred = line.rpartition(",")
        preds[h] = pred
    # predict.sh exits 0 even when its workers die (e.g. missing weights), so a
    # block with no line at all means the predictor broke, not that the block
    # is outside the model's coverage.
    missing = [h for h in todo if h not in preds]
    if out.returncode != 0 or missing:
        raise RuntimeError(f"{cmd[-2]}: no prediction for {len(missing)} of "
                           f"{len(todo)} blocks\n{out.stderr.strip()[-2000:]}")
    return [preds[h] for h in hexes]


def _bhive_hexes(tc: Toolchain, blocks: list) -> list:
    with tempfile.TemporaryDirectory() as tmp:
        return [_bhive_hex(tc, asm, Path(tmp)) for asm, _ in blocks]


def _bhive_hex(tc: Toolchain, asm: str, workdir: Path) -> str:
    body = "".join(line + "\n" for line in asm.splitlines() if not is_jump(line))
    return encode(tc, body, workdir).hex() if body else ""


MODELS = {m.name: m for m in (LlvmMca, Ithemal, IthemalInRange, UiCA, UiCASkl)}
