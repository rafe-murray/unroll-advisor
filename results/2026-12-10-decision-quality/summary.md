| model | τ loops | τ undefined | mean τ-b | pooled τ-b | decided | U* = best U | within 2× | U* = -O3 | headroom, loops | headroom, kernels (lambda) | headroom, kernels (ithemal) | headroom, kernels (uica) |
| :-- | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: | --: |
| mca | 70 | 45 | -0.041 | -0.015 | 70 of 70 | 17 (24%) | 31 (44%) | 10 of 70 (14%) | 0.33 / 0.34 (6) | -0.15 / -0.37 (8) | 0.13 / 0.01 (8) | 0.45 / 0.28 (8) |
| ithemal | 66 | 0 | 0.012 | 0.012 | 66 of 70 | 13 (20%) | 24 (36%) | 1 of 66 (2%) | 0.78 / 0.72 (6) | -0.67 / -0.15 (8) | 0.40 / 0.48 (8) | 0.64 / 0.39 (8) |
| ithemal-147 | 48 | 0 | 0.132 | 0.115 | 64 of 70 | 12 (19%) | 34 (53%) | 12 of 64 (19%) | 0.43 / 0.82 (6) | -0.25 / 0.00 (8) | 0.13 / 0.14 (8) | 0.39 / 0.40 (8) |
| uica | 70 | 39 | -0.016 | -0.011 | 70 of 70 | 16 (23%) | 36 (51%) | 10 of 70 (14%) | 0.61 / 0.82 (6) | 0.54 / 0.23 (8) | not timed | 0.49 / 0.18 (8) |
| uica-skl | 66 | 39 | -0.015 | -0.007 | 66 of 70 | 16 (24%) | 35 (53%) | 10 of 66 (15%) | 0.61 / 0.82 (6) | 0.56 / 0.52 (8) | not timed | 0.38 / 0.25 (8) |
| `-O3` | | | | | 70 of 70 | 11 (16%) | 31 (44%) | | 0 | | | |
| oracle, re-timed | | | | | | | | | | not timed | 0.47 / 0.38 (8) | 0.59 / 0.24 (8) |

Per-loop headroom status (the same for every model):
O3 fastest: 11, defined: 6, within noise: 53

Per-kernel headroom status, per session:
- lambda: O3 fastest: 1, defined: 8, within noise: 21
- ithemal: O3 fastest: 1, defined: 8, within noise: 21
- uica: O3 fastest: 1, defined: 8, within noise: 21

Per-loop headroom captured, where defined (r = ratio to -O3 in the oracle session):

| kernel | loop | `-O3` U | best U (r) | mca | ithemal | ithemal-147 | uica | uica-skl |
| :-- | --: | --: | :-- | :-- | :-- | :-- | :-- | :-- |
| deriche | 4 | 4 | 1 (0.9567) | U4: 0.000 | U16: 0.383 | U1: 1.000 | U1: 1.000 | U1: 1.000 |
| gramschmidt | 2 | 10 | 16 (0.9700) | U1: 0.680 | U16: 1.000 | U1: 0.680 | U1: 0.680 | U1: 0.680 |
| jacobi-1d | 2 | 1 | 8 (0.9460) | U1: 0.000 | U16: 0.378 | U1: 0.000 | U1: 0.000 | U1: 0.000 |
| lu | 5 | 4 | 16 (0.9336) | U1: 0.970 | U16: 1.000 | U1: 0.970 | U1: 0.970 | U1: 0.970 |
| lu | 6 | 4 | 1 (0.9500) | U1: 1.000 | U16: 0.436 | U1: 1.000 | U1: 1.000 | U1: 1.000 |
| nussinov | 2 | 4 | 16 (0.8329) | U4: 0.000 | U16: 1.000 | U4: 0.000 | U8: 0.443 | U8: 0.443 |

Per-kernel headroom captured, where defined, lambda session (r_oracle from the oracle sessions):

