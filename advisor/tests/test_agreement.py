"""agreement on a hand-written sweep directory (no LLVM needed). Run from
advisor/: python3 -m unittest discover tests"""

import csv
import json
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import advisor, agreement


def o3_row(loop, applied, status="ok", role="main"):
    return {"loop": loop, "variant": "O3", "U": 0, "role": role, "applied_U": applied,
            "model": "m", "status": status}


class AgreementTest(unittest.TestCase):
    def test_matrix(self):
        rows = [o3_row(0, 2), o3_row(1, "", role="scalar-remainder"),
                o3_row(1, 5), o3_row(2, 1), o3_row(3, "", status="absent"),
                o3_row(4, 4)]
        funcs = ["init_array", "kernel_k", "kernel_k", "kernel_k", "kernel_k"]
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            with (out / "predictions.csv").open("w", newline="") as f:
                w = csv.DictWriter(f, fieldnames=advisor.FIELDS)
                w.writeheader()
                w.writerows(rows)
            (out / "loops.json").write_text(json.dumps(
                [{"id": i, "function": fn} for i, fn in enumerate(funcs)]))
            (out / "config.json").write_text(json.dumps({"bench": {"name": "k"}}))
            # Loop 4 has no line: it keeps -O3's choice.
            (out / "decisions-m.txt").write_text("# header\n0 2\n1 1\n2 8\n3 1\n")
            got = agreement.loop_pairs(out, advisor.decisions_name("m", 0), "^kernel_")
        self.assertEqual([(r["loop"], r["o3_U"], r["U_star"]) for r in got],
                         [(1, 5, 1), (2, 1, 8), (3, "absent", 1), (4, 4, "kept")])
        lines = agreement.matrix(got).splitlines()
        self.assertEqual(lines[0], "| -O3 U \\ U* | 1 | 8 | kept | total |")
        self.assertEqual(lines[2:6], ["| 1 | · | 1 | · | 1 |", "| 4 | · | · | 1 | 1 |",
                                      "| 5 | 1 | · | · | 1 |", "| absent | 1 | · | · | 1 |"])
        self.assertIn("U* = -O3 for 0 (0%), U* > -O3 for 1, U* < -O3 for 1. 1 kept", lines[-1])


if __name__ == "__main__":
    unittest.main()
