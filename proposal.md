# Learned Throughput Models as Loop-Unrolling Advisors in LLVM

Rafe Murray

EECE 578A Project Proposal · Type A (new technique) · 23 October 2026

## 1. Problem

LLVM's `LoopUnrollPass` chooses unroll counts with _size_ thresholds. Full
unrolling is allowed up to an estimated 300 cost units at `-O3`
(`-unroll-threshold-aggressive`). On x86, _partial and runtime_ unrolling, the
decision that matters for loops with large or unknown trip counts, is capped by
the scheduling model's `LoopMicroOpBufferSize`. That cap is 50 micro-ops for
Skylake-server/Cascade Lake, and it comes from
`BasicTTIImpl::getUnrollingPreferences`. Neither threshold asks _whether the
unrolled body runs faster per original iteration on this microarchitecture_. As
a result, the heuristic unrolls loops whose throughput is already bound by a
port or a dependency chain, adding code for no gain. It can also under-unroll
loops where loop overhead (increment, compare, branch) competes for issue slots.

**Question.** For each innermost loop, choose the unroll factor
$U \in \{1,2,4,8,16\}$ that minimizes _predicted cycles per original iteration_,
where the prediction comes from a learned basic-block throughput model
(Ithemal). Does this choice (a) run faster than `-O3`'s choice, or (b) match
`-O3`'s speed with less code? **Measured by:**

- execution-time speedup over `-O3` (geometric mean);
- the fraction of _oracle_ headroom captured, where the oracle picks the best
  $U$ per loop by measurement;
- `.text` size;
- compile time;
- decision quality: Kendall $\tau$ between predicted cycles and measured time
  per original iteration across $U$.

## 2. Background and prior work

**Learned unrolling.** Monsifrot et al. [1] learned a binary unroll decision
with decision trees. Stephenson and Amarasinghe [2] predicted the unroll factor
from static loop features with nearest-neighbour and SVM classifiers in ORC.
Their classifiers chose the best factor for 65% of loops and improved SPEC 2000
by 5% (9% on SPECfp). Both learn a mapping _from features to factors_, which
requires expensive per-loop labels measured on the target.

**ML in production compilers.** MLGO [3] added `MLModelRunner`-based advisors to
LLVM. In tree today there are three: inlining (for size), register-allocation
eviction and register-allocation priority. A "release mode" runner executes an
ahead-of-time-compiled model inside the compiler. There is no learned unroll
advisor; unrolling still uses the thresholds above.

**Basic-block throughput models.** Ithemal [4] is a hierarchical LSTM over x86
instructions that predicts steady-state block throughput. Its worst-case average
error is 10.5%, against best cases of 19.6% for `llvm-mca` and 22.5% for IACA.
BHive [5] provides about 300k basic blocks with measured throughputs on Ivy
Bridge, Haswell and Skylake. Each block is timed in an unrolled loop with
L1-resident data. DiffTune [6] learns `llvm-mca`'s parameters, uiCA [7] is an
analytical pipeline simulator. On an improved BHive set it is usually within 1%
of measurement, roughly an order of magnitude better than earlier tools, Ithemal
included. GRANITE [8] uses a graph neural network. For learned loop decisions
more broadly, NeuroVectorizer [9] picks vectorization and interleave factors
with RL, and CompilerGym [10] packages such decisions as environments.

**The gap.** Throughput models are evaluated on _prediction error for isolated
blocks_, never on whether they make better _compiler decisions_. Meanwhile, the
stock unroller makes a throughput-sensitive decision with a size proxy. This
project connects the two and measures how much BHive accuracy is worth at the
level of decisions.

## 3. Idea

A BHive-style model predicts the steady-state cycles of a block _executed
repeatedly in a loop_, which is exactly what an unroll decision trades off.
Unrolling by $U$ amortizes loop overhead and widens the scheduling window, at a
cost in code size. With $T(B_U)$ the predicted throughput of the loop body
unrolled $U$ times, the advisor picks
$$U^\star = \arg\min_U \; T(B_U)/U \;+\; \lambda\cdot \mathrm{size}(B_U),$$
where $\lambda$ is a small size penalty swept during evaluation. Because the
model sees port pressure and dependency chains, it can decline unrolling that
adds code but no throughput, and unroll further where loop overhead dominates.

**Design.**

