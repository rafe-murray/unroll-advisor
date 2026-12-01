"""The in-range Ithemal variant, EVEX detection and the coverage counts, on
hand-written inputs (no LLVM or Docker needed). Run from advisor/:
python3 -m unittest discover tests"""

import csv
import json
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from unroll_advisor import advisor, coverage, models
from unroll_advisor.asmblocks import is_evex
from unroll_advisor.models import OUT_OF_RANGE, IthemalInRange


def write_predictions(out: Path, rows: list) -> None:
    with (out / "predictions.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=advisor.FIELDS)
        w.writeheader()
        w.writerows(rows)


class EvexTest(unittest.TestCase):
    def test_encodings(self):
        # llvm-mc -show-encoding for: vaddps on zmm, on ymm (VEX), on ymm17
        # (EVEX with AVX512VL), a masked load, and jne with its fixup byte.
        self.assertTrue(is_evex([0x62, 0xF1, 0x6C, 0x48, 0x58, 0xD9]))
        self.assertFalse(is_evex([0xC5, 0xEC, 0x58, 0xD9]))
        self.assertTrue(is_evex([0x62, 0xB1, 0x6C, 0x28, 0x58, 0xD9]))
        self.assertTrue(is_evex([0x67, 0x62, 0xF1, 0x7C, 0x49, 0x10, 0x04, 0x87]))
        self.assertFalse(is_evex([0x75, None]))
        # 0x62 as an operand byte is not an escape.
        self.assertFalse(is_evex([0x48, 0x83, 0xC0, 0x62]))


class InRangeTest(unittest.TestCase):
    def test_long_blocks_are_out_of_range(self):
        m = IthemalInRange(tc=None)
        small, edge, big = "90" * 20, "90" * 147, "90" * 148
        sent = []

        def predict(hexes):
            sent.append(hexes)
            return [{small: 5.0, edge: 21.0, "c5": None}.get(h) for h in hexes]
        m._predict_hexes = predict
        with mock.patch.object(models, "_bhive_hexes",
                               lambda tc, blocks: [small, edge, big, "", "c5"]):
            preds = m.predict_all([None] * 5)
        self.assertEqual(preds, [5.0, 21.0, OUT_OF_RANGE, None, None])
        self.assertEqual(sent, [[small, edge, "", "", "c5"]])  # the long one is never sent


class DecideInRangeTest(unittest.TestCase):
    def test_chooses_among_in_range_factors(self):
        def row(loop, u, cyc, status="ok"):
            r = {"loop": loop, "variant": f"U{u}", "U": u, "applied_U": u, "model": "m",
                 "role": "main", "bytes": 60 * u, "status": status}
            if status == "ok":
                r.update(cycles_per_iter=f"{cyc * u:.3f}", cycles_per_orig_iter=f"{cyc:.3f}")
            return r
        rows = [row(0, 1, 2.0), row(0, 2, 1.9), row(0, 4, 0, "out-of-range"),
                row(1, 1, 3.0), row(1, 2, 0, "out-of-range"), row(1, 4, 0, "unscored"),
                row(2, 1, 0, "out-of-range"), row(2, 2, 0, "out-of-range")]
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            write_predictions(out, rows)
            lines = advisor.decide(out, "m", 0.0).read_text().splitlines()
        # Loop 0 picks among U=1,2; loop 1 has an EVEX gap, so it keeps -O3's
        # choice; loop 2 has no in-range factor at all.
        self.assertEqual([l for l in lines if not l.startswith("#")], ["0 2"])


class CoverageTest(unittest.TestCase):
    def test_counts(self):
        def row(u, model, status, cyc=None, insts=10, nbytes=40, evex=0):
            return {"loop": 0, "variant": f"U{u}", "U": u, "model": model, "role": "main",
                    "status": status, "cycles_per_iter": cyc, "bhive_insts": insts,
                    "bhive_bytes": nbytes, "evex": evex}
        rows = [row(1, "ithemal", "ok", 4.0),
                # 100 instructions can't run in under 25 cycles.
                row(8, "ithemal", "ok", 22.0, insts=100, nbytes=600),
                row(1, "ithemal", "unscored", evex=3),
                row(2, "ithemal", "unscored"),
                row(8, "ithemal-147", "out-of-range", insts=100, nbytes=600),
                # The O3 variant repeats a U variant and is not counted.
                {**row(1, "ithemal", "ok", 4.0), "variant": "O3", "U": 0}]
        with tempfile.TemporaryDirectory() as tmp:
            out = Path(tmp)
            (out / "config.json").write_text(json.dumps({"bench": {"name": "k"}}))
            write_predictions(out, rows)
            got = {(r["model"], r["size"]): r for r in coverage.counts(out)}
        self.assertEqual(got["ithemal", "all"], {
            "bench": "k", "model": "ithemal", "size": "all", "bodies": 4, "evex": 1,
            "scored": 2, "unscored_evex": 1, "unscored_other": 1, "out_of_range": 0,
            "saturated": 1, "at_ceiling": 1})
        self.assertEqual(got["ithemal", ">147"]["saturated"], 1)
        self.assertEqual(got["ithemal", "<=147"]["saturated"], 0)
        self.assertEqual(got["ithemal-147", "all"]["out_of_range"], 1)


if __name__ == "__main__":
    unittest.main()
