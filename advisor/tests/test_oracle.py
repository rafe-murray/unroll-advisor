"""Oracle timing and report logic on fake executables (no LLVM needed). Run
from advisor/: python3 -m unittest discover tests"""

import contextlib
import csv
import io
import json
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import oracle

# Fake PolyBench-style executables: the last stdout line is the kernel time.
# Loop 0 alone at U=4 wins 20%; loops 0 and 1 together at U=4 and U=2 win 30%.
TIMES = {"O3": 1.00, "nounroll": 1.20, "L0-U1": 1.10, "L0-U4": 0.80, "L1-U2": 1.01,
         "L0-U1+L1-U2": 1.05, "L0-U4+L1-U2": 0.70}


def write_csv(path, rows):
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


class OracleTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        out = self.out = Path(self.tmp.name)
        (out / "oracle" / "bin").mkdir(parents=True)
        (out / "loops.json").write_text(json.dumps([
            {"id": 0, "function": "kernel_k"}, {"id": 1, "function": "kernel_k"},
            {"id": 2, "function": "init_array"}]))
        write_csv(out / "predictions.csv", [
            {"loop": l, "variant": v, "U": u, "role": role, "applied_U": a, "status": "ok"}
            for l, v, u, role, a in [
                (0, "O3", 0, "main", 2), (0, "U1", 1, "main", 1), (0, "U4", 4, "main", 4),
                (0, "U8", 8, "main", 1),  # rejected U: not a candidate
                (0, "U2", 2, "scalar-remainder", 2),  # -O3's choice for the remainder
                (1, "U2", 2, "main", 2), (2, "U4", 4, "main", 4)]])
        configs = []
        for name, t in TIMES.items():
            self.fake(name, t)
            loop, u, combo = "", "", ""
            if "+" in name:
                combo = " ".join(p[1:].replace("-U", ":") for p in name.split("+"))
            elif name.startswith("L"):
                loop, u = name[1:].split("-U")
            configs.append({"config": name, "loop": loop, "U": u, "combo": combo,
                            "decisions": "", "exe": f"oracle/bin/{name}", "text_bytes": 100,
                            "asm_sha256": name, "same_as": ""})
        for name, same_as in [("decisions-oracle", "L0-U4+L1-U2"), ("decisions-adv", "L0-U4")]:
            configs.append({"config": name, "loop": "", "U": "", "combo": "", "decisions": "",
                            "exe": "", "text_bytes": 100, "asm_sha256": same_as,
                            "same_as": same_as})
        write_csv(out / "oracle" / "configs.csv", configs)

    def tearDown(self):
        self.tmp.cleanup()

    def fake(self, name, t):
        exe = self.out / "oracle" / "bin" / name
        exe.write_text(f"#!/bin/sh\necho {t}\n")
        exe.chmod(0o755)

    def decisions(self):
        return (self.out / "decisions-oracle.txt").read_text().splitlines()[1:]

    def test_candidates(self):
        # Applied U only, kernel_* loops only.
        self.assertEqual(oracle.candidates(self.out, None), [(0, 1), (0, 4), (1, 2)])
        self.assertEqual(oracle.candidates(self.out, "init"), [(2, 4)])

    def test_combinations(self):
        pairs = oracle.candidates(self.out, "")
        # init_array has one candidate loop: nothing to combine.
        self.assertEqual(oracle.combinations(self.out, pairs, 64),
                         ([[(0, 1), (1, 2)], [(0, 4), (1, 2)]], []))
        self.assertEqual(oracle.combinations(self.out, pairs, 1), ([], [("kernel_k", 2)]))

    def test_time_resume_and_report(self):
        runs = oracle.time_configs(self.out, 3, None, 1, None, "runs.csv")
        oracle.time_configs(self.out, 4, None, 1, None, "runs.csv")  # resumes: one more round
        with runs.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 4 * len(TIMES))
        oracle.report(self.out, "runs.csv", None, 1)
        # The combination beats loop 0 alone at U=4, so it sets both loops.
        self.assertEqual(self.decisions(), ["0 4", "1 2"])

        # A second session times a shared executable once, under its own name.
        oracle.time_configs(self.out, 3, None, 1, "^(O3|decisions-.*)$", "runs-final.csv")
        with (self.out / "oracle" / "runs-final.csv").open() as f:
            self.assertEqual({r["config"] for r in csv.DictReader(f)},
                             {"O3", "L0-U4+L1-U2", "L0-U4"})
        err = io.StringIO()
        with contextlib.redirect_stderr(err):
            summary = oracle.report(self.out, "runs-final.csv", None, 1)
        with summary.open() as f:
            final = {r["config"]: r for r in csv.DictReader(f)}
        self.assertEqual(final["decisions-oracle"]["ratio_to_O3"], "0.7000")
        # The advisor gets 0.20 of the oracle's 0.30.
        self.assertIn("decisions-adv: 0.800 x O3 time", err.getvalue())
        self.assertIn("headroom captured 67%", err.getvalue())
        # Only the main session writes decisions.
        self.assertEqual(self.decisions(), ["0 4", "1 2"])

    def test_report_falls_back_to_per_loop(self):
        # No combinations were built (too many): each loop's own significant best.
        path = self.out / "oracle" / "configs.csv"
        with path.open() as f:
            configs = [c for c in csv.DictReader(f) if not c["combo"]]
        write_csv(path, configs)
        oracle.time_configs(self.out, 3, None, 1, None, "runs.csv")
        oracle.report(self.out, "runs.csv", None, 1)
        self.assertEqual(self.decisions(), ["0 4"])

    def test_report_picks_per_loop_config_within_function(self):
        # The combinations lose to loop 0 alone, which leaves loop 1 at -O3's U.
        self.fake("L0-U4+L1-U2", 0.90)
        oracle.time_configs(self.out, 3, None, 1, None, "runs.csv")
        oracle.report(self.out, "runs.csv", None, 1)
        self.assertEqual(self.decisions(), ["0 4"])

    def test_report_keeps_o3_when_nothing_wins(self):
        for name in ("L0-U4", "L0-U4+L1-U2"):
            self.fake(name, 1.20)
        oracle.time_configs(self.out, 3, None, 1, None, "runs.csv")
        oracle.report(self.out, "runs.csv", None, 1)
        self.assertEqual(self.decisions(), [])


if __name__ == "__main__":
    unittest.main()