1. A new-pass-manager plugin (`UnrollAdvisor`, `-fpass-plugin`) tags each
   innermost loop that LLVM considers unrollable with a stable ID.
2. For each loop and each $U$, a Python driver sets `llvm.loop.unroll.count`$=U$
   and runs `llc` to produce x86 assembly. It extracts the loop-body machine
   block with a small `MachineLoopInfo`-based `llc` pass, cross-checked against
   `.loc` lines, and scores the block with Ithemal (and with
   `llvm-mca -mcpu=cascadelake` and `uiCA -arch CLX` for comparison).
3. The driver writes $U^\star$ back as metadata and compiles normally at `-O3`.

Legality stays with LLVM's own unroller, and the advisor only chooses the
factor, so every observed difference comes from the decision. **Expected
limitations, measured rather than assumed:** the model is block-local, and it
assumes L1 hits, so it will mispredict memory-bound loops. Multi-block bodies
are scored by their latch block or a frequency-weighted sum of blocks, with
coverage reported.

## 4. Evaluation plan

- **Infrastructure.** LLVM 23.1.4 (commit `7a941dfb`), the latest stable
  release. I have no root on the server, so instead of apt.llvm.org I use the
  official `LLVM-23.1.4-Linux-X64` release archive, with its SHA-256 checked
  against GitHub's published digest. The out-of-tree plugin builds against that
  release's headers and CMake package, and a Python driver runs the experiments.
  `/tmp` on the server is RAM-backed and the home quota has only 1.5 GB free, so
  a setup script re-fetches and verifies the toolchain into `/tmp` when needed.
    - _Measurement:_ the UBC SSH server (`ssh-linux2.ece.ubc.ca`). It is a KVM
      guest with 8 vCPUs, reported as "Intel Xeon Processor (Cascadelake)",
      with one thread per core, running Ubuntu 24.04.4. It is shared, with
      about 200 users logged in. Clang targets it with `-march=cascadelake`,
      which keeps LLVM's default preference for 256-bit vectors on this core.
    - _What the server does not allow:_ there is no root, so I cannot pin
      frequency or disable turbo. `kernel.perf_event_paranoid` is 4, so
      hardware performance counters (`perf stat -e cycles`) are unavailable.
      All timing is therefore wall-clock.
    - _Cost models:_
        - **Ithemal:** the BHive-trained `skl` model from
          `ithemal/Ithemal-models`, run in the project's Docker image (Debian
          stretch, Python 2.7, PyTorch 1.1). Scoring a block needs no target
          hardware, so Ithemal and uiCA run on my development machine and only
          timing runs on the server. No Cascade Lake model exists, but
          Cascade Lake shares the Skylake core, so the Skylake model is a
          _proxy_. How much that costs is part of the evaluation.
        - **uiCA:** `-arch CLX`, at commit `6ebeeab`.
        - **`llvm-mca`:** from the same LLVM, `-mcpu=cascadelake`, which uses
          the `SkylakeServerModel`. Development happens on an M2, but every
          reported timing comes from the UBC SSH server.
    - **Baseline (done, 2026-10-23).** PolyBench `gemm`, LARGE dataset,
      `-march=cascadelake`, 10 runs pinned with `taskset`:

      | Config                  | Median  | Fastest–9th of 10 | `.text` | Compile |
      | :---------------------- | ------: | :---------------- | ------: | ------: |
      | `-O3`                   | 0.362 s | 0.351–0.372 s     | 2,910 B | 0.28 s  |
      | `-O3 -fno-unroll-loops` | 0.419 s | 0.405–0.457 s     | 1,909 B | 0.16 s  |

      Unrolling gives `gemm` a 1.16× speedup at `-O3`. That is real headroom for
      the unroll decision, at a cost of 52% more `.text`. The `-O3` output matches
      the `-O0` reference exactly (MEDIUM dataset, `POLYBENCH_DUMP_ARRAYS`).
      Each config also had outlier runs, of 0.59 s and 0.92–0.93 s, because the
      server is shared.
- **Benchmarks.**
    - _PolyBench/C 4.2.1_ (30 kernels): loop-dominated and small enough for an
      exhaustive per-loop oracle sweep.
    - _TSVC_ [11] (`llvm-test-suite` `MultiSource/Benchmarks/TSVC`): 151 small
      loops with varied dependence patterns. Most have single-block bodies,
      which is the model's best case.
    - _A subset of `llvm-test-suite` `SingleSource`/`MultiSource` Benchmarks_:
      realistic code with control flow inside loops, which tests coverage and
      robustness.
