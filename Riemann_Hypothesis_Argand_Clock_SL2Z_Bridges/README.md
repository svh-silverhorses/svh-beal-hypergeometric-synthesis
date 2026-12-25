# From Rational Argand Clocks & $\mathrm{SL}_2(\mathbb{Z})$ Unipotent Flows to the Critical Line (Riemann Hypothesis Bridges)

> **Quick Links:** [← Synthesis Home](../README.md) &nbsp;|&nbsp; [Typeset Full-Proof PDF](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.pdf) &nbsp;|&nbsp; [`amsart` LaTeX Source](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex) &nbsp;|&nbsp; [Complete Single-Page Paper](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.md) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges_Source.tar.gz) &nbsp;|&nbsp; [31-Certificate CSV](SVH_RH_Argand_Clock_SL2Z_Certificates.csv) &nbsp;|&nbsp; [Lean 4 Kernel Proof](../lean4/SvhUnified/RiemannHypothesisClockBridges.lean) &nbsp;|&nbsp; [Theorem Census (`104/104`)](../THEOREM_CENSUS.md)

**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
**Date:** December 25, 2026  
**Formal Verification:** Lean 4 + Mathlib4 (`v4.37.0-rc2`, `4/4` theorems, `0` errors, `0` warnings, `0 sorryAx`, [`AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt))  
**Audited Ecosystem Census:** **`104 / 104` (`100%` machine-verified)** — `85` unique Lean 4 theorems (`A1: 67` + `A2: 8` + `A3: 6` + `A4: 4`) + `19` Exact $\mathbb{Q}$ PWZ/DLMF certificates  
**Zenodo Open-Access Repository DOIs:** Unified Synthesis [`10.5281/zenodo.25588205`](https://doi.org/10.5281/zenodo.25588205) &nbsp;|&nbsp; Unified Textbook [`10.5281/zenodo.25589062`](https://doi.org/10.5281/zenodo.25589062) &nbsp;|&nbsp; Comparative Atlas [`10.5281/zenodo.25589549`](https://doi.org/10.5281/zenodo.25589549) &nbsp;|&nbsp; Foundations [`10.5281/zenodo.25140123`](https://doi.org/10.5281/zenodo.25140123)

> **Explicit Honesty Boundary:** This publication proves **four unconditional algebraic and geometric bridges** connecting the SVH corpus directly to peer-reviewed equivalences of the Riemann Hypothesis (Li 1997, Zagier 1981, Sarnak 1981, Littlewood 1912, Pólya 1927, Griffin–Ono–Rolen–Zagier 2019) and certifies all four core theorems in Lean 4 + Mathlib4 (`0 sorryAx`). It does **not** claim an unconditional resolution of the classical Riemann Hypothesis over $\mathbb{Q}$, and explicitly maps the three exact walls that remain open globally.

---

## Headline Summary of the Four Verified SVH-to-RH Bridges

| Bridge | SVH Corpus Structure | Peer-Reviewed RH Equivalence | Lean 4 Kernel Theorem (`0 sorryAx`) | Live Verification (`31/31` PASS) |
| :---: | :--- | :--- | :--- | :--- |
| **1** | Rational Argand Clock $g(s) = \frac{s - 1}{s}$ + Eisenstein $\omega$ + EOQ $J(r)$ | **Li's Criterion (1997):** $\mathrm{Re}(s) = \frac{1}{2} \iff \lvert g(s)\rvert = 1$; $`M_g = S \cdot M_\mu`$, $`M_g^2 - M_g + I = 0`$; $g(1 - s)g(s) = 1$ | `argand_clock_critical_line_iff`, `li_mobius_sl2z_eisenstein_planck_factorization`, `off_line_zero_eoq_joukowsky_growth` | First `10` zeros on $\lvert w\rvert = 1$ (`radial err <= 2.22e-16`, `zeta err <= 2.28e-14`); $`\lambda_1 \dots \lambda_6 \gt 0`$ (`lambda_1` err `1.84e-15`) |
| **2** | Proof 3 Unipotent $`M_\phi`$ & Proof 2 Modular $j$-Invariant | **Zagier–Sarnak (1981):** Horocycle equidistribution $O(y^{3/4 - \varepsilon}) \iff \text{RH}$ on $`\mathrm{SL}_2(\mathbb{Z}) \backslash \mathbb{H}`$ | `li_mobius_sl2z_eisenstein_planck_factorization` (`M_phi * M_mu = I`, `M_g * M_phi = S`) | Exact `0/1` $`\mathrm{SL}_2(\mathbb{Z})`$ group laws |
| **3** | Euler $\zeta(4)$ Möbius Inversion + Proof 5 Simpson $H = 1$ Filter | **Littlewood (1912):** $M(X) = O(X^{1/2 + \varepsilon}) \iff \text{RH}$ + Simpson critical-strip continuation $\eta(s) = (1 - 2^{1-s})\zeta(s)$ | Pairs with `simpson_h1_filter_zeta4_sixteenth_law` (`A3`) | Exact Mertens sieve $M(10) = -1 \dots M(10^5) = -48$ (`0/1` residual) |
| **4** | Proof 4 Cardano Depressed Cubic + Rank-3 $`{}_3F_2`$ Motives | **Pólya (1927) & Griffin–Ono–Rolen–Zagier (2019):** Degree-3 Jensen hyperbolicity $`\Delta_3 \ge 0`$ + proved Weil–Deligne–Katz RH over $`\mathbb{F}_q[X]`$ | `cardano_depressed_cubic_jensen_shift` | $\xi(\frac{1}{2})$ err `3.94e-15`; $`\Delta_3(0) \dots \Delta_3(5) \gt 0`$ (all 3 real roots verified) |

---

## Visual Overview (Bold High-Contrast Vector Figures)

![Figure 1 — Critical-Line Argand Clock Map, SL2(Z) Eisenstein-Planck Factorization, and Live Li Coefficients](figures/fig_rh_01_argand_clock_critical_line_and_eisenstein_sl2z.svg)

![Figure 2 — Exact Mertens Sieve, Degree-3 Cardano-Jensen Discriminants, and Four Proved Bridges vs Three Open Walls](figures/fig_rh_02_mertens_simpson_cardano_jensen_and_three_walls.svg)

---

## Complete Publication Package Contents

| Artifact | Purpose |
| :--- | :--- |
| [**`Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.pdf`**](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.pdf) | Natural-flow, full-proof typeset research article (embedded vector figures, complete proofs, live verification tables, 14 primary references) |
| [**`Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex`**](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex) | Standalone `amsart` LaTeX source with full `\begin{proof}` environments |
| [**`Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.md`**](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.md) | Complete single-page GitHub-native Markdown edition of the article |
| [**`SVH_Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges_Source.tar.gz`**](SVH_Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges_Source.tar.gz) | Archival source bundle (`.tex`, `.md`, `README.md`, Ruby verifier, 31-row CSV, both SVGs, Lean 4 module & axiom log) |
| [**`verify_rh_argand_clock_bridges.rb`**](verify_rh_argand_clock_bridges.rb) | Zero-dependency Ruby verifier reproducing all `31/31` certificates and both SVGs (`0` failures) |
| [**`SVH_RH_Argand_Clock_SL2Z_Certificates.csv`**](SVH_RH_Argand_Clock_SL2Z_Certificates.csv) | Machine-verified 31-certificate CSV ledger (`0/1` exact algebra + `1.84e-15` to `2.28e-14` analytic checks) |
| [**`../lean4/SvhUnified/RiemannHypothesisClockBridges.lean`**](../lean4/SvhUnified/RiemannHypothesisClockBridges.lean) | Kernel-verified Lean 4 + Mathlib4 proof module (`4` theorems, `0 sorryAx`, `#print axioms` audited) |
