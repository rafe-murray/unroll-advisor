"""Does Ithemal fail on print_array's body because of its calls? Run from advisor/."""
import subprocess
import sys
import tempfile
from pathlib import Path

from unroll_advisor.asmblocks import encode, is_jump
from unroll_advisor.toolchain import DEFAULT_PLUGIN, Toolchain, default_llvm_bin

tc = Toolchain(default_llvm_bin(), DEFAULT_PLUGIN, "x86_64-unknown-linux-gnu", "cascadelake")
body = [l for l in Path(sys.argv[1]).read_text().splitlines() if not is_jump(l)]
cases = {
    "with calls": body,
    "calls removed": [l for l in body if not l.startswith("call")],
    "only a call": ["callq\t_fputc"],
}
with tempfile.TemporaryDirectory() as tmp:
    hexes = {k: encode(tc, "".join(l + "\n" for l in v), Path(tmp)).hex() for k, v in cases.items()}
out = subprocess.run(["../ithemal/predict.sh", "skl"], input="\n".join(hexes.values()) + "\n",
                     capture_output=True, text=True).stdout
pred = dict(line.rsplit(",", 1) for line in out.splitlines())
for k, h in hexes.items():
    print(f"{k:14} {len(h) // 2:4} B  {pred.get(h)}")