- **Baselines.**
    - stock `-O3`;
    - `-O3 -fno-unroll-loops`;
    - the same advisor driven by `llvm-mca` and by uiCA. This separates _learned
      on a proxy microarchitecture_ from _analytical on the exact one_.
    - a per-loop measured **oracle**, on PolyBench.
- **Metrics.**
    - _Speedup:_ wall-clock time (`POLYBENCH_TIME`) with each run pinned with
      `taskset`. Because of the outliers in the baseline, each config gets at
      least 30 runs, configs are interleaved run by run so load drift affects
      them all equally, and the median is reported. Ratios over `-O3` are
      summarized with a geometric mean and 95% bootstrap CIs.
    - _Oracle headroom captured:_ $(t_{O3}-t_{adv})/(t_{O3}-t_{oracle})$.
    - _Kendall $\tau$ for each loop:_ explains _why_ a model wins or loses
      decisions.
    - _Side effects:_ `.text` bytes and compile time (end to end, and the
      advisor alone) show that nothing else regressed.
    - _Decision agreement:_ a confusion matrix of $U^\star$ against `-O3`'s
      choice.
- **Special hardware.** If the grader cannot use the UBC SSH server or reproduce
  its conditions, the repository will include the raw per-run CSVs, the
  extracted blocks, the model predictions, and one script that regenerates every
  table and figure.
- **Correctness.**
    - PolyBench variants are built with `-DPOLYBENCH_DUMP_ARRAYS`, and their
      output is compared with an `-O0` reference.
    - `llvm-test-suite` programs are checked against their `lit` reference
      outputs.
    - Variants are also built with `-fsanitize=undefined` as a smoke run.
    - `-Rpass=loop-unroll` remarks confirm that each requested $U$ was applied
      or rejected.
- **Plots if it works.**
    1. Speedup over `-O3` (y) per benchmark (x), with grouped bars for the
       Ithemal, uiCA, `llvm-mca` and oracle advisors.
    2. Predicted cycles vs. measured time per iteration as a scatter, one panel
       per model.
    3. Speedup (y) vs. `.text` ratio (x) across $\lambda$, a Pareto front per
       advisor.
    4. A CDF of $\log_2(U^\star/U_{oracle})$.

## 5. Tiered goals

- **75%:**
    - The plugin, driver and block extraction work end to end on PolyBench with
      both the `llvm-mca` and Ithemal advisors.
    - The oracle sweep is done.
    - Speedup, headroom captured, `.text` size and $\tau$ are reported against
      `-O3`, with every variant passing the output checks.
- **100%:**
    - Everything in the 75% goal.
    - The uiCA advisor.
    - TSVC and the `llvm-test-suite` subset, with loop coverage reported.
    - The $\lambda$ trade-off curve.
    - A per-loop failure analysis that classifies every loop where the advisor
      loses to `-O3` as memory-bound, multi-block, or model error.
- **125%:** either of the following.
    - _An in-compiler advisor in the MLGO style:_ the policy is distilled into a
      small model embedded through LLVM's release-mode `MLModelRunner`, with no
      external driver, and its compile-time cost is measured.
    - _A second ISA:_ an Ithemal-style model retrained on AArch64 blocks timed
      on the M2, with the evaluation repeated there.

## 6. Schedule and risks

| Wk  | Dates        | Work                                                                   | Working at end of week           |
| :-- | :----------- | :--------------------------------------------------------------------- | :------------------------------- |
| 7   | Oct 19–23    | Install LLVM 23.1.4 and PolyBench on the UBC SSH server; `-O3` baseline (**done**) | `gemm` baseline (§4) |
| 8   | Oct 26–30    | Ithemal setup and sanity check on BHive blocks; oracle-sweep harness   | **Oracle headroom known**        |
| 9   | Nov 2–6      | Plugin, variant generation, block extraction; `llvm-mca` advisor       | First advisor end to end         |
| 10  | Nov 9–13     | Ithemal advisor on PolyBench; **check-in Nov 13**                      | First speedup and $\tau$ numbers |
| 11  | Nov 16–20    | uiCA; TSVC; `llvm-test-suite` subset; $\lambda$ sweep                  | 100% data collected              |
| 12  | Nov 23–27    | Failure analysis; stretch goal; report draft                           | Draft report                     |
| 13  | Nov 30–Dec 7 | Demo Dec 4; final report and artifact README Dec 7                     | Submission                       |

