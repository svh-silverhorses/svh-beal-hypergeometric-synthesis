# What Improved (SVH v1 → SVH v2) — Executive Transformation Ledger

> **Navigation:** [Repository Home](../README.md) &nbsp;|&nbsp; [Theorem Census](../THEOREM_CENSUS.md) &nbsp;|&nbsp; [Architecture Guide](../GUIDE_Architecture_and_V1_to_V2_Improvements.md) &nbsp;|&nbsp; **What Improved** &nbsp;|&nbsp; [Where the Conjecture Stands](../where-the-conjecture-stands/README.md)

This folder documents **every concrete mathematical, formal-verification, algorithmic, applied, and graphical improvement** implemented between SVH v1 ([`svh-beal-conjecture`](https://github.com/svh-silverhorses/svh-beal-conjecture) + [`svh-fractions-to-complexplane-step-by-step-unified-textbook`](https://github.com/svh-silverhorses/svh-fractions-to-complexplane-step-by-step-unified-textbook)) and **SVH Unified Synthesis v2** — scored on the exact same open equations ($\mathcal{P}, \mathcal{R}, \mathcal{T}, \mathcal{U}_{\text{geo}}$) established in [`svh-theorem-comparison-parsability-practicality-atlas`](https://github.com/svh-silverhorses/svh-theorem-comparison-parsability-practicality-atlas).

![What Improved From SVH v1 to v2 Across All 10 Pairs](../figures/fig_07_what_improved_v1_to_v2_matrix.svg)

---

## 1. Headline Transformation Summary (All 6 Domains)

Every single head-to-head pair (`10/10`) rose between **`+3.8` and `+9.9` Balanced Nash points**, with **zero regressions** and both prior external deficits (**Pair 4B** and **Pair 5B**) decisively flipped into SVH v2 leads (full CSV artifact: [`v1_to_v2_improvement_summary.csv`](v1_to_v2_improvement_summary.csv)):

| Domain / Revision | Core Limitation Identified in SVH v1 | Concrete V2 Implementation Shipped | Exact Measured Lift (Bal Nash) | Deep-Dive Artifact |
| :---: | :--- | :--- | :---: | :--- |
| **Rev 01** (`1A`, `1B`) | Lean 4 `ProofE`/`ProofF` verified symplectic kills one prime at a time (`ZMod 11`, `ZMod 13`); Buium $p$-derivations contrasted briefly | **Kernel-verified Mathlib4 PR** (`0` errors, `0` warnings, `0` `sorry`s) proving `864a1^(-3)` kill for **all primes $p \equiv 11, 13 \pmod{24}$** + universal odd $p$ mod-16 lock + Dual Wronskian matrix | `80.00 → 83.91` (`+3.91`) | [Rev 01](../revisions/01_Mathlib4_Upstream_PR_and_Dual_Norm_Wronskian.md) |
| **Rev 02** (`2A`, `2B`) | Level-11 $`X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1`$ rank-1 obstruction blocked elementary Chabauty and pushed FNS (2020) onto GRH | **Joint 3-Layer Non-GRH `(3, 4, 13)` Stack** meshing BDMTV (2019 *Annals*) `7`-point $`X_{\mathrm{ns}}^+(13)`$ closure + Lean `A03` twist kills + Rank-3 Eisenstein trace sparsity | `75.29 → 81.97` (**`+6.68`**) | [Rev 02](../revisions/02_Joint_3413_Frontier_BDMTV_plus_SVH_A03.md) |
| **Rev 03** (`3A`, `3B`) | Proof-Collision bounds sat separately from Pasten (2024) and did not emit live target certificates up to Gen-8's $10^{54}$ peak | **Executable Landing-Strip Target Calculator** certifying $`C_0^{\max}`$ from $10^{21.15}$ (`(3, 5, 7)`) up to **$10^{109.24}$** (`(4, 5, 23)`) mapped directly against Pasten's subexponential chasm | `79.78 → 83.59` (`+3.81`) | [Rev 03](../revisions/03_Proof_Collision_Landing_Strip_vs_Pasten_Subexponential_Chasm.md) |
| **Rev 04** (`4A`, `4B`) | Ch03 lacked indefinite summation, non-existence proofs, WZ 1-line proof certificates, Picard–Fuchs ODE, and DLMF Ch. 16 unification | **Zero-dependency exact $\mathbb{Q}$ PWZ (*A=B*) + NIST DLMF Ch. 16 Engine (`19/19` live certs):** Gosper solver, harmonic non-summability proof, Pfaff–Saalschütz $`{}_3F_2(1)`$ WZ cert, DLMF §16.2 excess $s = -1 \implies K = 0.7892164650$, §16.8 3rd-order ODE, §16.3 slope $187/216$, §16.12 Clausen square | `78.05 → 86.42` (**`+8.38`**; **Pair 4B `#1` at `92.7`**) | [PWZ & DLMF Artifact](02_PWZ_and_DLMF_Before_After_Artifact.md) |
| **Rev 05** (`5A`, `5B`) | Rational Newsvendor odds $\frac{x}{x+1}$ lacked general stochastic quantiles; $H$-filter unlinked from DFT; $`W_6`$ risked quantum-optics ambiguity | **Stochastic AHM Newsvendor** (Normal $`\Phi_{\text{norm}}`$, Exponential, Log-Normal $`Q^{\ast}`$), **Simpson–DFT proven to `2.22e-16`**, Needham cross-ratio $\Phi$ invariance, and clean classical $`W_6`$ vs. Hillery–Zubairy boundary | `83.74 → 89.26` (**`+5.52`**; flips `5B` vs. `86.3`) | [Rev 05](../revisions/05_Unified_Visual_CA_Stochastic_Newsvendor_DFT_and_Quantum_Optics.md) |
| **Rev 06** (Global) | Complementarity uplift was projected hypothetically; SVGs contained raw ASCII math like `theta^3` and `Gamma(...)` | **Full open-formula v2 re-scoring (`79.37 → 85.03`)**, `20`-rule automated auditor, and **`9` typeset high-contrast bold SVGs** using real mathematical Unicode glyphs & `<tspan>` super/subscripts | `79.37 → 85.03` (**`+5.66`**) | [Side-by-Side Changelog](01_Side_by_Side_V1_vs_V2_Changelog.md) |

---

## 2. Files & Artifacts Inside `what-improved/`

- [**`01_Side_by_Side_V1_vs_V2_Changelog.md`**](01_Side_by_Side_V1_vs_V2_Changelog.md) — Complete, file-by-file, theorem-by-theorem delta catalog from v1 to v2 across Lean 4, Ruby symbolic solvers, applied probability, and editorial graphics.
- [**`02_PWZ_and_DLMF_Before_After_Artifact.md`**](02_PWZ_and_DLMF_Before_After_Artifact.md) — Deep, plain-English + exact-LaTeX side-by-side breakdown of how **Petkovšek–Wilf–Zeilberger (*A=B*)** and **NIST DLMF Chapter 16** upgraded SVH's hypergeometric staircase and Rank-3 motive.
- [**`v1_to_v2_improvement_summary.csv`**](v1_to_v2_improvement_summary.csv) — Machine-readable domain-level uplift ledger synchronized directly with [`scripts/build_v2_atlas.rb`](../scripts/build_v2_atlas.rb).
