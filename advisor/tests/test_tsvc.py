"""TSVC check, timing and report logic on a fake program (no LLVM needed). Run
from advisor/: python3 -m unittest discover tests"""

import csv
import json
import tempfile
import unittest
from pathlib import Path

from unroll_advisor import tsvc
from unroll_advisor.pipeline import Benchmark, Config

TSC_INC = """\
int set1d(TYPE arr[LEN], TYPE value, int stride)
{
\tfor (int i = 0; i < LEN; i++) arr[i] = value;
}

int s000()
{
\tinit( "s000 ");
\tprintf("S000\\t %.2f \\t\\t", clock_dif_sec);
}

int vpv()
{
\tprintf("vpv\\t %.2f \\t\\t", clock_dif_sec);
}
"""

# Test times in ms per config. U4 makes S000 20% faster; vpv doesn't change.
TIMES = {"O3": (100, 50), "U1": (110, 50), "U4": (80, 50), "decisions-adv": (90, 50)}


def write_csv(path, rows):
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


class TsvcTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        root = Path(self.tmp.name)
        (root / "tsc.inc").write_text(TSC_INC)
        pdir = root / "Fake-dbl"
        pdir.mkdir()
        (pdir / "CMakeLists.txt").write_text("set(RUN_OPTIONS 7 5)\n")
        (pdir / "Fake-dbl.reference_output").write_text(
            "Running each loop 7 times...\nS000\t 0.00 \t\t1.5 \nvpv\t 0.00 \t\t2 \nexit 0\n")
        out = self.out = root / "out"
        (out / "oracle" / "bin").mkdir(parents=True)
        (out / "loops.json").write_text(json.dumps([
            {"id": 0, "function": "set1d"}, {"id": 1, "function": "s000"},
            {"id": 2, "function": "vpv"}]))
        self.cfg = Config(Benchmark("Fake-dbl", [str(pdir / "tsc.c")]), "t", "cpu", [1, 4])
        configs = []
        for name, (s000, vpv) in TIMES.items():
            self.fake(name, s000, vpv)
            configs.append({"config": name, "loop": "", "U": name[1:] if name[0] == "U" else "",
                            "combo": "", "decisions": "", "exe": f"oracle/bin/{name}",
                            "text_bytes": 100, "asm_sha256": name, "same_as": ""})
        write_csv(out / "oracle" / "configs.csv", configs)

    def tearDown(self):
        self.tmp.cleanup()

    def fake(self, name, s000, vpv, checksum="1.5", extra=""):
        exe = self.out / "oracle" / "bin" / name
        # Prints what tsc.inc prints, and fails unless given RUN_OPTIONS.
        exe.write_text(f'#!/bin/sh\n[ "$*" = "7 5" ] || exit 3\n'
                       f'echo "Running each loop $1 times..."\n'
                       f'printf "S000\\t {s000:.2f} \\t\\t{checksum} \\n"\n'
                       f'printf "vpv\\t {vpv:.2f} \\t\\t2 \\n"\n{extra}')
        exe.chmod(0o755)

    def decisions(self):
        return (self.out / "decisions-oracle.txt").read_text().splitlines()[1:]

    def test_labels_and_kernel_loops(self):
        self.assertEqual(tsvc.test_labels(self.out.parent / "tsc.inc"),
                         {"s000": "S000", "vpv": "vpv"})
        # set1d is harness code.
        self.assertEqual(tsvc.kernel_loops(self.cfg, self.out), {1: "S000", 2: "vpv"})

    def test_check(self):
        tsvc.check(self.cfg, self.out)  # times differ from the reference's 0.00; fine
        self.fake("U4", 80, 50, checksum="1.5E+00")  # same value, glibc's %G spelling
        tsvc.check(self.cfg, self.out)
        self.fake("U4", 80, 50, checksum="1.6")
        with self.assertRaises(SystemExit):
            tsvc.check(self.cfg, self.out)

    def test_time_resume_and_report(self):
        runs = tsvc.time_configs(self.cfg, self.out, 3, None, 1, "^(O3|U[0-9]+)$", "runs.csv")
        tsvc.time_configs(self.cfg, self.out, 4, None, 1, "^(O3|U[0-9]+)$", "runs.csv")
        with runs.open() as f:
            rows = list(csv.DictReader(f))
        self.assertEqual(len(rows), 4 * 3 * 2)  # rounds x configs x tests
        self.assertEqual({r["seconds"] for r in rows if r["config"] == "U4"},
                         {"0.080000", "0.050000"})
        tsvc.report(self.cfg, self.out, "runs.csv", None, 1)
        # S000's loop at U=4; vpv's best is a tie with O3, so it stays.
        self.assertEqual(self.decisions(), ["1 4"])

        tsvc.time_configs(self.cfg, self.out, 3, None, 1, "^(O3|decisions-.*)$", "runs-final.csv")
        summary = tsvc.report(self.cfg, self.out, "runs-final.csv", None, 1)
        with summary.open() as f:
            final = {(r["config"], r["test"]): r for r in csv.DictReader(f)}
        self.assertEqual(final["decisions-adv", "S000"]["ratio_to_O3"], "0.9000")
        self.assertEqual(final["decisions-adv", "total"]["ratio_to_O3"], "0.9333")  # 140/150
        self.assertEqual(final["decisions-adv", "total"]["geomean_ratio"], "0.9487")
        self.assertEqual(self.decisions(), ["1 4"])  # only the main session writes them

    def test_report_skips_a_test_that_does_no_work(self):
        # Like s176 at RUN_OPTIONS: zero outer iterations, so it prints 0.00.
        for name, (s000, vpv) in TIMES.items():
            self.fake(name, s000, vpv, extra='printf "S176\\t 0.00 \\t\\t3 \\n"\n')
        tsvc.time_configs(self.cfg, self.out, 3, None, 1, "^(O3|U[0-9]+)$", "runs.csv")
        tsvc.report(self.cfg, self.out, "runs.csv", None, 1)
        with (self.out / "oracle" / "summary.csv").open() as f:
            rows = {(r["config"], r["test"]): r for r in csv.DictReader(f)}
        self.assertEqual(rows["U4", "S176"]["ratio_to_O3"], "")
        self.assertEqual(rows["U4", "S000"]["ratio_to_O3"], "0.8000")
        self.assertEqual(self.decisions(), ["1 4"])


if __name__ == "__main__":
    unittest.main()
