#!/usr/bin/env python3
"""Score x86-64 basic blocks with uiCA.

usage: predict.py ARCH < blocks.hex

Reads hex-encoded blocks, one per line, and prints '<hex>,<cycles per
iteration>' for each, in uiCA's default settings (alignment offset 0, 'diff'
initial registers). uiCA's own -TPonly rounds to two decimals; this calls
runSimulation directly for the full value. Blocks uiCA would get wrong print a
reason instead of a number: 'undecodable' when ARCH lacks an instruction's ISA
extension (AVX-512 on SKL), 'unknown' when an instruction is missing from
uiCA's tables, which it would simulate as zero uops. Blocks are scored in
parallel, one process per core.
"""

import os
import sys
import tempfile
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

UICA = Path(__file__).resolve().parent.parent / "third_party" / "uiCA"
sys.path.insert(0, str(UICA))


def score(arch: str, hexblock: str) -> str:
    import uiCA
    from instructions import UnknownInstr
    from microArchConfigs import MicroArchConfigs
    cfg = MicroArchConfigs[arch]
    with tempfile.NamedTemporaryFile(suffix=".bin") as f:
        f.write(bytes.fromhex(hexblock))
        f.flush()
        disas = uiCA.xed.disasFile(f.name, chip=cfg.XEDName, raw=True, useIACAMarkers=False)
        full = uiCA.xed.disasFile(f.name, chip="ALL", raw=True, useIACAMarkers=False)
    # XED skips bytes it cannot decode for this chip, or decodes them as other
    # instructions (EVEX on client Skylake), instead of failing.
    if [i["opcode"] for i in disas] != [i["opcode"] for i in full]:
        return "undecodable"
    data = uiCA.importlib.import_module(f"instrData.{cfg.name}_data")
    if any(isinstance(i, UnknownInstr) for i in uiCA.getInstructions(disas, cfg, data, 0)):
        return "unknown"
    return repr(uiCA.runSimulation(disas, cfg, 0, "diff", False, False, False, 10, 500))


def quiet_stdout() -> None:
    # XED writes decode errors to fd 1 from C (every EVEX block on SKL), which
    # would interleave with, and corrupt, the result lines the parent prints.
    os.dup2(2, 1)


def main() -> None:
    if len(sys.argv) != 2:
        sys.exit(f"usage: {sys.argv[0]} ARCH < blocks.hex")
    arch = sys.argv[1]
    blocks = [line.strip() for line in sys.stdin if line.strip()]
    with ProcessPoolExecutor(os.cpu_count(), initializer=quiet_stdout) as pool:
        for h, tp in zip(blocks, pool.map(score, [arch] * len(blocks), blocks)):
            print(f"{h},{tp}", flush=True)


if __name__ == "__main__":
    main()