**Risks and fallbacks.**

1. **The Ithemal artifact will not run.** Its Docker image is built on Debian
   stretch with Python 2.7 and PyTorch 1.1. _Fallback:_ re-implement the Ithemal
   LSTM in current PyTorch and train it on BHive's public `skl.csv` throughputs.
   If that also slips, compare `llvm-mca` with uiCA, which keeps the question
   about decision quality.
2. **The Skylake-to-Cascade Lake mismatch.** The Skylake model was trained on a
   different core configuration, and EVEX/AVX-512 opcodes in the compiled blocks
   are outside its vocabulary. _Mitigation:_ report the coverage of
   out-of-vocabulary blocks, and use the uiCA `SKL`-vs-`CLX` gap as a measure of
   how far apart the two targets are. Fine-tuning on blocks measured on the
   server is not possible, because BHive's harness reads hardware counters and
   the server blocks them.
3. **There is little headroom over `-O3`.** The week-8 oracle sweep detects this
   early. _Fallback:_ emphasize the size objective (same speed, less code) and
   report a well-explained negative result.
4. **Mapping IR loops to machine blocks is fragile.** _Fallback:_ restrict to
   loops with a single-block body and report coverage.
5. **The UBC SSH server is a shared virtual machine with no hardware counters
   and no root** (confirmed in week 7). Baseline runs had outliers of up to
   2.2× the median. _Mitigation:_ wall-clock timing only, with each run pinned
   with `taskset`; at least 30 runs per config, interleaved; medians with
   bootstrap CIs; runs scheduled at low-load hours; load average logged with
   every run, and runs taken under heavy load repeated. _Fallback:_ if the
   variance still hides the effects, report only the loops whose oracle
   speedup is larger than the measured noise.
6. **The metadata is overridden, or interacts with the vectorizer.**
   _Mitigation:_ check the remarks, and evaluate both with and without
   `-fno-vectorize`.

## References

\small

1. A. Monsifrot, F. Bodin, R. Quiniou. A Machine Learning Approach to Automatic
   Production of Compiler Heuristics. _AIMSA_, 2002.
2. M. Stephenson, S. Amarasinghe. Predicting Unroll Factors Using Supervised
   Classification. _CGO_, 2005.
3. M. Trofin, Y. Qian, E. Brevdo, Z. Lin, K. Choromanski, D. Li. MLGO: a Machine
   Learning Guided Compiler Optimizations Framework. _arXiv:2101.04808_, 2021.
4. C. Mendis, A. Renda, S. Amarasinghe, M. Carbin. Ithemal: Accurate, Portable
   and Fast Basic Block Throughput Estimation using Deep Neural Networks.
   _ICML_, 2019.
5. Y. Chen, A. Brahmakshatriya, C. Mendis, A. Renda, E. Atkinson, O. Sýkora, S.
   Amarasinghe, M. Carbin. BHive: A Benchmark Suite and Measurement Framework
   for Validating x86-64 Basic Block Performance Models. _IISWC_, 2019.
6. A. Renda, Y. Chen, C. Mendis, M. Carbin. DiffTune: Optimizing CPU Simulator
   Parameters with Learned Differentiable Surrogates. _MICRO_, 2020.
7. A. Abel, J. Reineke. uiCA: Accurate Throughput Prediction of Basic Blocks on
   Recent Intel Microarchitectures. _ICS_, 2022.
8. O. Sýkora, P. M. Phothilimthana, C. Mendis, A. Yazdanbakhsh. GRANITE: A Graph
   Neural Network Model for Basic Block Throughput Estimation. _IISWC_, 2022.
9. A. Haj-Ali, N. K. Ahmed, T. Willke, Y. S. Shao, K. Asanovic, I. Stoica.
   NeuroVectorizer: End-to-End Vectorization with Deep Reinforcement Learning.
   _CGO_, 2020.
10. C. Cummins et al. CompilerGym: Robust, Performant Compiler Optimization
    Environments for AI Research. _CGO_, 2022.
11. S. Maleki, Y. Gao, M. J. Garzarán, T. Wong, D. A. Padua. An Evaluation of
    Vectorizing Compilers. _PACT_, 2011.
