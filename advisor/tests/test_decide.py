"""decide() on a hand-written predictions.csv (no LLVM needed). Run from
advisor/: python3 -m unittest discover tests"""

import csv
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import advisor


def row(loop, u, cyc, status="ok"):
    r = {"loop": loop, "variant": f"U{u}", "U": u, "applied_U": u, "model": "m",
         "bytes": 10 * u, "status": status}
    if status == "ok":
        r.update(cycles_per_iter=f"{cyc * u:.3f}", cycles_per_orig_iter=f"{cyc:.3f}")
    return r


class DecideTest(unittest.TestCase):
    def test_partial_loops_keep_o3(self):
        rows = [row(0, 1, 2.0), row(0, 2, 1.5), row(0, 4, 1.8),
                # Loop 1 looks best at U=2 only because U=4 went unscored.
                row(1, 1, 3.0), row(1, 2, 2.0), row(1, 4, 0, status="unscored"),
                row(2, 1, 0, status="unscored"), row(2, 2, 0, status="unscored")]
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            with (out / "predictions.csv").open("w", newline="") as f:
                w = csv.DictWriter(f, fieldnames=advisor.FIELDS)
                w.writeheader()
                w.writerows(rows)
            lines = advisor.decide(out, "m", 0.0).read_text().splitlines()
        self.assertEqual([l for l in lines if not l.startswith("#")], ["0 2"])


if __name__ == "__main__":
    unittest.main()
