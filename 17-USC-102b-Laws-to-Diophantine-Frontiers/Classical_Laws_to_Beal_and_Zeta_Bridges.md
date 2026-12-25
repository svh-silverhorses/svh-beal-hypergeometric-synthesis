# From Elementary Operations Laws to Diophantine Frontiers: Five Exact Algebraic Bridges Linking AM–GM, EOQ, Vieta, and Simpson Filtering to Beal Proof-Collision Ceilings, Rank-3 Motives, and Euler's $\zeta(4)$ Spine

**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
**Date:** December 25, 2026  
**MSC (2020):** Primary `11D41`, `11G05`, `33C20`; Secondary `11M06`, `30C20`, `68V15`, `90B05`  
**Formal Verification:** Lean 4 + Mathlib4 (`v4.37.0-rc2`, [`ClassicalToFrontierBridges.lean`](../lean4/SvhUnified/ClassicalToFrontierBridges.lean), `0 sorryAx`, [`AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt)) — lifts audited SVH ecosystem to **`100 / 100` (`100%` machine-verified)**  
**Companion Formats:** [Typeset PDF (`Classical_Laws_to_Beal_and_Zeta_Bridges.pdf`)](Classical_Laws_to_Beal_and_Zeta_Bridges.pdf) &nbsp;|&nbsp; [`amsart` LaTeX Source](Classical_Laws_to_Beal_and_Zeta_Bridges.tex) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_Classical_Laws_to_Beal_and_Zeta_Bridges_Source.tar.gz) &nbsp;|&nbsp; [Verified CSV (`10` Certificates)](SVH_Classical_to_Frontier_Bridge_Certificates.csv) &nbsp;|&nbsp; [Ruby Verifier](verify_classical_frontier_bridges.rb)  
**Zenodo Open-Access General-Purpose Repository DOIs:**  
Unified Synthesis [`10.5281/zenodo.25588205`](https://doi.org/10.5281/zenodo.25588205) *(v2026.12.23.1)* &nbsp;|&nbsp; Unified Textbook [`10.5281/zenodo.25589062`](https://doi.org/10.5281/zenodo.25589062) *(v2026.12.23.1)* &nbsp;|&nbsp; Comparative Atlas [`10.5281/zenodo.25589549`](https://doi.org/10.5281/zenodo.25589549) *(v2026.12.23.1)* &nbsp;|&nbsp; Foundations Edition [`10.5281/zenodo.25140123`](https://doi.org/10.5281/zenodo.25140123)

> **Proof Tabs:** [`[Overview]`](README.md) &nbsp;|&nbsp; [`[1. Weighted AM–GM & Eisenstein Lift]`](01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) &nbsp;|&nbsp; [`[2. EOQ Joukowsky & Frey j-Invariant]`](02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/README.md) &nbsp;|&nbsp; [`[3. SL₂(ℤ) Newsvendor–Planck Duality]`](03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md) &nbsp;|&nbsp; [`[4. Cardano Cubic & Vieta Reciprocity]`](04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md) &nbsp;|&nbsp; [`[5. Simpson H=1, ζ(4) & Eisenstein L(1)]`](05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)
> **Navigation:** [← Synthesis Home](../README.md) &nbsp;|&nbsp; [Theorem Census (`100/100`)](../THEOREM_CENSUS.md) &nbsp;|&nbsp; [Ch. 03 Proof-Collision](../chapters/03_Proof_Collision_Landing_Strip_vs_Pasten_ABC.md) &nbsp;|&nbsp; [Ch. 04 PWZ & DLMF](../chapters/04_PWZ_AB_and_NIST_DLMF_Ch16_Unification.md) &nbsp;|&nbsp; [Lean 4 Proof Module](../lean4/SvhUnified/ClassicalToFrontierBridges.lean)

---

## Abstract

We prove **five exact, machine-verified algebraic and analytic bridges** connecting classical `17 U.S.C. § 102(b)` public-commons laws — weighted AM–GM, Eisenstein norms, EOQ Joukowsky sensitivity, Little's Law $M/M/1$ queuing, Newsvendor critical fractiles, Cardano depressed cubics, Vieta's formulas, and Simpson's harmonic filter — directly to frontier objects in Diophantine number theory, Rank-3 hypergeometric motives, and rational Argand-clock enumeration on $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$.

1. **Free `11.95×`–`24.56×` Beal Proof-Collision Ceiling Lift:** Applying pure-integer weighted AM–GM on $A^x + B^y = C^z$ proves $(x+y)^{x+y}(AB)^{xy} \le x^x y^y C^{z(x+y)}$ (on `(3, 4, z)`: $823{,}543\thinspace(AB)^{12} \le 6{,}912\thinspace C^{7z}$); coupled with the Frey Eisenstein norm $`c_4 = 16\thinspace N(A^x - B^y\omega)`$, this unconditionally lifts the $K = 8$ Modified Szpiro landing strip on `(3, 4, 13)` from **$10^{27.14}$** to **$10^{28.53}$** (equivalent to `86.4×` higher search height $`M_{\text{floor}}`$), `(3, 5, 7)` from **$10^{21.15}$** to **$10^{22.40}$** (`128.1×` equivalent $`M_{\text{floor}}`$), and `(4, 5, 23)` from **$10^{109.24}$** to **$10^{110.32}$** with zero extra compute.
2. **EOQ Joukowsky & Newsvendor = Exact Beal–Frey Elliptic $j$-Invariant:** Proves $j(E_{\text{Frey}}) = 128(2J(k)+1)^3/(J(k)+1) = 256(1-\phi+\phi^2)^3/(\phi^2(1-\phi)^2) \ge 1728$ with exact equality iff $A^x = B^y$.
3. **$\mathrm{SL}_2(\mathbb{Z})$ Inverse Duality of Newsvendor & Little's Law / Planck Occupancy:** Proves $\phi(x) = \frac{x}{x+1}$ and $\mu(t) = \frac{t}{1-t}$ are determinant-`1` mutual inverses in $`\mathrm{SL}_2(\mathbb{Z})`$, mapping the DLMF §16.2–§16.5 Rank-3 $`{}_3F_2`$ Planck corridor linearly onto $x \in (0, \infty)$.
4. **Cardano Depressed Cubic & Vieta Fixed-Point Reciprocity:** Proves the zero $m^2$ term in SVH's Rank-3 $`{}_3F_2`$ recurrence $(m - \frac{1}{3})(m - \frac{1}{12})(m + \frac{5}{12}) = m^3 - \frac{7}{48}m + \frac{5}{432}$ is algebraically equivalent to DLMF §16.2 parametric excess $s = -1$, and proves $`g'(z_1)\cdot g'(z_2) = 1`$ over every field $K$ across all `4,444` Möbius Argand clocks.
5. **Simpson's $H=1$ Filter on $`\mathrm{Li}_s`$ & Eisenstein $`L(1, \chi_{-3})`$:** Proves $`\Delta_{\mathrm{Li}_4}^{(1)}(1) = (1 - \frac{1}{16})\zeta(4) = \frac{\pi^4}{96}`$ (matching the exact $1/16$ $2$-adic box parity law) and $`\frac{\mathrm{Li}_1(\omega) - \mathrm{Li}_1(\omega^2)}{i\sqrt{3}} = L(1, \chi_{-3}) = \frac{\pi}{3\sqrt{3}}`$ ($h(\mathbb{Z}[\omega]) = 1$).

> **Explicit Honesty Boundary:** These bridges are exact, unconditional algebraic identities that lift certified Proof-Collision thresholds by `11.95×`–`24.56×` for free, but do **not** claim an unconditional resolution of the classical integer Beal Conjecture over $\mathbb{Z}$ (which still requires closing the 3 surviving level-864 non-CM twists on `(3, 4, 13)` or crossing the exponential-to-polynomial `abc`/Szpiro chasm beyond Pasten 2024).

---

## 1. Bridge 1 — Pure-Integer Weighted AM–GM + Eisenstein Norm Free Szpiro Boost

On any positive solution $A^x + B^y = C^z$ with $M = \max(A^x, B^y, C^z) = C^z$ and $u = A^x/M \in (0, 1)$, bounding $A^x \lt M$ and $B^y \lt M$ separately surrenders a strict constant because $A^x$ and $B^y$ sum to $M$. Applying $(x + y)$-term weighted AM–GM to $y$ copies of $A^x/y$ and $x$ copies of $B^y/x$ eliminates every fractional exponent and proves the **pure-integer (`ℕ`) inequality** (`beal_amgm_integer_radical_sharpener` in Lean 4):

$$
(x + y)^{x + y} (A B)^{xy} \enspace\le\enspace x^x y^y\thinspace C^{z(x + y)}, \qquad
\text{and on } (3, 4, z): \quad 823{,}543\thinspace(A B)^{12} \enspace\le\enspace 6{,}912\thinspace C^{7z}.
$$

Taking the $(xy)$-th root tightens the radical ceiling to $N \le \mathrm{rad}(ABC) \le ABC \le \kappa(x, y)\thinspace M^{S(x,y,z)}$ where $\kappa(x, y) = \bigl(x^x y^y / (x+y)^{x+y}\bigr)^{1/(xy)} \lt 1$. Simultaneously, the Frey invariant $c_4 = 16\thinspace N(A^x - B^y\omega) = 16 M^2 (1 - u + u^2)$ satisfies $(1 - u + u^2)^3 \ge \frac{27}{64}$. Minimizing the coupled ratio

$$
\Lambda_{\text{joint}}(x, y; K) = \frac{64}{27}\min_{u \in (0, 1)} \frac{(1 - u + u^2)^3}{u^{K/x}(1 - u)^{K/y}} \enspace\ge\enspace \kappa(x, y)^{-K}
$$

at $K = 8$ lifts every certified landing-strip ceiling $C_0^{\max}$ unconditionally with zero extra compute:

**Proof:** Set weights $`w_1 = \frac{y}{x+y}`$, $`w_2 = \frac{x}{x+y}`$ and non-negative terms $`p_1 = A^x/y`$, $`p_2 = B^y/x`$. Two-term weighted AM–GM yields $`p_1^{w_1} p_2^{w_2} \le (A^x + B^y)/(x + y) = C^z/(x + y)`$; raising both non-negative sides to the positive integer power $x + y$ and clearing denominators proves the exact $\mathbb{N}$ inequality. Setting $u = A^x/M \in (0, 1)$, the log-objective $h(u) = 3\ln(1 - u + u^2) - \frac{K}{x}\ln u - \frac{K}{y}\ln(1 - u)$ has strictly positive second derivative $h''(u) = \frac{6(1 - 2u + 2u^2)}{(1 - u + u^2)^2} + \frac{K/x}{u^2} + \frac{K/y}{(1 - u)^2} \gt 0$, forcing a unique interior minimizer $u^{\ast} \in (0, 1)$ with $\Lambda_{\text{joint}}(x, y; K) \ge \kappa(x, y)^{-K}$.

| Cert ID | Beal Signature | Minimizer $u^{\ast}$ | Pure AM–GM (Lean 4) | **Joint Boost ($K=8$)** | Old $`C_0^{\max}`$ | **New $`C_0^{\max}`$** | Equiv. Free $`M_{\text{floor}}`$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `BRG-AMGM-357` | **`(3, 5, 7)`** | `0.586185` | `16.822×` | **`17.560×` (`+1.245` dec)** | $10^{21.15}$ | **$10^{22.40}$** | **`128.1×`** |
| `BRG-AMGM-3413` | **`(3, 4, 13)`** | `0.550202` | `24.213×` | **`24.563×` (`+1.390` dec)** | $10^{27.14}$ | **$10^{28.53}$** | **`86.4×`** |
| `BRG-AMGM-3423` | **`(3, 4, 23)`** | `0.550202` | `24.213×` | **`24.563×` (`+1.390` dec)** | $10^{41.29}$ | **$10^{42.68}$** | **`25.7×`** |
| `BRG-AMGM-4523` | **`(4, 5, 23)`** | `0.535802` | `11.859×` | **`11.953×` (`+1.077` dec)** | $10^{109.24}$ | **$10^{110.32}$** | **`3.4×`** |

---

## 2. Bridge 2 — EOQ Joukowsky Sensitivity & Newsvendor Fractile = Exact Beal–Frey $j$-Invariant

Let $a = A^x \gt 0$, $b = B^y \gt 0$, $c = a + b = C^z$, power ratio $k = a/b$, EOQ Joukowsky sensitivity $J(k) = \frac{1}{2}(k + k^{-1})$, and Newsvendor critical fractile $\phi(k) = \frac{k}{k+1}$. Then (`frey_j_invariant_eoq_joukowsky_and_newsvendor_law` in Lean 4):

$$
j(E_{\text{Frey}}) = 256\thinspace\frac{(a^2 + ab + b^2)^3}{(ab(a+b))^2}
= 128\thinspace\frac{(2J(k) + 1)^3}{J(k) + 1}
= 256\thinspace\frac{(1 - \phi(k) + \phi(k)^2)^3}{\phi(k)^2(1 - \phi(k))^2}.
$$

Moreover, expanding the numerator difference yields the exact positive factorization

$$
j(E_{\text{Frey}}) - 1728 = \frac{64\thinspace(J(k) - 1)\thinspace(4J(k) + 5)^2}{J(k) + 1} \ge 0,
$$

which proves the Gaussian CM floor $j(E_{\text{Frey}}) \ge 1728$ directly from AM–GM ($J(k) \ge 1$), with exact equality $j = 1728 \iff A^x = B^y$.

**Proof:** Dividing $a^2 + ab + b^2$ by $ab$ gives $k + 1 + k^{-1} = 2J(k) + 1$ and $(a + b)^2/(ab) = 2(J(k) + 1)$, collapsing $j(E_{\text{Frey}})$ to $128(2J + 1)^3/(J + 1)$; substituting $\phi = a/(a + b)$ and $1 - \phi = b/(a + b)$ gives the Newsvendor form. Clearing the positive denominator $J + 1$ yields $128(2J + 1)^3 - 1728(J + 1) = 64(J - 1)(4J + 5)^2 \ge 0$, where $J - 1 = (a - b)^2/(2ab) \ge 0$ vanishes iff $a = b$.

![Figure 1 — Free AM-GM and Eisenstein Proof-Collision Lift and Beal-Frey j-Invariant Law](figures/fig_bridge_01_amgm_eisenstein_szpiro_boost.svg)

---

## 3. Bridge 3 — Newsvendor Fractile & Little's Law / Planck Occupancy as $\mathrm{SL}_2(\mathbb{Z})$ Inverses

Under Little's Law ($L = \lambda W$), the $M/M/1$ mean queue length $L(\rho) = \frac{\rho}{1 - \rho}$ is identical to the Bose–Einstein thermal photon occupancy $\mu(t) = \frac{t}{1 - t}$ governing SVH's Rank-3 $`{}_3F_2`$ Planck corridor. In Lean 4 (`newsvendor_planck_sl2z_inverse_law`), $\phi(x) = \frac{x}{x+1}$ and $\mu(t) = \frac{t}{1 - t}$ are proven exact mutual inverses on $(0, \infty) \leftrightarrow (0, 1)$ generated by determinant-`1` inverse matrices in $\mathrm{SL}_2(\mathbb{Z})$:

$$
M_\phi = \begin{pmatrix} 1 & 0 \cr 1 & 1 \end{pmatrix}, \qquad
M_\mu = \begin{pmatrix} 1 & 0 \cr -1 & 1 \end{pmatrix} = M_\phi^{-1}, \qquad
\det(M_\phi) = \det(M_\mu) = 1.
$$

Substituting $t = \phi(x) = \frac{x}{x + 1}$ transforms Synthesis Theorem 4.3 into a global linear corridor over the entire Newsvendor odds half-line $x \in (0, \infty)$ (verified across $x \in [0.01, 19.0]$ with max error `1.78e-14`):

$$
0.7892164650 = K \lt \frac{G\left(\frac{x}{x + 1}\right) - 1}{x} \lt \frac{187}{216} = 0.8657407407 \qquad \forall\thinspace x \in (0, \infty).
$$

**Proof:** Direct multiplication gives $`M_\phi M_\mu = I_2 = M_\mu M_\phi`$ with unit determinant. For $x \gt 0$, $1 - \phi(x) = \frac{1}{x + 1} \gt 0$ yields $\mu(\phi(x)) = x$; conversely for $t \in (0, 1)$, $\mu(t) + 1 = \frac{1}{1 - t} \gt 0$ yields $\phi(\mu(t)) = t$. Substituting $t = \phi(x)$ into Synthesis Theorem 4.3 replaces $\mu(t)$ identically by $x$.

---

## 4. Bridge 4 — Cardano Depressed Cubic & Universal Vieta Fixed-Point Reciprocity

1. **Cardano Depressed Cubic $\Longleftrightarrow$ DLMF §16.2 Excess $s = -1$ (`rank3_3f2_cardano_depressed_cubic_law`):**
   Over $\mathbb{Q}$, the shifted parameters $(-\frac{1}{3}, -\frac{1}{12}, +\frac{5}{12})$ of $`G(t) = {}_3F_2(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t)`$ sum identically to `0`, making its recurrence numerator an exact Cardano depressed cubic:

$$
\left(m - \frac{1}{3}\right)\left(m - \frac{1}{12}\right)\left(m + \frac{5}{12}\right)
= m^3 - \frac{7}{48}m + \frac{5}{432}
\quad\Longrightarrow\quad
\frac{b_m}{b_{m-1}} = 1 - \frac{7}{48 m^2} + \frac{5}{432 m^3}.
$$

   **Proof:** For shifted parameters $`\alpha_i = a_i - 1`$, Vieta's quadratic coefficient is $`e_1 = \alpha_1 + \alpha_2 + \alpha_3 = (a_1 + a_2 + a_3) - 3 = -(s + 1)`$, so $`e_1 = 0 \iff s = -1`$. Direct $\mathbb{Q}$-expansion yields $`e_1 = 0`$, $`e_2 = -7/48`$, $`e_3 = 5/432`$, eliminating the $1/m$ harmonic term so $`\prod_{m \ge 1} (b_m/b_{m-1})`$ converges absolutely to the finite pole residue $K = 0.7892164650$.

2. **Universal Vieta Multiplier Reciprocity on All `4,444` Clocks (`mobius_clock_vieta_multiplier_reciprocity`):**
   Over **any field $K$** ($\mathbb{Q}, \mathbb{R}, \mathbb{C}$), for every non-degenerate Möbius Argand clock $g(z) = \frac{az+b}{cz+d}$ ($ad - bc \neq 0$) with distinct fixed points $`z_1 \neq z_2`$ solving $cz^2 + (d - a)z - b = 0$, Vieta forces $`(c z_1 + d)(c z_2 + d) = ad - bc \neq 0`$ and exact reciprocity:

$$
g'(z_1)\cdot g'(z_2) = \frac{ad - bc}{(c z_1 + d)^2} \cdot \frac{ad - bc}{(c z_2 + d)^2} = 1.
$$

   **Proof:** Subtracting the two fixed-point equations gives $`(z_1 - z_2)(c(z_1 + z_2) + d - a) = 0`$; cancelling $`z_1 - z_2 \neq 0`$ in $K$ gives $`c(z_1 + z_2) = a - d`$ (even when $c = 0$) and substituting back yields $`c z_1 z_2 = -b`$. Expanding $`(c z_1 + d)(c z_2 + d) = c(-b) + d(a - d) + d^2 = ad - bc \neq 0`$ and squaring gives $`g'(z_1)\cdot g'(z_2) = 1`$.

---

## 5. Bridge 5 — Simpson's $H = 1$ Filter, Euler's $1/16$ $\zeta(4)$ Factor & Eisenstein $L(1, \chi_{-3})$

Applying Simpson's $H = 1$ Lobe–Seam filter $`\Delta_F^{(1)}(t) = \frac{1}{2}(F(t) - F(-t))`$ to $`\mathrm{Li}_s(t) = \sum_{n \ge 1} n^{-s} t^n`$ pairs $\zeta(s)$ with Dirichlet's eta function $\eta(s) = (1 - 2^{1-s})\zeta(s)$ (which extends $\zeta(s)$ into the full critical strip $\mathrm{Re}(s) \gt 0$). At $s = 4$ (`simpson_h1_filter_zeta4_sixteenth_law` in Lean 4; error `1.38e-13`):

$$
\Delta_{\mathrm{Li}_4}^{(1)}(1) = \frac{\zeta(4) + \eta(4)}{2} = \left(1 - \frac{1}{16}\right)\zeta(4) = \frac{\pi^4}{96}.
$$

The exact $\frac{1}{16} = 2^{-4}$ factor matches the exact $k = 2$ Möbius lattice discrepancy $V(\lfloor B/2\rfloor) - \frac{1}{16}V(B) = +\frac{1}{2}B^3 + \frac{3}{8}B^2$ (even $B$) vs. $-\frac{3}{2}B^3 + \frac{3}{8}B^2$ (odd $B$) proved in the same Lean 4 theorem. Evaluating $`\mathrm{Li}_1(t) = -\ln(1 - t)`$ at the Eisenstein cube root $\omega = e^{2\pi i/3}$ yields Dirichlet's class-number identity (error `1.11e-16`):

$$
\frac{\mathrm{Li}_1(\omega) - \mathrm{Li}_1(\omega^2)}{i\sqrt{3}} = L(1, \chi_{-3}) = \frac{\pi}{3\sqrt{3}} \approx 0.604599788078,
$$

**Proof:** Extracting even terms of $\zeta(s)$ yields $\eta(s) = (1 - 2^{1-s})\zeta(s)$, whence $\frac{1}{2}(\zeta(s) + \eta(s)) = (1 - 2^{-s})\zeta(s)$, which at $s = 4$ gives $\frac{15}{16}\cdot\frac{\pi^4}{90} = \frac{\pi^4}{96}$. Expanding $V(B) = 2B^2(2B + 1)^2$ at $B = 2m$ and $B = 2m + 1$ directly verifies both $k = 2$ parity polynomials. Finally, $\omega^n - \omega^{2n} = i\sqrt{3}\thinspace\chi_{-3}(n)$ with $1 - \omega = \sqrt{3}\thinspace e^{-i\pi/6}$ and $1 - \omega^2 = \sqrt{3}\thinspace e^{i\pi/6}$ yields $\ln\bigl(\frac{1 - \omega^2}{1 - \omega}\bigr)/(i\sqrt{3}) = \frac{\pi}{3\sqrt{3}}$, confirming $h(\mathbb{Z}[\omega]) = 1$ behind Eisenstein Beal descent and Zero-Wall motives.

![Figure 2 — Unified Classical-to-Frontier Bridge Architecture and 100/100 Machine-Verified Census](figures/fig_bridge_02_five_classical_to_frontier_architecture.svg)

---

## 6. Lean 4 Verification (`100 / 100` Census) & Zenodo Open-Access Archival

### 6.1 Lean 4 + Mathlib4 Kernel Verification (`0 sorryAx`, `#print axioms` Audited)
Module [`lean4/SvhUnified/ClassicalToFrontierBridges.lean`](../lean4/SvhUnified/ClassicalToFrontierBridges.lean) compiles under `leanprover/lean4:v4.37.0-rc2` with **`0` errors, `0` warnings, and `0 sorryAx`**, verified by `#print axioms` in [`AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt) (standard `[propext, Classical.choice, Quot.sound]` only, zero custom axioms). Combined with the `10/10` Ruby verifier (`verify_classical_frontier_bridges.rb`), this lifts the audited SVH ecosystem to **`100 / 100` (`100%` machine-verified)**:
- **Category A1 (Beal / NT Lean 4):** `67` unique theorems
- **Category A2 (Comparative Atlas + Textbook Lean 4):** `8` unique theorems
- **Category A3 (Classical-to-Frontier Bridges Lean 4):** `6` unique theorems (`ClassicalToFrontierBridges.lean`)
- **Category B (Exact $\mathbb{Q}$ PWZ & DLMF Ch. 16 Certificates):** `19` certificates (`svh_pwz_dlmf_engine.rb`)
- **Category D (Computational Catalogs, Kept Strictly Separate):** `4,444` Argand clocks + `65` Gen-8 NEON signature floors (`482T+` checks)

### 6.2 Zenodo Open-Access General-Purpose Repository & DigiCert RFC 3161 Timestamping
All four public SVH repositories are archived on **Zenodo** (`https://zenodo.org`), CERN and OpenAIRE's **open-access, general-purpose research repository** for persistent DataCite DOI minting and open preservation (Zenodo is an archival repository rather than a peer-reviewed journal; formal deductive rigor is enforced directly by Lean 4 + Mathlib4 and zero-dependency verifiers):

| SVH Repository | Permanent Zenodo DOI (Open-Access Archive) | Role & Verification Standard |
| :--- | :--- | :--- |
| **Unified Hypergeometric & Mathlib4 Synthesis** | [`10.5281/zenodo.25588205`](https://doi.org/10.5281/zenodo.25588205) *(v2026.12.23.1; prior `25586220`)* | `A03_Halberstadt_Symplectic_PR.lean`, `AtlasAndTextbookLaws.lean`, `ClassicalToFrontierBridges.lean` (`0 sorryAx`), `100/100` census, DigiCert RFC 3161 TSA & this Research Paper |
| **Unified Textbook & Euler $\zeta(4)$ Paper** | [`10.5281/zenodo.25589062`](https://doi.org/10.5281/zenodo.25589062) *(v2026.12.23.1; prior `25586302`)* | `4,444` Argand clocks, Ch. 1–3, 3D Studio, Study Guide & Euler $\zeta(4)$ Research Paper |
| **Comparative Theorem Benchmark Atlas** | [`10.5281/zenodo.25589549`](https://doi.org/10.5281/zenodo.25589549) *(v2026.12.23.1; prior `25586298`)* | 20-framework $\mathcal{P}/\mathcal{R}/\mathcal{T}$ benchmark (`theorem-benchmark-comparisons/`) & Theorems `M.1`–`S.3` |
| **Beal Conjecture Program (Foundations)** | [`10.5281/zenodo.25140123`](https://doi.org/10.5281/zenodo.25140123) | `65` Lean 4 theorems, `482T+` Gen-8 NEON mesh, Monographs I–XI & AMS Editions |

---

## Primary Sources & Attribution (`17 U.S.C. § 102(b)`)

All foundational mathematical facts — weighted AM–GM (Cauchy 1821), EOQ (Harris 1913), Little's Law (Little 1961), Newsvendor critical fractiles (Arrow–Harris–Marschak 1951), Vieta's formulas & Cardano depressed cubics, Eisenstein norms & Dirichlet class-number formulas, Simpson's multisection (1759), Euler's $\zeta(4) = \pi^4/90$ (1748), and NIST DLMF Ch. 16 — are uncopyrightable public-commons facts derived in original prose and credited to their primary sources.
