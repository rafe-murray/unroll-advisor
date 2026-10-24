---
title: "Learned Throughput Models as Loop-Unrolling Advisors in LLVM"
author: "Rafe Murray (working alone)"
date: "EECE 578A Project Proposal · Type A (new technique) · 23 October 2026"
geometry: margin=0.8in
fontsize: 10pt
header-includes: |
  \usepackage{enumitem}
  \setlist{nosep,leftmargin=1.5em}
  \usepackage{titling}
  \setlength{\droptitle}{-6em}
  \posttitle{\par\end{center}\vspace{-1em}}
  \postdate{\par\end{center}\vspace{-2.5em}}
  \usepackage{titlesec}
  \titlespacing*{\subsection}{0pt}{1ex}{0.5ex}
  \setlength{\parskip}{0.4em}
---

## 1. Problem

LLVM's `LoopUnrollPass` chooses unroll counts with *size* thresholds. Full unrolling is allowed up to an estimated 300 cost units at `-O3` (`-unroll-threshold-aggressive`). On x86, *partial and runtime* unrolling, the decision that matters for loops with large or unknown trip counts, is capped by the scheduling model's `LoopMicroOpBufferSize`. That cap is 50 micro-ops for Skylake-server/Cascade Lake, and it comes from `BasicTTIImpl::getUnrollingPreferences`. Neither threshold asks *whether the unrolled body runs faster per original iteration on this microarchitecture*. As a result, the heuristic unrolls loops whose throughput is already bound by a port or a dependency chain, adding code for no gain. It can also under-unroll loops where loop overhead (increment, compare, branch) competes for issue slots.

**Question.** For each innermost loop, choose the unroll factor $U \in \{1,2,4,8,16\}$ that minimizes *predicted cycles per original iteration*, where the prediction comes from a learned basic-block throughput model (Ithemal). Does this choice (a) run faster than `-O3`'s choice, or (b) match `-O3`'s speed with less code? **Measured by:**

- execution-time speedup over `-O3` (geometric mean);
- the fraction of *oracle* headroom captured, where the oracle picks the best $U$ per loop by measurement;
- `.text` size;
- compile time;
- decision quality: Kendall $\tau$ between predicted and measured cycles/iteration across $U$.

## 2. Background and prior work

**Learned unrolling.** Monsifrot et al. [1] learned a binary unroll decision with decision trees. Stephenson and Amarasinghe [2] predicted the unroll factor from static loop features with nearest-neighbour and SVM classifiers in ORC. Their classifiers chose the best factor for 65% of loops and improved SPEC 2000 by 5% (9% on SPECfp). Both learn a mapping *from features to factors*, which requires expensive per-loop labels measured on the target.

**ML in production compilers.** MLGO [3] added `MLModelRunner`-based advisors to LLVM. In tree today there are three: inlining (for size), register-allocation eviction and register-allocation priority. A "release mode" runner executes an ahead-of-time-compiled model inside the compiler. There is no learned unroll advisor; unrolling still uses the thresholds above.

**Basic-block throughput models.** Ithemal [4] is a hierarchical LSTM over x86 instructions that predicts steady-state block throughput, Its worst-case average error is 10.5%, against best cases of 19.6% for `llvm-mca` and 22.5% for IACA. BHive [5] provides about 300k basic blocks with measured throughputs on Ivy Bridge, Haswell and Skylake. Each block is timed in an unrolled loop with L1-resident data. DiffTune [6] learns `llvm-mca`'s parameters, uiCA [7] is an analytical pipeline simulator. On an improved BHive set it is usually within 1% of measurement, roughly an order of magnitude better than earlier tools, Ithemal included. GRANITE [8] uses a graph neural network. For learned loop decisions more broadly, NeuroVectorizer [9] picks vectorization and interleave factors with RL, and CompilerGym [10] packages such decisions as environments.

**The gap.** Throughput models are evaluated on *prediction error for isolated blocks*, never on whether they make better *compiler decisions*. Meanwhile, the stock unroller makes a throughput-sensitive decision with a size proxy. This project connects the two and measures how much BHive accuracy is worth at the level of decisions.

## 3. Idea

A BHive-style model predicts the steady-state cycles of a block *executed repeatedly in a loop*, which is exactly what an unroll decision trades off. Unrolling by $U$ amortizes loop overhead and widens the scheduling window, at a cost in code size. With $T(B_U)$ the predicted throughput of the loop body unrolled $U$ times, the advisor picks
$$U^\star = \arg\min_U \; T(B_U)/U \;+\; \lambda\cdot \mathrm{size}(B_U),$$
where $\lambda$ is a small size penalty swept during evaluation. Because the model sees port pressure and dependency chains, it can decline unrolling that adds code but no throughput, and unroll further where loop overhead dominates.

**Design.**

