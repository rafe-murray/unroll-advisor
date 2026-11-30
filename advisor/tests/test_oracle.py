"""Oracle timing and report logic on fake executables (no LLVM needed). Run
from advisor/: python3 -m unittest discover tests"""

import csv
import json
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import oracle

# Fake PolyBench-style executables: the last stdout line is the kernel time.
TIMES = {"O3": 1.00, "nounroll": 1.20, "L0-U1": 1.10, "L0-U4": 0.80, "L1-U2": 1.01}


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
            exe = out / "oracle" / "bin" / name
            exe.write_text(f"#!/bin/sh\necho {t}\n")
            exe.chmod(0o755)
            loop, u = name[1:].split("-U") if name.startswith("L") else ("", "")
            configs.append({"config": name, "loop": loop, "U": u, "decisions": "",
                            "exe": f"oracle/bin/{name}", "text_bytes": 100,
                            "asm_sha256": name, "same_as": ""})
        configs.append({"config": "decisions-oracle", "loop": "", "U": "", "decisions": "",
                        "exe": "", "text_bytes": 100, "asm_sha256": "L0-U4", "same_as": "L0-U4"})
        write_csv(out / "oracle" / "configs.csv", configs)

    def tearDown(self):
        self.tmp.cleanup()

    def test_candidates(self):
        # Applied U only, kernel_* loops only.
        self.assertEqual(oracle.candidates(self.out, None), [(0, 1), (0, 4), (1, 2)])
        self.assertEqual(oracle.candidates(self.out, "init"), [(2, 4)])

    def test_time_resume_and_report(self):
        runs = oracle.time_configs(self.out, 3, None, 1, None, "runs.csv")
        oracle.time_configs(self.out, 4, None, 1, None, "runs.csv")  # resumes: one more round
        with runs.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 4 * len(TIMES))
        oracle.report(self.out, "runs.csv", None, 1)
        # Loop 0 is 20% faster at U=4; loop 1's best is slower than O3.
        decisions = (self.out / "decisions-oracle.txt").read_text().splitlines()
        self.assertEqual(decisions[1:], ["0 4"])

        # A second session times a shared executable once, under its own name.
        oracle.time_configs(self.out, 3, None, 1, "^(O3|decisions-oracle)$", "runs-final.csv")
        with (self.out / "oracle" / "runs-final.csv").open() as f:
            self.assertEqual({r["config"] for r in csv.DictReader(f)}, {"O3", "L0-U4"})
        summary = oracle.report(self.out, "runs-final.csv", None, 1)
        with summary.open() as f:
            final = {r["config"]: r for r in csv.DictReader(f)}
        self.assertEqual(final["decisions-oracle"]["ratio_to_O3"], "0.8000")
        # Only the main session writes decisions.
        self.assertEqual((self.out / "decisions-oracle.txt").read_text().splitlines()[1:], ["0 4"])


if __name__ == "__main__":
    unittest.main()
