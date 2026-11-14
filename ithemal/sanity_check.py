#!/usr/bin/env python3
"""Sanity-check the BHive-trained Ithemal skl model against BHive's measured Skylake throughputs.

Samples N blocks (fixed seed) from bhive/benchmark/throughput/skl.csv, predicts them with
ithemal/predict.sh, and reports mean absolute percentage error and Kendall tau, overall and
per BHive category. Usage: python3 ithemal/sanity_check.py [N] [SEED]
"""
import csv, os, random, statistics, subprocess, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BHIVE = os.path.join(ROOT, 'third_party', 'bhive', 'benchmark')
N = int(sys.argv[1]) if len(sys.argv) > 1 else 2000
SEED = int(sys.argv[2]) if len(sys.argv) > 2 else 578


def kendall_tau(xs, ys):
    """Kendall tau-b, O(n^2)."""
    conc = disc = tx = ty = 0
    for i in range(len(xs)):
        for j in range(i + 1, len(xs)):
            dx, dy = xs[i] - xs[j], ys[i] - ys[j]
            if dx == 0 and dy == 0:
                continue
            if dx == 0:
                tx += 1
            elif dy == 0:
                ty += 1
            elif (dx > 0) == (dy > 0):
                conc += 1
            else:
                disc += 1
    return (conc - disc) / ((conc + disc + tx) * (conc + disc + ty)) ** 0.5


def summarize(label, rows):
    errs = [abs(p - m) / m for _, m, p in rows]
    tau = kendall_tau([m for _, m, _ in rows], [p for _, _, p in rows])
    print(f'{label:<14} n={len(rows):>5}  MAPE={100 * statistics.mean(errs):5.1f}%  '
          f'median APE={100 * statistics.median(errs):5.1f}%  tau={tau:.3f}')


with open(os.path.join(BHIVE, 'throughput', 'skl.csv')) as f:
    measured = {h: float(t) for h, t in csv.reader(f) if h and float(t) > 0}
with open(os.path.join(BHIVE, 'categories.csv')) as f:
    category = dict(csv.reader(f))

sample = random.Random(SEED).sample(sorted(measured), N)
t0 = time.time()
out = subprocess.run([os.path.join(ROOT, 'ithemal', 'predict.sh'), 'skl'], input='\n'.join(sample) + '\n',
                     capture_output=True, text=True, check=True).stdout
elapsed = time.time() - t0

predicted = {}
for line in out.splitlines():
    h, _, p = line.rpartition(',')
    if h in measured and p != 'fail':
        predicted[h] = float(p)
rows = [(h, measured[h], predicted[h]) for h in sample if h in predicted]

print(f'# Ithemal bhive/skl vs BHive skl.csv: {N} blocks sampled (seed {SEED}), '
      f'{len(rows)} predicted, {N - len(rows)} failed; {elapsed:.0f} s ({1000 * elapsed / N:.0f} ms/block)')
summarize('all', rows)
for cat in sorted({category.get(h, '?') for h, _, _ in rows}):
    summarize(cat, [r for r in rows if category.get(r[0], '?') == cat])
