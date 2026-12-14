"""tau --timings and agree --o3-from: predictions from one sweep, timings or -O3's
factors from another sweep of the same benchmark (no LLVM needed). Run from
advisor/: python3 -m unittest discover tests"""

import csv
import json
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import advisor, agreement, kendall


def row(loop, variant, applied, cost=None, model="m"):
    return {"loop": loop, "variant": variant, "U": 0 if variant == "O3" else variant[1:],
            "role": "main", "applied_U": applied, "model": model,
            "cycles_per_orig_iter": cost, "status": "ok"}


def sweep(path: Path, src_dir: str, rows: list, line: int = 10) -> Path:
    """A sweep of benchmark k, with its source file under src_dir."""
    path.mkdir(parents=True)
    (path / "config.json").write_text(json.dumps({"bench": {"name": "k"}}))
    (path / "loops.json").write_text(json.dumps([
        {"id": 0, "function": "kernel_k", "blocks": 2,
         "loc": {"file": f"{src_dir}/k.c", "line": line}}]))
    with (path / "predictions.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=advisor.FIELDS)
        w.writeheader()
        w.writerows(rows)
    return path


class PairedTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        root = Path(self.tmp.name)
        # The "Mac" sweep predicts U=4 fastest and saw -O3 apply 2; the "linux"
        # sweep's -O3 applied 8, and its oracle measured U=4 fastest.
        self.mac = sweep(root / "mac" / "k", "third_party/pb",
                         [row(0, "O3", 2, 1.0), row(0, "U1", 1, 3.0), row(0, "U2", 2, 2.0),
                          row(0, "U4", 4, 1.0)])
        (self.mac / "decisions-m.txt").write_text("0 4\n")
        self.linux = sweep(root / "linux" / "k", "pb", [row(0, "O3", 8, 1.0, "mca")])
        (self.linux / "summary.csv").write_text(
            "config,loop,U,median_s\nO3,,,1.0\nL0-U1,0,1,1.3\nL0-U2,0,2,1.2\nL0-U4,0,4,0.9\n")

    def tearDown(self):
        self.tmp.cleanup()

    def test_tau_with_timings(self):
        [r] = kendall.loop_taus(self.mac, "m", self.linux.parent)
        self.assertEqual((r["n"], r["tau_b"], r["pred_best_U"], r["meas_best_U"]),
                         (3, "1.0000", 4, 4))

    def test_agree_with_o3_from(self):
        [r] = agreement.loop_pairs(self.mac, "decisions-m.txt", "", self.linux.parent)
        self.assertEqual((r["o3_U"], r["U_star"]), (8, 4))
        [r] = agreement.loop_pairs(self.mac, "decisions-m.txt", "")
        self.assertEqual((r["o3_U"], r["U_star"]), (2, 4))

    def test_mismatched_loops_exit(self):
        other = sweep(Path(self.tmp.name) / "other" / "k", "pb", [], line=11)
        with self.assertRaises(SystemExit):
            advisor.paired(self.mac, other.parent)


if __name__ == "__main__":
    unittest.main()
