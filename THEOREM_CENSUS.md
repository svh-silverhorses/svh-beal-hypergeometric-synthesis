# SVH Ecosystem Theorem Census (Complete Audited Totals — Foundations + Synthesis)

> **Navigation:** [Repository Home](README.md) &nbsp;|&nbsp; [Architecture Guide](GUIDE_Architecture_and_Upgrade_Traceability.md) &nbsp;|&nbsp; [What Improved](what-improved/README.md) &nbsp;|&nbsp; [Where the Conjecture Stands](where-the-conjecture-stands/README.md) &nbsp;|&nbsp; **Theorem Census**

This page reports the **exact, machine-audited theorem count** across all four SVH GitHub repositories ([`svh-beal-conjecture`](https://github.com/svh-silverhorses/svh-beal-conjecture), [`svh-fractions-to-complexplane-step-by-step-unified-textbook`](https://github.com/svh-silverhorses/svh-fractions-to-complexplane-step-by-step-unified-textbook), [`svh-theorem-comparison-parsability-practicality-atlas`](https://github.com/svh-silverhorses/svh-theorem-comparison-parsability-practicality-atlas), and **SVH Unified Hypergeometric & Mathlib4 Synthesis**), backed by [`data/SVH_Ecosystem_Theorem_Census.csv`](data/SVH_Ecosystem_Theorem_Census.csv).

To prevent count inflation, this census enforces **strict anti-double-counting rules**:
1. **Lean 4 Upstream PR Lifts Are Deduplicated:** Two of the four Lean 4 theorems in Unified Synthesis's Mathlib4 PR (`div4A_good_reduction_at_two`, `kill_864b1_p2_halberstadt_mod8`) cleanly repackage Foundations `ProofE` theorems; only the **two strictly new infinite-family theorems** (`infinite_family_symplectic_incompat_mod24`, `universal_window2_mod16_lock`) are added to the unique Lean 4 count.
2. **LaTeX Paper Theorems That Mirror Lean 4 Proofs Are Not Double-Counted:** The `31` `\begin{theorem}` blocks (`41` total with lemmas/propositions/corollaries) across Repo 1's Papers `01`–`11` overlap the `65` Lean 4 proofs and are tracked separately for transparency.
3. **Parametric Catalog Instances Stay Strictly Separate:** Verified rational Argand clocks (`4,444`) and Gen-8 hardware floor certificates (`65` signatures, `482T+` checks) are computational instances, never counted as distinct mathematical theorems.

![SVH Ecosystem Theorem Census Across All 4 Repositories](figures/fig_09_svh_ecosystem_theorem_census.svg)

---

## 1. Headline Audited Totals (As of SVH Unified Hypergeometric & Mathlib4 Synthesis)

| Verification Class | Exact Unique Deduplicated Count | Gross Count (Before Deduplication) | Verification Standard |
| :--- | :---: | :---: | :--- |
| **A. Kernel-Verified Lean 4 Formal Theorems** | **`67` unique theorems** (`69` incl. `2` helper lemmas) | `69` theorems (`71` incl. `2` lemmas) | Lean 4 + Mathlib4 kernel (`0` errors, `0` warnings, `0` `sorry`) |
| **B. Exact $\mathbb{Q}$ Symbolic & Analytic Certificates (NEW in Synthesis)** | **`19` live certificates** | `19` certificates | Exact `Rational` Ruby engine ([`svh_pwz_dlmf_engine.rb`](scripts/svh_pwz_dlmf_engine.rb), `19/19` PASS) |
| **Subtotal — Machine-Verified Formal & Symbolic Results (A + B)** | **`86` unique** (**`88`** incl. `2` Lean helper lemmas) | **`88`** (`90` incl. `2` lemmas) | 100% automated machine check |
| **C. Named Metamathematical & Structural Laws (Repos 2 & 3)** | **`8` unique named laws/theorems** (`5` Atlas + `3` Textbook) | `8` named theorems/laws | Explicit algebraic derivations (`M.1`–`M.2`, `S.1`–`S.3`, Midpoint/Scale/Clock laws) |
| **Grand Total — Unique Distinct Verified Theorems, Certificates & Laws (A + B + C)** | **`94` unique** (**`96`** incl. `2` Lean helper lemmas) | **`96`** (`98` incl. `2` lemmas) | Zero overlap across all 4 repositories |
| **D. Verified Computational & Catalog Instances (Strictly Separate)** | **`4,444` Argand Clocks + `65` Gen-8 Floors** | `4,509` verified instances | Automated 11-volume catalog + ARM64 NEON (`482T+` checks) |

---

## 2. Exact File-by-File Lean 4 Kernel-Verified Breakdown (`67` Unique / `69` Gross Theorems)

| Repository | Lean 4 File | `theorem` Decls | `lemma` Decls | Unique Net Added | Kernel Status | Core Mathematical Content |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| Repo 1 (Foundations) | `ProofA_Valleys.lean` | `7` | `0` | `+7` | `0 sorry` | Exact rational & valuation valley identities |
| Repo 1 (Foundations) | `ProofB_Z0_11.lean` | `14` | `1` | `+14` (+1 lem) | `0 sorry` | Modular curve $Z_0(11)$ & level-11 obstructions |
| Repo 1 (Foundations) | `ProofC_DarmonC5.lean` | `14` | `0` | `+14` | `0 sorry` | Darmon $C_5$ / Frey–Hellegouarch descent laws |
| Repo 1 (Foundations) | `ProofD_Collision.lean` | `8` | `0` | `+8` | `0 sorry` | Exact zero $O(\cdot)$ Proof-Collision Inversion |
| Repo 1 (Foundations) | `ProofE_A03_EisensteinPicard.lean` | `11` | `0` | `+11` | `0 sorry` | `A03` twist kills, Picard $`A_2`$ cusp wall, $`H_{3,5,7}`$ node |
| Repo 1 (Foundations) | `ProofF_MathlibFLT_Hypergeometric.lean` | `4` | `0` | `+4` | `0 sorry` | Unconditional polynomial Beal over $k[X]$, zero-wall monodromy, post-2026 Szpiro |
| Repo 1 (Foundations) | `SeriesI_Eisenstein.lean` | `7` | `1` | `+7` (+1 lem) | `0 sorry` | Eisenstein norm & cubic-slice descent |
| **Repo 4 (Synthesis)** | [`A03_Halberstadt_Symplectic_PR.lean`](lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean) | **`4`** | **`0`** | **`+2` strictly new** *(+2 PR lifts)* | **`0` err, `0` warn, `0 sorry`** | **NEW:** `infinite_family_symplectic_incompat_mod24` ($\forall\thinspace p \equiv 11, 13 \pmod{24}$) & `universal_window2_mod16_lock` ($\forall\text{ odd } p \ge 1$) |
| **TOTAL** | **`8` Lean 4 Proof Modules** | **`69` gross** | **`2`** | **`67` unique theorems** (`69` w/ lemmas) | **100% Verified** | — |

---

## 3. Exact Breakdown of Unified Synthesis's `19` Machine-Verified Symbolic & Analytic Certificates

Every certificate below executes from scratch in under `0.2 s` via `/usr/bin/ruby -EUTF-8 scripts/svh_pwz_dlmf_engine.rb` (full CSV: [`data/SVH_PWZ_DLMF_Verified_Certificates.csv`](data/SVH_PWZ_DLMF_Verified_Certificates.csv)):

| Certificate Group | Count | IDs | Exact Mathematical Results Certified |
| :--- | :---: | :--- | :--- |
| **PWZ Gosper Indefinite Summation** | **`4`** | `GOSP-01`..`GOSP-04` | Stage-4 Double-Pole Clock sum $6 - (4N+6)/2^N$; telescoping rational; $n \cdot n!$; **provable non-summability of harmonic numbers $H_N$** |
| **PWZ WZ 1-Line Rational Proof Certs** | **`4`** | `WZ-01`..`WZ-04` | Binomial normalization; Chu–Vandermonde; **Pfaff–Saalschütz balanced $`{}_3F_2(1)`$**; SVH $H=1$ alternating Lobe–Seam filter |
| **NIST DLMF Chapter 16 Analytic Spine** | **`5`** | `DLMF-16.2`, `16.8`, `16.3`, `PLANCK`, `16.12` | Excess $s = -1 \implies K = 0.7892164650$; 3rd-order Picard–Fuchs ODE (`0/1` residual, $m=1\dots 25$); `Bezel-Barrier Tangent` slope $187/216$ & curvature $623645/373248$; sharp thermal corridor (`600` terms); Clausen square identity ($n=0\dots 14$) |
| **Domain 3 Proof-Collision Ceilings** | **`4`** | `COLL-3357`, `3413`, `3423`, `4523` | Certified $`\log_{10} C_0^{\max}`$ ceilings at $6 + \eta = 8$: `21.15`, `27.14`, `41.29`, and **`109.24`** on `(4, 5, 23)` |
| **Domain 5 Stochastic AHM & DFT** | **`2`** | `AHM-NV-01`, `SIMP-DFT-H6` | Exact stochastic Normal / Exp / Log-Normal Newsvendor $Q^{\ast}$ quantiles; Simpson (1759) → polyphase DFT equivalence verified to `2.22e-16` |

---

## 4. Paper & Monograph Reference Cross-Check (Not Double-Counted)

For completeness, across the four repositories' prose manuscripts:
- **Repo 1 LaTeX Monographs (`Papers 01–11`):** `31` `\begin{theorem}`, `5` `\begin{lemma}`, `4` `\begin{proposition}`, `1` `\begin{corollary}` (`41` statement blocks; distilled into `6` consolidated headline theorems `2.1, 3.1, 3.2, 4.1, 5.1, 5.2` in Paper 12's AMS submission). Because these formalize the same mathematical core as the `65` Lean 4 theorems, they are **excluded** from the deduplicated `94`/`96` total above.
- **Repo 4 Synthesis Prose Theorems (`Ch. 03` & `Ch. 04`):** `4` named NIST DLMF unification theorems (`Theorem 4.1`–`Theorem 4.4`) plus the `Trigger Theorem` (`Ch. 03`) are directly backed by the `19` machine-verified certificates in Category B and therefore are **not** counted a second time.