1. A new-pass-manager plugin (`UnrollAdvisor`, `-fpass-plugin`) tags each innermost loop that LLVM considers unrollable with a stable ID.
2. For each loop and each $U$, a Python driver sets `llvm.loop.unroll.count`$=U$ and runs `llc` to produce x86 assembly. It extracts the loop-body machine block with a small `MachineLoopInfo`-based `llc` pass, cross-checked against `.loc` lines, and scores the block with Ithemal (and with `llvm-mca -mcpu=cascadelake` and `uiCA -arch CLX` for comparison).
3. The driver writes $U^\star$ back as metadata and compiles normally at `-O3`.

Legality stays with LLVM's own unroller, and the advisor only chooses the factor, so every observed difference comes from the decision. **Expected limitations, measured rather than assumed:** the model is block-local, and it assumes L1 hits, so it will mispredict memory-bound loops. Multi-block bodies are scored by their latch block or a frequency-weighted sum of blocks, with coverage reported.

## 4. Evaluation plan

- **Infrastructure.** LLVM 23 (stable branch from apt.llvm.org, `llvm-toolchain-noble-23`; the exact 23.1.x patch release is recorded), plus an out-of-tree plugin built against `llvm-23-dev` and a Python driver.
  - *Measurement:* an Intel Xeon (Cascade Lake) x86-64 host running Ubuntu 24.04. Clang targets it with `-march=cascadelake`, which keeps LLVM's default preference for 256-bit vectors on this core.
  - *Cost models:*
    - **Ithemal:** the BHive-trained `skl` model from `ithemal/Ithemal-models`, run in the project's Docker image (Debian stretch, Python 2.7, PyTorch 1.1). No Cascade Lake model exists, but Cascade Lake shares the Skylake core, so the Skylake model is a *proxy*. How much that costs is part of the evaluation.
    - **uiCA:** `-arch CLX`, at commit `6ebeeab`.
    - **`llvm-mca`:** from the same LLVM, `-mcpu=cascadelake`, which uses the `SkylakeServerModel`. Development happens on an M2, but every reported number comes from the x86 host.
  - **Baseline status:** *TODO: fill in before submitting. LLVM version and commit, built on \<CPU model\>; PolyBench `gemm` (LARGE) at `-O3`: N s, median of 10.*
- **Benchmarks.**
  - *PolyBench/C 4.2.1* (30 kernels): loop-dominated and small enough for an exhaustive per-loop oracle sweep.
  - *TSVC* [11] (`llvm-test-suite` `MultiSource/Benchmarks/TSVC`): 151 small loops with varied dependence patterns. Most have single-block bodies, which is the model's best case.
  - *A subset of `llvm-test-suite` `SingleSource`/`MultiSource` Benchmarks*: realistic code with control flow inside loops, which tests coverage and robustness.
- **Baselines.**
  - stock `-O3`;
  - `-O3 -fno-unroll-loops`;
  - the same advisor driven by `llvm-mca` and by uiCA. This separates *learned on a proxy microarchitecture* from *analytical on the exact one*.
  - a per-loop measured **oracle**, on PolyBench.
- **Metrics.**
  - *Speedup:* median of at least 10 runs, pinned to one core, with turbo and SMT disabled where the host allows, and `perf stat` cycles alongside. Ratios over `-O3` are summarized with a geometric mean and 95% bootstrap CIs.
  - *Oracle headroom captured:* $(t_{O3}-t_{adv})/(t_{O3}-t_{oracle})$.
  - *Kendall $\tau$ for each loop:* explains *why* a model wins or loses decisions.
  - *Side effects:* `.text` bytes and compile time (end to end, and the advisor alone) show that nothing else regressed.
  - *Decision agreement:* a confusion matrix of $U^\star$ against `-O3`'s choice.
- **Special hardware.** The x86 host may not be available to the grader. The repository will include the raw per-run CSVs, the extracted blocks, the model predictions, and one script that regenerates every table and figure.
- **Correctness.**
  - PolyBench variants are built with `-DPOLYBENCH_DUMP_ARRAYS`, and their output is compared with an `-O0` reference.
  - `llvm-test-suite` programs are checked against their `lit` reference outputs.
  - Variants are also built with `-fsanitize=undefined` as a smoke run.
  - `-Rpass=loop-unroll` remarks confirm that each requested $U$ was applied or rejected.
- **Plots if it works.**
  1. Speedup over `-O3` (y) per benchmark (x), with grouped bars for the Ithemal, uiCA, `llvm-mca` and oracle advisors.
  2. Predicted vs. measured cycles/iteration as a scatter, one panel per model.
  3. Speedup (y) vs. `.text` ratio (x) across $\lambda$, a Pareto front per advisor.
  4. A CDF of $\log_2(U^\star/U_{oracle})$.

## 5. Tiered goals

- **75%:**
  - The plugin, driver and block extraction work end to end on PolyBench with both the `llvm-mca` and Ithemal advisors.
  - The oracle sweep is done.
  - Speedup, headroom captured, `.text` size and $\tau$ are reported against `-O3`, with every variant passing the output checks.
- **100%:**
  - Everything in the 75% goal.
  - The uiCA advisor.
  - TSVC and the `llvm-test-suite` subset, with loop coverage reported.
  - The $\lambda$ trade-off curve.
  - A per-loop failure analysis that classifies every loop where the advisor loses to `-O3` as memory-bound, multi-block, or model error.
