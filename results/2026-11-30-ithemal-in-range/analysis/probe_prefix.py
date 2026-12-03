"""Ithemal and llvm-mca on the first k of the 4-instruction groups of a block,
plus its trailing induction update. Run from advisor/ with PYTHONPATH=."""
import subprocess
import sys
import tempfile
from pathlib import Path

from unroll_advisor.asmblocks import encode, is_jump
from unroll_advisor.models import LlvmMca
from unroll_advisor.toolchain import DEFAULT_PLUGIN, Toolchain, default_llvm_bin

tc = Toolchain(default_llvm_bin(), DEFAULT_PLUGIN, "x86_64-unknown-linux-gnu", "cascadelake")
lines = [l for l in Path(sys.argv[1]).read_text().splitlines() if not is_jump(l)]
group, tail = 4, lines[-2:]
groups = [lines[i:i + group] for i in range(0, len(lines) - 2, group)]
blocks = {}
with tempfile.TemporaryDirectory() as tmp:
    for k in range(1, len(groups) + 1):
        asm = "".join(l + "\n" for g in groups[:k] for l in g + ([] if g is not groups[k - 1] else tail))
        blocks[k] = (asm, encode(tc, asm, Path(tmp)).hex())
out = subprocess.run(["../ithemal/predict.sh", "skl"],
                     input="\n".join(h for _, h in blocks.values()) + "\n",
                     capture_output=True, text=True).stdout
pred = dict(line.rsplit(",", 1) for line in out.splitlines())
mca = LlvmMca(tc)
print(" k  insts  bytes  ithemal  llvm-mca  rename bound")
for k, (asm, h) in blocks.items():
    n = asm.count("\n")
    print(f"{k:2} {n:6} {len(h) // 2:6} {float(pred[h]) / 100:8.2f} {mca.predict(asm, b''):9.2f} {n / 4:13.2f}")
