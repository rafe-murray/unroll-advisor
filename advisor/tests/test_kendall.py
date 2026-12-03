"""Kendall tau-b against known values (no LLVM needed). Run from advisor/:
python3 -m unittest discover tests"""

import unittest

from unroll_advisor import kendall


def tau(xs, ys):
    return kendall.tau_b(kendall.pair_counts(xs, ys))


class TauTest(unittest.TestCase):
    def test_orderings(self):
        self.assertEqual(tau([1, 2, 3, 4], [10, 20, 30, 40]), 1.0)
        self.assertEqual(tau([1, 2, 3, 4], [40, 30, 20, 10]), -1.0)

    def test_ties(self):
        # scipy.stats.kendalltau's documented example (tau-b).
        self.assertAlmostEqual(tau([12, 2, 1, 12, 2], [1, 4, 7, 1, 0]), -0.47140452079103173)

    def test_constant_prediction_is_undefined(self):
        # llvm-mca's flat 0.25 cycles per source iteration on gemm.
        self.assertIsNone(tau([0.25] * 5, [0.369, 0.354, 0.368, 0.369, 0.350]))

    def test_pooled_counts_pairs_within_loops(self):
        rows = [{"counts": kendall.pair_counts([1, 2, 3], [1, 2, 3])},
                {"counts": kendall.pair_counts([1, 2], [2, 1])}]
        self.assertAlmostEqual(kendall.pooled(rows), (3 - 1) / 4)


if __name__ == "__main__":
    unittest.main()