- **125%:** either of the following.
  - *An in-compiler advisor in the MLGO style:* the policy is distilled into a small model embedded through LLVM's release-mode `MLModelRunner`, with no external driver, and its compile-time cost is measured.
  - *A second ISA:* an Ithemal-style model retrained on AArch64 blocks timed on the M2, with the evaluation repeated there.

## 6. Schedule and risks

| Wk | Dates | Work | Working at end of week |
|:--|:--------------|:--------------------------------------------------------|:---------------------------|
| 7 | Oct 19–23 | Install LLVM 23, build PolyBench on the x86 host; `-O3` baseline | Baseline timings |
| 8 | Oct 26–30 | Ithemal setup and sanity check on BHive blocks; oracle-sweep harness | **Oracle headroom known** |
| 9 | Nov 2–6 | Plugin, variant generation, block extraction; `llvm-mca` advisor | First advisor end to end |
| 10 | Nov 9–13 | Ithemal advisor on PolyBench; **check-in Nov 13** | First speedup and $\tau$ numbers |
| 11 | Nov 16–20 | uiCA; TSVC; `llvm-test-suite` subset; $\lambda$ sweep | 100% data collected |
| 12 | Nov 23–27 | Failure analysis; stretch goal; report draft | Draft report |
| 13 | Nov 30–Dec 7 | Demo Dec 4; final report and artifact README Dec 7 | Submission |

**Risks and fallbacks.**

1. **The Ithemal artifact will not run.** Its Docker image is built on Debian stretch with Python 2.7 and PyTorch 1.1. *Fallback:* re-implement the Ithemal LSTM in current PyTorch and train it on BHive's public `skl.csv` throughputs. If that also slips, compare `llvm-mca` with uiCA, which keeps the question about decision quality.
2. **The Skylake-to-Cascade Lake mismatch.** The Skylake model was trained on a different core configuration, and EVEX/AVX-512 opcodes in the compiled blocks are outside its vocabulary. *Mitigation:* report the coverage of out-of-vocabulary blocks, and use the uiCA `SKL`-vs-`CLX` gap as a measure of how far apart the two targets are. *Stretch:* fine-tune on blocks measured on the host with the BHive harness.
3. **There is little headroom over `-O3`.** The week-8 oracle sweep detects this early. *Fallback:* emphasize the size objective (same speed, less code) and report a well-explained negative result.
4. **Mapping IR loops to machine blocks is fragile.** *Fallback:* restrict to loops with a single-block body and report coverage.
5. **The host is noisy or virtualized**, so frequency, SMT and perf-counter access may be out of my control. *Mitigation:* check `perf stat -e cycles` in week 7, pin to a core, increase the number of runs, and report variance. If counters are unavailable, use wall-clock medians with bootstrap CIs.
6. **The metadata is overridden, or interacts with the vectorizer.** *Mitigation:* check the remarks, and evaluate both with and without `-fno-vectorize`.

## References

\small

1. A. Monsifrot, F. Bodin, R. Quiniou. A Machine Learning Approach to Automatic Production of Compiler Heuristics. *AIMSA*, 2002.
2. M. Stephenson, S. Amarasinghe. Predicting Unroll Factors Using Supervised Classification. *CGO*, 2005.
3. M. Trofin, Y. Qian, E. Brevdo, Z. Lin, K. Choromanski, D. Li. MLGO: a Machine Learning Guided Compiler Optimizations Framework. *arXiv:2101.04808*, 2021.
4. C. Mendis, A. Renda, S. Amarasinghe, M. Carbin. Ithemal: Accurate, Portable and Fast Basic Block Throughput Estimation using Deep Neural Networks. *ICML*, 2019.
5. Y. Chen, A. Brahmakshatriya, C. Mendis, A. Renda, E. Atkinson, O. Sýkora, S. Amarasinghe, M. Carbin. BHive: A Benchmark Suite and Measurement Framework for Validating x86-64 Basic Block Performance Models. *IISWC*, 2019.
6. A. Renda, Y. Chen, C. Mendis, M. Carbin. DiffTune: Optimizing CPU Simulator Parameters with Learned Differentiable Surrogates. *MICRO*, 2020.
7. A. Abel, J. Reineke. uiCA: Accurate Throughput Prediction of Basic Blocks on Recent Intel Microarchitectures. *ICS*, 2022.
8. O. Sýkora, P. M. Phothilimthana, C. Mendis, A. Yazdanbakhsh. GRANITE: A Graph Neural Network Model for Basic Block Throughput Estimation. *IISWC*, 2022.
9. A. Haj-Ali, N. K. Ahmed, T. Willke, Y. S. Shao, K. Asanovic, I. Stoica. NeuroVectorizer: End-to-End Vectorization with Deep Reinforcement Learning. *CGO*, 2020.
10. C. Cummins et al. CompilerGym: Robust, Performant Compiler Optimization Environments for AI Research. *CGO*, 2022.
11. S. Maleki, Y. Gao, M. J. Garzarán, T. Wong, D. A. Padua. An Evaluation of Vectorizing Compilers. *PACT*, 2011.