| kernel | oracle config (r) | mca | ithemal | ithemal-147 | uica | uica-skl |
| :-- | :-- | --: | --: | --: | --: | --: |
| cholesky | L5-U2+L6-U2 (0.9512) | -0.805 | -0.381 | -0.031 | -0.162 | 0.305 |
| deriche | L4-U1 (0.9567) | 0.062 | 0.074 | 0.323 | 1.145 | 0.991 |
| doitgen | L0-U2+L1-U4 (0.9872) | -1.586 | -47.250 | 0.297 | -1.203 | -1.203 |
| gemm | L3-U16+L4-U16 (0.9839) | -1.255 | -1.348 | -0.689 | -0.689 | -0.689 |
| gramschmidt | L2-U16 (0.9700) | 0.457 | 0.343 | 0.003 | 1.357 | 1.030 |
| jacobi-1d | L2-U8 (0.9460) | -3.485 | -0.815 | -3.231 | -0.619 | 0.000 |
| lu | L5-U16+L6-U2 (0.9104) | 0.780 | 1.058 | 0.589 | 1.349 | 0.800 |
| nussinov | L2-U16 (0.8329) | 0.681 | 1.625 | 0.000 | 0.625 | 0.737 |

Per-kernel headroom captured, where defined, ithemal session (r_oracle from the oracle sessions):

| kernel | oracle config (r) | mca | ithemal | ithemal-147 | oracle |
| :-- | :-- | --: | --: | --: | --: |
| cholesky | L5-U2+L6-U2 (0.9512) | -0.006 | -0.270 | -0.344 | 0.000 |
| deriche | L4-U1 (0.9567) | 0.025 | 0.109 | 0.367 | 0.552 |
| doitgen | L0-U2+L1-U4 (0.9872) | -1.031 | 0.555 | 0.102 | 0.000 |
| gemm | L3-U16+L4-U16 (0.9839) | -0.224 | 0.907 | 0.186 | 0.000 |
| gramschmidt | L2-U16 (0.9700) | -0.253 | 0.753 | 0.317 | 0.833 |
| jacobi-1d | L2-U8 (0.9460) | 0.057 | 0.833 | -0.317 | 0.344 |
| lu | L5-U16+L6-U2 (0.9104) | 0.771 | 0.407 | 0.731 | 0.881 |
| nussinov | L2-U16 (0.8329) | 0.082 | 0.411 | 0.000 | 0.411 |

Per-kernel headroom captured, where defined, uica session (r_oracle from the oracle sessions):

| kernel | oracle config (r) | mca | ithemal | ithemal-147 | uica | uica-skl | oracle |
| :-- | :-- | --: | --: | --: | --: | --: | --: |
| cholesky | L5-U2+L6-U2 (0.9512) | 1.049 | 0.676 | 0.861 | 0.932 | 0.303 | 0.000 |
| deriche | L4-U1 (0.9567) | 0.097 | -0.051 | 0.418 | 1.062 | 0.635 | -0.226 |
| doitgen | L0-U2+L1-U4 (0.9872) | -0.727 | 0.109 | 0.375 | -0.266 | -0.266 | 0.000 |
| gemm | L3-U16+L4-U16 (0.9839) | -0.211 | -0.398 | -0.180 | -0.180 | -0.180 | 0.000 |
| gramschmidt | L2-U16 (0.9700) | 0.353 | 0.757 | 0.747 | 0.077 | 0.650 | 0.477 |
| jacobi-1d | L2-U8 (0.9460) | 0.330 | 0.056 | -0.081 | 0.246 | 0.000 | 0.576 |
| lu | L5-U16+L6-U2 (0.9104) | 1.113 | 1.103 | 1.115 | 1.170 | 0.963 | 1.016 |
| nussinov | L2-U16 (0.8329) | 0.227 | 0.865 | 0.000 | 0.113 | 0.199 | 0.865 |
