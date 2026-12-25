# Side-by-Side Foundations → Synthesis Changelog (Every Theorem, Algorithm, Proof & Graphic)

> **Navigation:** [← What Improved Home](README.md) &nbsp;|&nbsp; [PWZ & DLMF Artifact →](02_PWZ_and_DLMF_Before_After_Guide.md) &nbsp;|&nbsp; [Where the Conjecture Stands](../where-the-conjecture-stands/README.md) &nbsp;|&nbsp; [Repository Home](../README.md)

This changelog provides exact traceability from every gap identified in [`svh-theorem-comparison-parsability-practicality-atlas`](https://github.com/svh-silverhorses/svh-theorem-comparison-parsability-practicality-atlas) to the verified artifact shipped in SVH Unified Hypergeometric & Mathlib4 Synthesis.

---

## 1. Formal Verification & Number Theory (`Ch. 01` & `Ch. 02`)

| Component | Foundations Edition State | Unified Synthesis Upgraded State | Exact Artifact & Verification |
| :--- | :--- | :--- | :--- |
| **Symplectic Kill of `864a1^(-3)`** | Proved separately for $p = 11$ (`ZMod 11`) and $p = 13$ (`ZMod 13`) via `decide`. | Proved simultaneously for **every prime $p \equiv 11$ or $13 \pmod{24}$** via Mathlib's `legendreSym.at_two`, `quadratic_reciprocity_one_mod_four`, and `quadratic_reciprocity_three_mod_four`. | [`A03_Halberstadt_Symplectic_PR.lean`](../lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean) (`lake env lean`: `0` errors, `0` warnings, `0` `sorry`) |
| **Window-2 Mod-16 Lock** | Manual degree-11 and degree-13 binomial expansions. | Universal induction proving $r^4 \equiv 1 \pmod{16}$ for all odd $r$, locking $C \equiv 9 \pmod{16}$ across **every odd exponent $p \ge 1$**. | `universal_window2_mod16_lock` (kernel-verified) |
| **Halberstadt $\mathrm{III}^{\ast}$ Root Number** | Embedded inside project-specific `ProofE` scripts. | Standalone Mathlib4-ready `halberstadtIIIStarW2` definition + `kill_864b1_p2_halberstadt_mod8` targeting Pillar 3 of the 5-Pillar Mathlib Chasm. | `kill_864b1_p2_halberstadt_mod8` (kernel-verified) |
| **Gate-2 Frontier Strategy** | Centered on $(3, 4, 11)$, where $`X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1`$ has Mordell–Weil rank 1. | Re-centered on **Joint `(3, 4, 13)`** coupling BDMTV's (2019 *Annals*) unconditional 7-point $`X_{\mathrm{ns}}^+(13)`$ closure with SVH Lean `A03` kills and Rank-3 Eisenstein trace sparsity (`20.7%` at $q=37$, `56.8%` at $q=157$). | [Ch. 02](../chapters/02_Non_GRH_3_4_13_Pipeline_BDMTV_and_A03.md) (`Pair 2B`: `72.5 → 81.2`, **`+8.8`**) |
| **Buium $p$-Derivation Contrast** | Focused primarily on Archimedean explosion ($`\lvert W_{2,3} \rvert \approx 10^{155.5}`$ on Reyssat's triple). | Unified 3-regime comparison table (`k[X]`, arithmetic derivative $n'$, Buium $`\delta_p`$) honoring both SVH's Archimedean wall and Buium's positive $p$-adic Manin–Mumford / Chabauty geometry. | [Ch. 01](../chapters/01_Mathlib4_Symplectic_PR_and_Dual_Wronskian.md) (`Pair 1B`: `76.5 → 80.5`) |

---

## 2. Proof-Collision Inversion & Analytic Chasm (`Ch. 03`)

| Component | Foundations Edition State | Unified Synthesis Upgraded State | Exact Artifact & Verification |
| :--- | :--- | :--- | :--- |
| **Landing-Strip Ceilings** | Reported statically on `(3, 5, 7)` and `(3, 4, 13)`. | Live automated `log10(C0_max)` engine spanning `(3, 5, 7)` ($10^{21.15}$), `(3, 4, 13)` ($10^{27.14}$), `(3, 4, 23)` ($10^{41.29}$), and peak `(4, 5, 23)` (**$10^{109.24}$** at $M_{\text{floor}} = 10^{54.0}$). | [`svh_pwz_dlmf_engine.rb`](../scripts/svh_pwz_dlmf_engine.rb) (`COLL-3357`..`COLL-4523`) |
| **Pasten (2024) Interface** | Mentioned qualitatively. | Quantitatively mapped against Stewart–Tijdeman (1986), Stewart–Yu (2001), and Pasten (*Inventiones*, 2024), pinpointing the exact subexponential-to-polynomial barrier. | [Ch. 03](../chapters/03_Proof_Collision_Landing_Strip_vs_Pasten_ABC.md) & [`fig_03`](../figures/fig_03_landing_strip_vs_pasten_chasm.svg) |

---

## 3. Symbolic Summation, Hypergeometric Motives & Applied Upgrades (`Ch. 04` & `Ch. 05`)

| Component | Foundations Edition State | Unified Synthesis Upgraded State | Exact Artifact & Verification |
| :--- | :--- | :--- | :--- |
| **Indefinite Summation** | Ad-hoc closed forms for specific rational clocks. | Complete exact $\mathbb{Q}$ **Gosper's Algorithm** (`QPoly` + exact Gaussian elimination over $\mathbb{Q}$), solving SVH Stage-4 Double-Pole clocks and proving harmonic non-summability (`GOSP-01`..`GOSP-04`). | [`svh_pwz_dlmf_engine.rb`](../scripts/svh_pwz_dlmf_engine.rb) (`VERIFIED_EXACT_Q`) |
| **Definite Hypergeometric Proofs** | Multi-step manual algebra. | **4 pointwise WZ 1-line rational certificates** (`WZ-01`..`WZ-04`), including balanced Pfaff–Saalschütz $`{}_3F_2(1)`$ and SVH's $H=1$ Lobe–Seam parity filter. | [`SVH_PWZ_DLMF_Verified_Certificates.csv`](../data/SVH_PWZ_DLMF_Verified_Certificates.csv) |
| **Rank-3 $`{}_3F_2`$ Analytic Spine** | Empirical infinite product for $0.7892164650$; no differential equation. | **NIST DLMF Ch. 16 unification:** §16.2 excess $s = -1 \implies K = 0.7892164650$, §16.8 exact 3rd-order Picard–Fuchs ODE (`0/1` residual, $m=1\dots 25$) with MUM(0) & non-logarithmic $\infty$ branches, §16.3 exact `Bezel-Barrier Tangent` slope $187/216$, §16.5 Beta lift, §16.12 Clausen square. | [PWZ & DLMF Artifact](02_PWZ_and_DLMF_Before_After_Guide.md) (`Pair 4B`: **`92.7`**, #1 overall) |
| **Newsvendor Model** | Rational fractile wheel $F^{\ast} = \frac{x}{x+1}$ only. | Full **Arrow–Harris–Marschak (AHM) stochastic quantile engine** outputting exact $Q^{\ast}$ across Normal $`\Phi_{\text{norm}}`$, Exponential, and Log-Normal demand distributions (`AHM-NV-01`). | [Ch. 05](../chapters/05_Needham_Stochastic_Newsvendor_DFT_and_Optics.md) (`Pair 5B`: **`88.3`**, beats `86.3`) |
| **Harmonic Filter & Optics** | Lobe–Seam filter unlinked from DFT; $`W_6`$ risked entanglement confusion. | Proven equivalent to **$2H$-point polyphase DFT** at $H = 6$ to `2.22e-16` (`SIMP-DFT-H6`); rigorous boundary separating classical $`W_6 = \pm 8.00`$ from Hillery–Zubairy operator witnesses. | [`fig_05`](../figures/fig_05_stochastic_newsvendor_dft_and_optics.svg) |

---

## 4. Typography, Editorial Graphics & Quality Assurance (`Ch. 06`)

| Component | Foundations Edition / Early Draft State | Unified Synthesis Final Polished State |
| :--- | :--- | :--- |
| **Comparative Atlas & Textbook Laws (Category A2)** | All `5` Comparative Atlas theorems (`M.1`–`S.3`) and `3` Unified Textbook structural laws existed only as prose algebraic derivations (`86/94` machine-verified). | Promoted all **`8` laws into kernel-verified Lean 4 + Mathlib4** ([`AtlasAndTextbookLaws.lean`](../lean4/SvhUnified/AtlasAndTextbookLaws.lean), `0` errors, `0` warnings, `0 sorryAx`, `#print axioms` logged in [`AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt)), lifting the audited ecosystem to **`75` Lean 4 (`A1: 67` + `A2: 8`) + `19` Exact-ℚ = `94/94` (`100%` machine-verified)**. |
| **Mathematical Typography in SVGs** | Raw ASCII math strings (`theta^3`, `Gamma(2/3)`, `10^109.24`, `delta_p`, `gamma in Z`, Cauchy-Schwarz ASCII norm). | **True mathematical Unicode & SVG `<tspan>` super/subscripts** across all bold SVGs (`θ³ − t(θ + 2/3)...`, `Γ(2/3)`, `10¹⁰⁹·²⁴`, `δₚ(x)`, `γ ∈ ℤ`, $\lvert\langle a \cdot b\rangle\rvert^2 \gt \langle a^{\dagger}a\rangle\langle b^{\dagger}b\rangle$) plus plain-English operator labels (`θ = t · d/dt`). |
| **Automated Quality Gate** | Manual visual inspection only. | **22-rule automated auditor** ([`scripts/audit_repo.rb`](../scripts/audit_repo.rb)) checking live Ruby execution, all `6` CSV ledgers, both Lean 4 modules + `#print axioms` log, REXML SVG integrity, GitHub CommonMark subscript/brace/italic MathJax rules, broken links/images, and banning raw ASCII math strings inside every SVG. |
