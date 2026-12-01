"""Sweep and decide on tests/loops.c with llvm-mca. Needs LLVM (LLVM_BIN or
PATH) and the built plugin; skipped otherwise. Run from advisor/:
python3 -m unittest discover tests"""

import csv
import json
import os
import shutil
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import advisor
from unroll_advisor.pipeline import Benchmark, Config
from unroll_advisor.toolchain import DEFAULT_PLUGIN, Toolchain

HERE = Path(__file__).resolve().parent
OPT = shutil.which("opt")
LLVM_BIN = os.environ.get("LLVM_BIN") or (str(Path(OPT).parent) if OPT else "")


@unittest.skipUnless(LLVM_BIN and DEFAULT_PLUGIN.exists(), "needs LLVM and the built plugin")
class EndToEndTest(unittest.TestCase):
    def test_sweep_and_decide(self):
        tc = Toolchain(Path(LLVM_BIN), DEFAULT_PLUGIN, "x86_64-unknown-linux-gnu", "cascadelake")
        tc.check()
        cfg = Config(Benchmark.from_args([str(HERE / "loops.c")], [], "", ""),
                     tc.target, tc.mcpu, [1, 2, 4, 8, 16])
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            advisor.sweep(tc, cfg, out, advisor.make_models(tc, ["mca"]))
            with (out / "predictions.csv").open() as f:
                rows = list(csv.DictReader(f))
            ok = [r for r in rows if r["status"] == "ok"]
            ids = {l["function"]: str(l["id"]) for l in json.loads((out / "loops.json").read_text())}
            # gemm, stencil, dot and scale survive -O3; the trip-count-4 loop is
            # fully unrolled.
            surviving = {ids[f] for f in ("gemm", "stencil", "dot", "scale")}
            self.assertEqual({r["loop"] for r in ok}, surviving)
            self.assertTrue(all(r["status"] == "absent" for r in rows if r["loop"] == ids["small"]))
            # Every surviving loop is found at every U. scale's constant trip
            # count makes the unroller rebuild its loop ID at U=8 and U=16.
            for loop in surviving:
                self.assertEqual({r["variant"] for r in ok if r["loop"] == loop},
                                 {"O3", "U1", "U2", "U4", "U8", "U16"})
            for r in ok:
                self.assertEqual(r["names_ok"], "True")
                self.assertEqual(r["loc_ok"], "True")
                if r["variant"] != "O3" and r["role"] == "main":
                    self.assertEqual(r["applied_U"], r["U"])
                # Stripping the jumps drops at least the backedge's jne.
                self.assertLess(int(r["bhive_insts"]), int(r["insts"]))
                self.assertLessEqual(int(r["bhive_bytes"]), int(r["bytes"]) - 2)
                self.assertLessEqual(int(r["evex"]), int(r["bhive_insts"]))
            mains = [r for r in ok if r["role"] == "main"]
            # retag measures -O3's own factor; no more guessing from opcodes.
            self.assertTrue(all(r["applied_U"] for r in mains if r["variant"] == "O3"))
            # scale's constant trip count is split between its instances.
            self.assertTrue(all(r["weighted_cycles_per_orig_iter"] and float(r["coverage"]) > 0
                                for r in mains if r["loop"] == ids["scale"]))
            decisions = advisor.decide(out, "mca", 0.0).read_text().split("\n")
            # dot and stencil are latency-bound: unrolling buys nothing.
            self.assertIn(f"{ids['dot']} 1", decisions)
            self.assertIn(f"{ids['stencil']} 1", decisions)


if __name__ == "__main__":
    unittest.main()
