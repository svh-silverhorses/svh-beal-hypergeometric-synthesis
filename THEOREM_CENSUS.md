# SVH Ecosystem Theorem Census (Complete Audited Totals — Foundations + Synthesis)

> **Navigation:** [Repository Home](README.md) &nbsp;|&nbsp; [Architecture Guide](GUIDE_Architecture_and_Upgrade_Traceability.md) &nbsp;|&nbsp; [What Improved](what-improved/README.md) &nbsp;|&nbsp; [Where the Conjecture Stands](where-the-conjecture-stands/README.md) &nbsp;|&nbsp; [17 U.S.C. § 102(b) Laws-to-Frontiers Tabs](17-USC-102b-Laws-to-Diophantine-Frontiers/README.md) &nbsp;|&nbsp; [RH Argand-Clock Bridges](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/README.md) &nbsp;|&nbsp; **Theorem Census (`104/104`)**

This page reports the **exact, machine-audited theorem count** across all four SVH GitHub repositories ([`svh-beal-conjecture`](https://github.com/svh-silverhorses/svh-beal-conjecture), [`svh-fractions-to-complexplane-step-by-step-unified-textbook`](https://github.com/svh-silverhorses/svh-fractions-to-complexplane-step-by-step-unified-textbook), [`svh-theorem-comparison-parsability-practicality-atlas`](https://github.com/svh-silverhorses/svh-theorem-comparison-parsability-practicality-atlas), and **SVH Unified Hypergeometric & Mathlib4 Synthesis**), backed by [`data/SVH_Ecosystem_Theorem_Census.csv`](data/SVH_Ecosystem_Theorem_Census.csv) and [`lean4/SvhUnified/AXIOM_AUDIT_LOG.txt`](lean4/SvhUnified/AXIOM_AUDIT_LOG.txt).

To prevent count inflation and preserve domain clarity, this census enforces **strict anti-double-counting and separation rules**:
1. **Explicit Domain Split Between A1 (Beal / Number Theory), A2 (Atlas / Textbook), A3 (Classical-to-Frontier Bridges), and A4 (RH Argand-Clock Bridges):** The `67` unique Beal / Number Theory Lean 4 theorems (`A1`), the `8` Lean-verified Comparative Atlas (`5`) + Unified Textbook (`3`) structural laws (`A2`, [`AtlasAndTextbookLaws.lean`](lean4/SvhUnified/AtlasAndTextbookLaws.lean)), the `6` Classical-to-Frontier Bridge theorems (`A3`, [`ClassicalToFrontierBridges.lean`](lean4/SvhUnified/ClassicalToFrontierBridges.lean)), and the `4` Riemann Hypothesis Argand-Clock & $\mathrm{SL}_2(\mathbb{Z})$ Bridge theorems (`A4`, [`RiemannHypothesisClockBridges.lean`](lean4/SvhUnified/RiemannHypothesisClockBridges.lean)) are reported both separately and as their combined `85`-theorem Lean 4 total.
2. **Lean 4 Upstream PR Lifts Are Deduplicated:** Two of the four Lean 4 theorems in Unified Synthesis's Mathlib4 PR (`div4A_good_reduction_at_two`, `kill_864b1_p2_halberstadt_mod8`) cleanly repackage Foundations `ProofE` theorems; only the **two strictly new infinite-family theorems** (`infinite_family_symplectic_incompat_mod24`, `universal_window2_mod16_lock`) are added to the unique `A1` Lean 4 count.
3. **LaTeX Paper Theorems That Mirror Lean 4 Proofs Are Not Double-Counted:** The `31` `\begin{theorem}` blocks (`41` total with lemmas/propositions/corollaries) across Repo 1's Papers `01`–`11` overlap the `65` Foundations Lean 4 proofs, and the numerical bridge certificate ledgers (`10` combined + `46` per-proof + `31` RH bridge rows) back the `A3` and `A4` Lean 4 theorems rather than being double-counted as extra Category B items.
4. **Parametric Catalog Instances Stay Strictly Separate:** Verified rational Argand clocks (`4,444`) and Gen-8 hardware floor certificates (`65` signatures, `482T+` checks) are computational instances (`Category D`), never counted as distinct mathematical theorems.

![SVH Ecosystem Theorem Census Across All 4 Repositories](figures/fig_09_svh_ecosystem_theorem_census.svg)

---

## 1. Headline Audited Totals (December 25, 2026 — `104 / 104` Machine-Verified)

| Verification Class | Exact Unique Deduplicated Count | Gross Count (Before Deduplication) | Verification Standard |
| :--- | :---: | :---: | :--- |
| **A1. Beal / Number Theory Lean 4 Formal Theorems** | **`67` unique theorems** (`69` incl. `2` helper lemmas) | `69` theorems (`71` incl. `2` lemmas) | Lean 4 + Mathlib4 kernel (`0` errors, `0` warnings, `0 sorryAx`) |
| **A2. Comparative Atlas (`5`) & Unified Textbook (`3`) Lean 4 Laws** | **`8` unique theorems** (`5` Atlas + `3` Textbook) | `8` theorems | Lean 4 + Mathlib4 kernel ([`AtlasAndTextbookLaws.lean`](lean4/SvhUnified/AtlasAndTextbookLaws.lean), `#print axioms` verified) |
| **A3. Classical-to-Frontier Bridges Lean 4 Theorems** | **`6` unique theorems** (Bridges `1`–`5`) | `6` theorems | Lean 4 + Mathlib4 kernel ([`ClassicalToFrontierBridges.lean`](lean4/SvhUnified/ClassicalToFrontierBridges.lean), `#print axioms` verified) |
| **A4. Riemann Hypothesis Argand-Clock & $\mathrm{SL}_2(\mathbb{Z})$ Bridges** | **`4` unique theorems** (RH Bridges `1`–`4`) | `4` theorems | Lean 4 + Mathlib4 kernel ([`RiemannHypothesisClockBridges.lean`](lean4/SvhUnified/RiemannHypothesisClockBridges.lean), `#print axioms` verified) |
| **Subtotal A — All Kernel-Verified Lean 4 Formal Theorems (A1–A4)** | **`85` unique theorems** (**`87`** incl. `2` helper lemmas) | **`87`** (`89` incl. `2` lemmas) | `100%` Lean 4 + Mathlib4 kernel (`0 sorryAx`, standard axioms only) |
| **B. Exact $\mathbb{Q}$ Symbolic & Analytic Certificates (Synthesis)** | **`19` live certificates** | `19` certificates | Exact `Rational` Ruby engine ([`svh_pwz_dlmf_engine.rb`](scripts/svh_pwz_dlmf_engine.rb), `19/19` PASS) |
| **Grand Total — Machine-Verified Distinct Results (A + B)** | **`104 / 104` (`100%` machine-verified)** (**`106`** incl. `2` Lean lemmas) | **`106`** (`108` incl. `2` lemmas) | Zero prose-only laws remaining; zero overlap across all 4 repos |
| **D. Verified Computational & Catalog Instances (Strictly Separate)** | **`4,444` Argand Clocks + `65` Gen-8 Floors** | `4,509` verified instances | Automated 11-volume catalog + ARM64 NEON (`482T+` checks) |

---

## 2. Exact File-by-File Lean 4 Kernel-Verified Breakdown (`85` Unique / `87` Gross Theorems)

### A1. Beal Conjecture & Number Theory Lean 4 Modules (`67` Unique / `69` Gross Theorems)

| Repository | Lean 4 File | `theorem` Decls | `lemma` Decls | Unique Net Added | Kernel Status | Core Mathematical Content |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| Repo 1 (Foundations) | `ProofA_Valleys.lean` | `7` | `0` | `+7` | `0 sorryAx` | Exact rational & valuation valley identities |
| Repo 1 (Foundations) | `ProofB_Z0_11.lean` | `14` | `1` | `+14` (+1 lem) | `0 sorryAx` | Modular curve $Z_0(11)$ & level-11 obstructions |
| Repo 1 (Foundations) | `ProofC_DarmonC5.lean` | `14` | `0` | `+14` | `0 sorryAx` | Darmon $C_5$ / Frey–Hellegouarch descent laws |
| Repo 1 (Foundations) | `ProofD_Collision.lean` | `8` | `0` | `+8` | `0 sorryAx` | Exact zero $O(\cdot)$ Proof-Collision Inversion |
| Repo 1 (Foundations) | `ProofE_A03_EisensteinPicard.lean` | `11` | `0` | `+11` | `0 sorryAx` | `A03` twist kills, Picard $`A_2`$ cusp wall, $`H_{3,5,7}`$ node |
| Repo 1 (Foundations) | `ProofF_MathlibFLT_Hypergeometric.lean` | `4` | `0` | `+4` | `0 sorryAx` | Unconditional polynomial Beal over $k[X]$, zero-wall monodromy, post-2026 Szpiro |
| Repo 1 (Foundations) | `SeriesI_Eisenstein.lean` | `7` | `1` | `+7` (+1 lem) | `0 sorryAx` | Eisenstein norm & cubic-slice descent |
| **Repo 4 (Synthesis)** | [`A03_Halberstadt_Symplectic_PR.lean`](lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean) | **`4`** | **`0`** | **`+2` strictly new** *(+2 PR lifts)* | **`0` err, `0` warn, `0 sorryAx`** | **NEW:** `infinite_family_symplectic_incompat_mod24` ($\forall\thinspace p \equiv 11, 13 \pmod{24}$) & `universal_window2_mod16_lock` ($\forall\text{ odd } p \ge 1$) |
| **A1 SUBTOTAL** | **`8` Beal / Number Theory Modules** | **`69` gross** | **`2`** | **`67` unique theorems** (`69` w/ lemmas) | **100% Verified** | — |

### A2. Comparative Atlas (`5`) & Unified Textbook (`3`) Lean 4 Module (`8` Unique / `8` Gross Theorems)

All eight former prose-only named laws from Repositories 2 and 3 are formally proved in [`lean4/SvhUnified/AtlasAndTextbookLaws.lean`](lean4/SvhUnified/AtlasAndTextbookLaws.lean) (`lake env lean` on `v4.37.0-rc2`: `0` errors, `0` warnings, `0 sorryAx`):

| Source Repo | Lean 4 Theorem Identifier | Law Formalized | `#print axioms` Result | Core Mathematical Result Certified |
| :--- | :--- | :--- | :--- | :--- |
| Repo 3 (Atlas) | `atlas_M1_parsability_gradient` | **Theorem M.1** (Parsability Gradient Law) | `[propext, Classical.choice, Quot.sound]` | Exact partial derivatives $\partial \mathcal{P}/\partial D = -6$ and $\partial \mathcal{P}/\partial L = -13 / [(L + 25)(1 + 0.65 \ln(1 + L/25))^2] \lt 0$ |
| Repo 3 (Atlas) | `atlas_M2_weighted_am_gm_balance_penalty` | **Theorem M.2** (Weighted AM–GM Penalty) | `[propext, Classical.choice, Quot.sound]` | $`\mathcal{U}_{\text{geo}} \le \mathcal{U}_{\text{lin}}`$ with exact `↔` equality iff $\mathcal{P} = \mathcal{R} = \mathcal{T}$ |
| Repo 3 (Atlas) | `atlas_S1_2d_pareto_frontier` | **Theorem S.1** (2D $(\mathcal{P}, \mathcal{R})$ Pareto Frontier) | **Zero axioms (`∅`)** | Decidable proof across all `20` scored frameworks isolating `{4B External, 5A SVH}` |
| Repo 3 (Atlas) | `atlas_S2_3d_pareto_frontier` | **Theorem S.2** (3D $(\mathcal{P}, \mathcal{R}, \mathcal{T})$ Frontier) | **Zero axioms (`∅`)** | Decidable proof across all `20` scored frameworks isolating `5` non-dominated frameworks (`3` SVH + `2` External) |
| Repo 3 (Atlas) | `atlas_S3_complementarity_multiplier` | **Theorem S.3** (Complementarity Multiplier) | `[propext, Classical.choice, Quot.sound]` | Strict lift $`\mathcal{U}_{\text{geo}}(\mathbf{v}^{\ast}) \gt \max(\mathcal{U}_{\text{geo}}(\mathbf{u}), \mathcal{U}_{\text{geo}}(\mathbf{w}))`$ when complementary coordinate dominance holds |
| Repo 2 (Textbook) | `textbook_asymptote_midpoint_tangent_law` | **Law 6** (Asymptote Midpoint Tangent) | `[propext, Classical.choice, Quot.sound]` | Exact derivative $`g'(x_0) = K / (x_0 - p)^2`$ and midpoint chord-tangent identity at $`x_{\text{mid}} = (x_1 + x_2)/2`$ |
| Repo 2 (Textbook) | `textbook_newsvendor_scale_unification_and_reciprocal_mirror` | **Law 7** (Newsvendor Mirror & Scale Law) | `[propext, Classical.choice, Quot.sound]` | Exact reciprocity $F^{\ast}(x) + F^{\ast}(1/x) = 1$, derivative $F^{\ast\prime}(x) = 1/(x+1)^2$, and rational scale invariance |
| Repo 2 (Textbook) | `textbook_dual_scale_clock_and_countability_law` | **Law 8** (Dual-Scale Clock & $\aleph_0$ Bound) | `[propext, Classical.choice, Quot.sound]` | Exact $k:1$ dual-scale integer-tick closure, scale-invariant slope law, and formal `Countable (Polynomial ℚ × Polynomial ℚ)` |
| **A2 SUBTOTAL** | [`AtlasAndTextbookLaws.lean`](lean4/SvhUnified/AtlasAndTextbookLaws.lean) | **`8` Structural Laws** | **`0 sorryAx`, Std Axioms Only** | **`+8` unique Lean 4 theorems (promoted from former prose Category C)** |

### A3. Classical Operations Laws to Diophantine & Zeta Frontiers Lean 4 Module (`6` Unique / `6` Gross Theorems)

All six classical-to-frontier algebraic bridges from our five dedicated proof tabs ([`17-USC-102b-Laws-to-Diophantine-Frontiers/`](17-USC-102b-Laws-to-Diophantine-Frontiers/README.md)) are kernel-verified in [`lean4/SvhUnified/ClassicalToFrontierBridges.lean`](lean4/SvhUnified/ClassicalToFrontierBridges.lean) (`lake env lean` on `v4.37.0-rc2`: `0` errors, `0` warnings, `0 sorryAx`):

| Proof Tab | Lean 4 Theorem Identifier | `#print axioms` Result | Core Mathematical Result Certified |
| :---: | :--- | :--- | :--- |
| [**Tab 1**](17-USC-102b-Laws-to-Diophantine-Frontiers/01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) | `beal_amgm_integer_radical_sharpener` | `[propext, Classical.choice, Quot.sound]` | Pure $\mathbb{N}$ weighted AM–GM $(x+y)^{x+y}(AB)^{xy} \le x^x y^y C^{z(x+y)}$ & Eisenstein floor $(1 - u + u^2)^3 \ge 27/64$ (`11.95×`–`24.56×` free Szpiro lift) |
| [**Tab 2**](17-USC-102b-Laws-to-Diophantine-Frontiers/02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/README.md) | `frey_j_invariant_eoq_joukowsky_and_newsvendor_law` | `[propext, Classical.choice, Quot.sound]` | Exact EOQ/Newsvendor Frey $j$-invariant $j(E) = 128(2J+1)^3/(J+1) = 256(1-\phi+\phi^2)^3/(\phi(1-\phi))^2 \ge 1728$ (equality iff $A^x = B^y$) |
| [**Tab 3**](17-USC-102b-Laws-to-Diophantine-Frontiers/03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md) | `newsvendor_planck_sl2z_inverse_law` | `[propext, Classical.choice, Quot.sound]` | Exact $\mathrm{SL}_2(\mathbb{Z})$ mutual inverse duality between Newsvendor $\phi(x) = \frac{x}{x+1}$ and Little's Law / Planck $\mu(t) = \frac{t}{1-t}$ |
| [**Tab 4A**](17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md) | `rank3_3f2_cardano_depressed_cubic_law` | `[propext, Classical.choice, Quot.sound]` | Exact $\mathbb{Q}$ Cardano depressed cubic $(m - \frac{1}{3})(m - \frac{1}{12})(m + \frac{5}{12}) = m^3 - \frac{7}{48}m + \frac{5}{432} \iff$ DLMF §16.2 excess $s = -1$ |
| [**Tab 4B**](17-USC-102b-Laws-to-Diophantine-Frontiers/04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md) | `mobius_clock_vieta_multiplier_reciprocity` | `[propext, Classical.choice, Quot.sound]` | Universal Vieta reciprocity $`g'(z_1)\cdot g'(z_2) = 1`$ over any field $K$ across all `4,444` Möbius Argand clocks |
| [**Tab 5**](17-USC-102b-Laws-to-Diophantine-Frontiers/05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md) | `simpson_h1_filter_zeta4_sixteenth_law` | `[propext, Classical.choice, Quot.sound]` | Simpson $H = 1$ decimation $(1 - \frac{1}{16})\zeta(4) = \frac{\pi^4}{96}$ & exact $k = 2$ $2$-adic box parity on $V(B) = 2B^2(2B+1)^2$ |
| **A3 SUBTOTAL** | [`ClassicalToFrontierBridges.lean`](lean4/SvhUnified/ClassicalToFrontierBridges.lean) | **`0 sorryAx`, Std Axioms Only** | **`+6` unique Lean 4 theorems (backed by `10/10` Ruby certs in `17-USC-102b-Laws-to-Diophantine-Frontiers/`)** |

### A4. Riemann Hypothesis Argand-Clock & $\mathrm{SL}_2(\mathbb{Z})$ Bridges Lean 4 Module (`4` Unique / `4` Gross Theorems)

All four algebraic and geometric bridge theorems from our Riemann Hypothesis article ([`Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/`](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/README.md)) are kernel-verified in [`lean4/SvhUnified/RiemannHypothesisClockBridges.lean`](lean4/SvhUnified/RiemannHypothesisClockBridges.lean) (`lake env lean` on `v4.37.0-rc2`: `0` errors, `0` warnings, `0 sorryAx`):

| Bridge | Lean 4 Theorem Identifier | `#print axioms` Result | Core Mathematical Result Certified |
| :---: | :--- | :--- | :--- |
| **RH 1A** | `argand_clock_critical_line_iff` | `[propext, Classical.choice, Quot.sound]` | Exact Möbius clock equivalence $\lvert g(s)\rvert^2 = 1 + (1 - 2\thinspace\mathrm{Re}(s))/\lvert s\rvert^2$, hence $\lvert (s - 1)/s\rvert = 1 \iff \mathrm{Re}(s) = \frac{1}{2}$ |
| **RH 1B** | `li_mobius_sl2z_eisenstein_planck_factorization` | `[propext, Classical.choice, Quot.sound]` | Exact $`\mathrm{SL}_2(\mathbb{Z})`$ factorization $`M_g = S \cdot M_\mu`$, order-3 Eisenstein polynomial $`M_g^2 - M_g + I = 0`$, and circle inversion $g(1 - s)\cdot g(s) = 1$ |
| **RH 1C** | `off_line_zero_eoq_joukowsky_growth` | `[propext, Classical.choice, Quot.sound]` | EOQ Joukowsky radial gap $J(r) = (r + r^{-1})/2 \ge 1$ (`= 1 iff r = 1`) and unbounded off-line divergence $r^n + r^{-n} \to \infty$ |
| **RH 4** | `cardano_depressed_cubic_jensen_shift` | `[propext, Classical.choice, Quot.sound]` | Exact Cardano shift $`Y = X + a_2/a_3`$ on degree-3 Jensen cubics and hyperbolic discriminant square $`-4p^3 - 27q^2 = ((y_1-y_2)(y_2-y_3)(y_3-y_1))^2 \ge 0`$ |
| **A4 SUBTOTAL** | [`RiemannHypothesisClockBridges.lean`](lean4/SvhUnified/RiemannHypothesisClockBridges.lean) | **`0 sorryAx`, Std Axioms Only** | **`+4` unique Lean 4 theorems (backed by `31/31` live certs in `Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges/`)** |
| **COMBINED A (A1–A4)** | **`11` Lean 4 Proof Modules** | **`87` gross (`+2` lem)** | **`85` unique theorems (`87` w/ lem) — `100%` Kernel-Verified ([`AXIOM_AUDIT_LOG.txt`](lean4/SvhUnified/AXIOM_AUDIT_LOG.txt))** |

---

## 3. Exact Breakdown of Unified Synthesis's `19` Machine-Verified Symbolic & Analytic Certificates (Category B)

Every certificate below executes from scratch in under `0.2 s` via `/usr/bin/ruby -EUTF-8 scripts/svh_pwz_dlmf_engine.rb` (full CSV: [`data/SVH_PWZ_DLMF_Verified_Certificates.csv`](data/SVH_PWZ_DLMF_Verified_Certificates.csv)):

| Certificate Group | Count | IDs | Exact Mathematical Results Certified |
| :--- | :---: | :--- | :--- |
| **PWZ Gosper Indefinite Summation** | **`4`** | `GOSP-01`..`GOSP-04` | Stage-4 Double-Pole Clock sum $6 - (4N+6)/2^N$; telescoping rational; $n \cdot n!$; **provable non-summability of harmonic numbers $H_N$** |
| **PWZ WZ 1-Line Rational Proof Certs** | **`4`** | `WZ-01`..`WZ-04` | Binomial normalization; Chu–Vandermonde; **Pfaff–Saalschütz balanced $`{}_3F_2(1)`$**; SVH $H=1$ alternating Lobe–Seam filter |
| **NIST DLMF Chapter 16 Analytic Spine** | **`5`** | `DLMF-16.2`, `16.8`, `16.3`, `PLANCK`, `16.12` | Excess $s = -1 \implies K = 0.7892164650$; 3rd-order Picard–Fuchs ODE (`0/1` residual, $m=1\dots 25$); `Bezel-Barrier Tangent` slope $187/216$ & curvature $623645/373248$; sharp thermal corridor (`600` terms); Clausen square identity ($n=0\dots 14$) |
| **Domain 3 Proof-Collision Ceilings** | **`4`** | `COLL-3357`, `3413`, `3423`, `4523` | Certified $`\log_{10} C_0^{\max}`$ ceilings at $6 + \eta = 8$: `21.15` (`→ 22.40` via Bridge 1), `27.14` (`→ 28.53`), `41.29` (`→ 42.68`), and **`109.24`** (`→ 110.32`) on `(4, 5, 23)` |
| **Domain 5 Stochastic AHM & DFT** | **`2`** | `AHM-NV-01`, `SIMP-DFT-H6` | Exact stochastic Normal / Exp / Log-Normal Newsvendor $Q^{\ast}$ quantiles; Simpson (1759) → polyphase DFT equivalence verified to `2.22e-16` |

---

## 4. Paper & Monograph Reference Cross-Check (Not Double-Counted)

For completeness, across the four repositories' prose manuscripts:
- **Repo 1 LaTeX Monographs (`Papers 01–11`):** `31` `\begin{theorem}`, `5` `\begin{lemma}`, `4` `\begin{proposition}`, `1` `\begin{corollary}` (`41` statement blocks; distilled into `6` consolidated headline theorems `2.1, 3.1, 3.2, 4.1, 5.1, 5.2` in Paper 12's AMS submission). Because these formalize the same mathematical core as the `65` Foundations Lean 4 theorems, they are **excluded** from the deduplicated `104`/`106` total above.
- **Repo 4 Synthesis Prose Theorems (`Ch. 03` & `Ch. 04`) & Companion Bridge Numerical Certificates (`10` rows):** The `4` named NIST DLMF unification theorems (`Theorem 4.1`–`Theorem 4.4`), the `Trigger Theorem` (`Ch. 03`), and the `10` numerical bridge certificates (`SVH_Classical_to_Frontier_Bridge_Certificates.csv`) directly back Categories A3 and B above and therefore are **not** counted a second time.
