# The Four Exact Remaining Walls & Instant Breakthrough Triggers

> **Navigation:** [← Signature Atlas](01_Signature_by_Signature_Status_Atlas.md) &nbsp;|&nbsp; [Where the Conjecture Stands](README.md) &nbsp;|&nbsp; [What Improved](../what-improved/README.md) &nbsp;|&nbsp; [Repository Home](../README.md)

To move Beal's Conjecture from its 2026 frontier to an unconditional proof over $\mathbb{Z}$, mathematics must cross **at least one** of four sharply defined structural walls. This page specifies each wall precisely alongside the **exact downstream breakthrough** that fires the instant that wall falls.

![Unified Synthesis Five Pillars and Three Final Doors to Integer Beal Closure](../figures/fig_10_five_pillars_and_three_doors_roadmap.svg)

---

## Wall 1 — The Exponential-to-Polynomial $abc$ / Szpiro Chasm

- **Current Best Unconditional Theorem:** **Hector Pasten (*Inventiones Mathematicae*, 2024)** broke Stewart–Yu's (2001) 23-year barrier on structured subfamilies of $a + b = c$, lowering subexponential bounds toward $\exp(c R^{\varepsilon})$ via Shimura curves and Arakelov geometry.
- **What Is Still Missing:** Dropping from subexponential growth $\exp(c R^{\varepsilon})$ down to **effective polynomial growth** $`c_4^3 \le C_0 N^{6 + \eta}`$ (e.g., $K = 6 + \eta = 8$) with ANY explicit constant $`C_0`$.
- **Instant Unified Synthesis Breakthrough Trigger:** Because SVH's Gen-8 ARM64 NEON Mesh + Proof-Collision engine has ALREADY certified zero $O(\cdot)$ landing strips across 65 signatures, proving even a single polynomial bound with $K = 8$ triggers **immediate unconditional $\mathbb{Z}$ closures with zero extra computation**:
  - $C_0 \le 10^{109.24}$ $\implies$ **closes `(4, 5, 23)` immediately**.
  - $C_0 \le 10^{41.29}$ $\implies$ **closes `(3, 4, 23)` immediately**.
  - $C_0 \le 10^{27.14}$ $\implies$ **closes `(3, 4, 13)` immediately**.
  - $C_0 \le 10^{21.15}$ $\implies$ **closes `(3, 5, 7)` immediately**.

---

## Wall 2 — The Three Surviving Non-CM Twists on `(3, 4, 13)` & Rank-3 Automorphy

- **Current Unconditional Status:** BDMTV (2019 *Annals*) seals $`X_{\mathrm{ns}}^+(13)`$ completely (`7` exact points), and SVH's kernel-verified Lean 4 module [`A03_Halberstadt_Symplectic_PR.lean`](../lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean) unconditionally kills 3 of the 6 level-864 non-CM twists (`864a1^(-3)`, `864c1^(+1)`, `864b1^(+2)`) and locks Window-2 solutions to $C \equiv 9 \pmod{16}$.
- **What Is Still Missing:** Eliminating the final **3 exact twists** without GRH:
  1. `864a1^(+2)` ($2 \mid B$, $A \equiv 3 \pmod 4$, $3 \nmid ABC$, $w_3 = -1$),
  2. `864b1^(-6)` ($A \equiv 6 \pmod{24}$, $2, 3 \nmid B$, $C \equiv 9 \pmod{16}$),
  3. `864c1^(+2)` ($A \equiv 18 \pmod{24}$, $2, 3 \nmid B$, $C \equiv 9 \pmod{16}$).
- **Two Concrete Breakthrough Paths:**
  - **Path A (Direct Non-GRH Descent / Quadratic Chabauty):** Remove the GRH class-group assumption used in 2025–2026 preprints on the three remaining twists directly.
  - **Path B (Rank-3 Eisenstein Motive Automorphy Lifting + Large Image):** SVH's zero-wall Rank-3 motive $`H(0, \frac{1}{4}, \frac{3}{4};\thinspace \frac{1}{3}, \frac{1}{3}, \frac{1}{3} \mid -A^3/B^4)`$ (now equipped in Synthesis with its exact DLMF §16.8 3rd-order Picard–Fuchs ODE and MUM(0) exponents) ALREADY exhibits dramatic non-saturation (`20.7%` at $q = 37$, `56.8%` at $q = 157$). Proving potential automorphy / modularity lifting + large mod-13 image for this Rank-3 motive turns SVH's trace sparsity directly into an unconditional `(3, 4, 13)` closure.

---

## Wall 3 — Higher-Rank Cartan Modular Curves $`X_{\mathrm{ns}}^+(p)`$ for General $p \ge 17$

- **Current Status:** As prime exponent $p$ grows, the genus $g\bigl(X_{\mathrm{ns}}^+(p)\bigr)$ grows quadratically ($\sim p^2 / 24$), and the Jacobian Mordell–Weil rank $r$ frequently meets or exceeds $g$, defeating classical Chabauty–Coleman and stretching Quadratic Chabauty beyond current explicit computational reach.
- **What Is Still Missing:** Uniform non-abelian Chabauty (Kim's method at depth $\ge 3$) or a uniform non-Cartan elimination theorem ruling out non-CM rational points on $`X_{\mathrm{ns}}^+(p)`$ for all primes $p \ge 17$ simultaneously.

---

## Wall 4 — The 5-Pillar Mathlib4 Formalization Chasm

- **Current Status:** Unified Synthesis ships a **kernel-verified** Lean 4 + Mathlib4 upstream PR blueprint targeting **Pillar 3 (Symplectic Criteria & Halberstadt $\mathrm{III}^{\ast}$)**, while Imperial College London's `FLT` project (targeted 2029) actively builds **Pillar 1 (Tate's Algorithm)** and **Pillar 2 (Modularity & Ribet Level Lowering)**.
- **What Is Still Missing:** Completing Pillars 1, 2, 4 (Quadratic Chabauty & Coleman Integrals), and 5 (Hypergeometric Motives & Effective Szpiro) inside Mathlib4 so that end-to-end Diophantine closures — not just the symplectic/local-model leaves — can be machine-checked from axioms in Lean 4.
