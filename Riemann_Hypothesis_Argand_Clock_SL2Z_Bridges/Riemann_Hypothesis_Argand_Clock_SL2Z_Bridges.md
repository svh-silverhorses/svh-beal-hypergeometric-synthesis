# From Rational Argand Clocks and $\mathrm{SL}_2(\mathbb{Z})$ Unipotent Flows to the Critical Line: Four Lean 4-Verified Algebraic Bridges to Peer-Reviewed Equivalences of the Riemann Hypothesis

> **Publication Bundle:** [← Back to Folder Overview](README.md) &nbsp;|&nbsp; [Typeset Full-Proof PDF](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.pdf) &nbsp;|&nbsp; [`amsart` LaTeX Source](Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges.tex) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_Riemann_Hypothesis_Argand_Clock_SL2Z_Bridges_Source.tar.gz) &nbsp;|&nbsp; [31-Certificate CSV](SVH_RH_Argand_Clock_SL2Z_Certificates.csv) &nbsp;|&nbsp; [Zero-Dep Verifier](verify_rh_argand_clock_bridges.rb) &nbsp;|&nbsp; [Lean 4 Kernel Proof](../lean4/SvhUnified/RiemannHypothesisClockBridges.lean)

**Author:** Jonathan Pyles (Independent Researcher, SVH — Silver Horses)  
**Date:** December 25, 2026  
**MSC (2020):** Primary `11M26`, `11F06`; Secondary `11M06`, `11N37`, `30C20`, `68V15`  
**Formal Verification:** Lean 4 + Mathlib4 (`leanprover/lean4:v4.37.0-rc2`, `0` errors, `0` warnings, `0 sorryAx`, [`AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt))  
**Zenodo Open-Access Repository DOIs:** Synthesis [`10.5281/zenodo.25588205`](https://doi.org/10.5281/zenodo.25588205) &nbsp;|&nbsp; Unified Textbook [`10.5281/zenodo.25589062`](https://doi.org/10.5281/zenodo.25589062) &nbsp;|&nbsp; Comparative Atlas [`10.5281/zenodo.25589549`](https://doi.org/10.5281/zenodo.25589549) &nbsp;|&nbsp; Foundations [`10.5281/zenodo.25140123`](https://doi.org/10.5281/zenodo.25140123)

---

## Abstract

We prove four exact, unconditional algebraic and geometric bridges linking the existing SVH mathematical corpus — rational Argand clocks on $\Phi = \mathbb{C} \cup \lbrace \infty \rbrace$, $\mathrm{SL}_2(\mathbb{Z})$ operations-law matrices, Euler's $\zeta(4)$ Möbius inversion paired with Simpson's $H = 1$ filter, and Cardano depressed cubics on Rank-3 $`{}_3F_2`$ motives — directly to four peer-reviewed equivalences of the **Riemann Hypothesis (RH)**. All four core theorems are formally kernel-verified in Lean 4 + Mathlib4 ([`RiemannHypothesisClockBridges.lean`](../lean4/SvhUnified/RiemannHypothesisClockBridges.lean), `0 sorryAx`), lifting the audited SVH ecosystem to **`104 / 104` (`100%` machine-verified)**, backed by **`31 / 31`** live certificates in [`SVH_RH_Argand_Clock_SL2Z_Certificates.csv`](SVH_RH_Argand_Clock_SL2Z_Certificates.csv).

> **Explicit Honesty Boundary — Three Exact Walls Remaining Over $\mathbb{Q}$:** Nothing in this paper claims an unconditional proof of the classical Riemann Hypothesis over $\mathbb{Q}$. Every elementary algebraic bridge and finite computational check confronts three open walls:
> 1. **Wall I ($\mathrm{Re}(s) \gt 1$ vs. Critical-Strip Uniformity):** Euler $\zeta(4)$ densities and Simpson decimation $\eta(s) = (1 - 2^{1-s})\zeta(s)$ enter the critical strip $0 \lt \mathrm{Re}(s) \lt 1$ without uniformly controlling arbitrarily large heights $|\gamma| \to \infty$.
> 2. **Wall II (Finite-Height Verification Wall, Parallel to Beal):** Just as checking Beal up to $`M_{\mathrm{floor}} = 10^{54}`$ cannot rule out a larger counterexample without an effective polynomial Szpiro bound, checking the first $10^{13}$ zeros on $\mathrm{Re}(s) = \frac{1}{2}$ (Platt–Trudgian 2021) cannot exclude an off-line zero higher up.
> 3. **Wall III (Infinite-Dimensional Spectral Positivity):** Proving $\lambda_n \ge 0$ for all $n \ge 1$, $M(X) = O(X^{1/2+\varepsilon})$, horocycle equidistribution $O(y^{3/4-\varepsilon})$, uniform Jensen hyperbolicity across all $(d, n)$, or constructing a self-adjoint Hilbert–Pólya operator over $\mathrm{Spec}(\mathbb{Z})$ requires global infinite-dimensional positivity beyond finite algebraic identities.

---

## 1. Bridge 1 — Rational Argand Clock Critical-Line Equivalence & $\mathrm{SL}_2(\mathbb{Z})$ Eisenstein–Planck Factorization

### Theorem 1.1 (`argand_clock_critical_line_iff` — Lean 4 Verified)

For every nonzero complex number $s = \sigma + it \in \mathbb{C} \setminus \lbrace 0 \rbrace$, the degree-1 rational Argand clock $g(s) := \frac{s - 1}{s} = 1 - \frac{1}{s}$ obeys the exact modulus-squared identity

$$
|g(s)|^2 = 1 + \frac{1 - 2\thinspace\mathrm{Re}(s)}{|s|^2}.
$$

Consequently:
- $|g(s)| = 1 \iff \mathrm{Re}(s) = \frac{1}{2}$ (**the critical line maps bijectively onto the unit Argand clock rim** minus $\lbrace 1 \rbrace$),
- $|g(s)| \lt 1 \iff \mathrm{Re}(s) \gt \frac{1}{2}$ (right half of the critical strip maps into the clock interior),
- $|g(s)| \gt 1 \iff \mathrm{Re}(s) \lt \frac{1}{2}$ (left half of the critical strip maps strictly outside the clock).

Along the critical line $s = \frac{1}{2} + i\gamma$, every zero admits the exact Pythagorean rational rim parametrization

$$
w = g\left(\frac{1}{2} + i\gamma\right) = \frac{4\gamma^2 - 1}{4\gamma^2 + 1} + i\thinspace\frac{4\gamma}{4\gamma^2 + 1} = e^{i\theta(\gamma)}, \qquad \theta(\gamma) = 2\arctan\left(\frac{1}{2\gamma}\right).
$$

**Proof.** Expanding $|s - 1|^2 = (\sigma - 1)^2 + t^2 = (\sigma^2 + t^2) + (1 - 2\sigma)$ and dividing by $|s|^2 = \sigma^2 + t^2 \gt 0$ yields $|g(s)|^2 = 1 + (1 - 2\sigma)/|s|^2$. Because $|g(s)| \ge 0$ and $|s|^2 \gt 0$, comparing $|g(s)|$ against $1$ is equivalent to comparing $1 - 2\sigma$ against $0$. Substituting $s = \frac{1}{2} + i\gamma$ and rationalizing the denominator with $\frac{1}{2} - i\gamma$ yields $\frac{\gamma^2 - 1/4 + i\gamma}{\gamma^2 + 1/4} = \frac{4\gamma^2 - 1}{4\gamma^2 + 1} + i\thinspace\frac{4\gamma}{4\gamma^2 + 1}$, whose half-angle tangent is $\frac{1}{2\gamma}$. $\square$

### Theorem 1.2 (`li_mobius_sl2z_eisenstein_planck_factorization` — Lean 4 Verified)

Let $`M_g = \begin{pmatrix} 1 & -1 \cr 1 & 0 \end{pmatrix}`$, $`S = \begin{pmatrix} 0 & -1 \cr 1 & 0 \end{pmatrix}`$, $`M_\mu = \begin{pmatrix} 1 & 0 \cr -1 & 1 \end{pmatrix}`$, and $`M_\phi = \begin{pmatrix} 1 & 0 \cr 1 & 1 \end{pmatrix}`$ in $`\mathrm{SL}_2(\mathbb{Z})`$. Then:

$$
\det(M_g) = 1, \qquad M_g = S \cdot M_\mu, \qquad M_\phi M_\mu = I, \qquad M_g M_\phi = S,
$$

and $M_g$ satisfies the exact order-3 Eisenstein minimal polynomial

$$
M_g^2 - M_g + I = 0, \qquad M_g^3 = -I,
$$

whose complex eigenvalues are $-\omega = e^{i\pi/3}$ and $-\omega^2 = e^{-i\pi/3}$. For all $s \in \mathbb{C} \setminus \lbrace 0, 1 \rbrace$:

$$
g(s) = -\frac{1}{\mu(s)} \quad \left(\mu(s) = \frac{s}{1 - s}\right), \qquad g(1 - s)\cdot g(s) = 1.
$$

**Proof.** Direct $2 \times 2$ integer multiplication gives $`\det(M_g) = 1`$, $`S M_\mu = M_g`$, $`M_\phi M_\mu = I`$, $`M_g M_\phi = S`$, and $`M_g^2 = \begin{pmatrix} 0 & -1 \cr 1 & -1 \end{pmatrix}`$, confirming $`M_g^2 - M_g + I = 0`$ and $`M_g^3 = -I`$. Over $\mathbb{C} \setminus \lbrace 0, 1 \rbrace$, $-\frac{1}{s/(1-s)} = \frac{s-1}{s} = g(s)$ and $g(1-s)g(s) = \frac{-s}{1-s}\cdot\frac{s-1}{s} = 1$. $\square$

### Theorem 1.3 (`off_line_zero_eoq_joukowsky_growth` — Lean 4 Verified)

For any positive clock radius $r = |g(\rho)| \gt 0$ paired with $|g(1 - \rho)| = r^{-1}$, Harris's (1913) EOQ Joukowsky curve $J(r) = \frac{r + r^{-1}}{2}$ obeys $J(r) \ge 1$ with equality iff $r = 1$. For every integer $n \ge 1$,

$$
r^n + r^{-n} - 2 = \frac{(r^n - 1)^2}{r^n} \gt 0 \quad (r \ne 1),
$$

and for $r \gt 1$, Bernoulli's inequality $1 + n(r - 1) \le r^n$ forces $r^n + r^{-n} \to \infty$ as $n \to \infty$ — driving Li's criterion $`\lambda_n = \sum_\rho [1 - g(\rho)^n]`$ negative infinitely often if any off-line zero ever exists (Li 1997).

![Figure 1 — Critical-Line Argand Clock Map, SL2(Z) Eisenstein-Planck Factorization, and Live Li Coefficients](figures/fig_rh_01_argand_clock_critical_line_and_eisenstein_sl2z.svg)

---

## 2. Bridges 2 & 3 — $\mathrm{SL}_2(\mathbb{Z})$ Horocycle Equidistribution, Euler $\zeta(4)$ Möbius Inversion & Simpson $H = 1$

- **Bridge 2 (Unipotent Horocycles & Modular $j$-Invariant):** In SVH Proofs 2 and 3, Harris's EOQ $J(k)$ parametrizes the modular $j$-invariant on $`\mathrm{SL}_2(\mathbb{Z}) \backslash \mathbb{H}`$, while Newsvendor's $`M_\phi = M_\mu^{-1}`$ is conjugate via $S$ to the horocycle translation $`T = S M_\mu S^{-1} = \begin{pmatrix} 1 & 1 \cr 0 & 1 \end{pmatrix}`$. On $`\mathrm{SL}_2(\mathbb{Z}) \backslash \mathbb{H}`$, the Eisenstein scattering matrix $\varphi(s) = \Lambda(2s - 1)/\Lambda(2s)$ has its poles at $s = \rho/2$, and **Zagier (1981) / Sarnak (1981)** proved that closed horocycles equidistribute with error $O(y^{3/4 - \varepsilon})$ as $y \to 0^+$ **if and only if RH holds**.
- **Bridge 3 (Euler $\zeta(4)$ Möbius Inversion & Simpson $H = 1$ Critical-Strip Continuation):** Stripping boundary rounding from the SVH Euler $\zeta(4)$ Argand-clock count $`N_{\mathrm{red}}(B) = \sum_{k \le B} \mu(k)\thinspace V(\lfloor B/k \rfloor)`$ isolates the Mertens function $`M(X) = \sum_{k \le X} \mu(k)`$, where **Littlewood (1912)** proved $M(X) = O(X^{1/2 + \varepsilon}) \iff \text{RH}$. Simultaneously, Proof 5's **Simpson $H = 1$ filter** introduces $\eta(s) = (1 - 2^{1-s})\zeta(s)$, cancelling the $s = 1$ pole and extending $\zeta(s)$ cleanly across the entire critical strip $0 \lt \mathrm{Re}(s) \lt 1$.

---

## 3. Bridge 4 — Cardano's Depressed Cubic as Degree-3 Jensen Hyperbolicity & Function-Field Purity

### Theorem 3.1 (`cardano_depressed_cubic_jensen_shift` — Lean 4 Verified)

Over any field $K$ of characteristic zero, the Cardano shift $`Y = X + a_2 / a_3`$ converts any degree-3 Jensen polynomial $`J(X) = a_3 X^3 + 3 a_2 X^2 + 3 a_1 X + a_0`$ ($`a_3 \ne 0`$) into $`a_3 (Y^3 + p Y + q)`$ with $`p = 3(a_1 a_3 - a_2^2)/a_3^2`$ and $`q = (a_0 a_3^2 - 3 a_1 a_2 a_3 + 2 a_2^3)/a_3^3`$, with Cardano discriminant

$$
\Delta_{\mathrm{Cardano}} := -4p^3 - 27q^2 = \frac{27\bigl(3 a_1^2 a_2^2 - 4 a_0 a_2^3 - 4 a_1^3 a_3 + 6 a_0 a_1 a_2 a_3 - a_0^2 a_3^2\bigr)}{a_3^4}.
$$

Over $\mathbb{R}$, whenever $Y^3 + pY + q$ has three real roots $`y_1, y_2, y_3`$ ($`y_1 + y_2 + y_3 = 0`$),

$$
\Delta_{\mathrm{Cardano}} = \bigl((y_1 - y_2)(y_2 - y_3)(y_3 - y_1)\bigr)^2 \ge 0.
$$

By Pólya (1927), RH holds iff all Jensen polynomials $J^{d,n}(X)$ of $\xi(s)$ are hyperbolic (proved for fixed $d$ and large $n$ by Griffin–Ono–Rolen–Zagier 2019). Over finite fields $`\mathbb{F}_q[X]`$, the analog of RH (Weil 1948; Deligne 1974; Katz 1990 for hypergeometric motives like SVH's $`{}_3F_2`$) is unconditionally proved — mirroring Mason–Stothers for polynomial Beal over $k[X]$.

![Figure 2 — Exact Mertens Sieve, Degree-3 Cardano-Jensen Discriminants, and Four Proved Bridges vs Three Open Walls](figures/fig_rh_02_mertens_simpson_cardano_jensen_and_three_walls.svg)

---

## 4. Live Machine-Verified Certificates (`31 / 31` PASS)

### First 10 Nontrivial Riemann Zeros on the Unit Argand Clock Rim $|g(\rho)| = 1$

| Cert ID | Nontrivial Zero $`\rho_k`$ | Rim Angle $`\theta_k`$ | Argand Radius $`\lvert g(\rho_k)\rvert`$ | Euler–Maclaurin $`\lvert\zeta(\rho_k)\rvert`$ |
| :--- | :---: | :---: | :---: | :---: |
| `RH-CLK-01` | $\frac{1}{2} + 14.134725i$ | `4.052°` | `1.000000000000000` | `6.83e-15` |
| `RH-CLK-02` | $\frac{1}{2} + 21.022040i$ | `2.725°` | `1.000000000000000` | `1.18e-14` |
| `RH-CLK-03` | $\frac{1}{2} + 25.010858i$ | `2.291°` | `1.000000000000000` | `7.48e-15` |
| `RH-CLK-04` | $\frac{1}{2} + 30.424876i$ | `1.883°` | `1.000000000000000` | `1.36e-15` |
| `RH-CLK-05` | $\frac{1}{2} + 32.935062i$ | `1.740°` | `1.000000000000000` | `1.28e-14` |
| `RH-CLK-06` | $\frac{1}{2} + 37.586178i$ | `1.524°` | `1.000000000000000` | `1.07e-14` |
| `RH-CLK-07` | $\frac{1}{2} + 40.918719i$ | `1.400°` | `1.000000000000000` | `8.21e-15` |
| `RH-CLK-08` | $\frac{1}{2} + 43.327073i$ | `1.322°` | `1.000000000000000` | `2.28e-14` |
| `RH-CLK-09` | $\frac{1}{2} + 48.005151i$ | `1.193°` | `1.000000000000000` | `1.44e-14` |
| `RH-CLK-10` | $\frac{1}{2} + 49.773832i$ | `1.151°` | `1.000000000000000` | `1.83e-14` |

### Cauchy-Integral Li Coefficients ($`\lambda_1 \dots \lambda_6 \gt 0`$)

| Cert ID | Coefficient | Computed Value | Reference / Check | Error |
| :--- | :---: | :---: | :--- | :---: |
| `RH-LI-01` | $\lambda_1$ | `0.023095708966` | Exact 0.023095708966 > 0 | `1.84e-15` |
| `RH-LI-02` | $\lambda_2$ | `0.092345735228` | Strict positivity > 0 | `1.53e-16` |
| `RH-LI-03` | $\lambda_3$ | `0.207638920554` | Strict positivity > 0 | `2.89e-16` |
| `RH-LI-04` | $\lambda_4$ | `0.368790479492` | Strict positivity > 0 | `3.24e-15` |
| `RH-LI-05` | $\lambda_5$ | `0.575542714461` | Strict positivity > 0 | `7.91e-15` |
| `RH-LI-06` | $\lambda_6$ | `0.827566012282` | Strict positivity > 0 | `1.22e-14` |

### Exact Mertens Sieve ($X \le 10^5$)

| Cert ID | Ceiling $X$ | Exact $M(X)$ | Normalized $M(X)/\sqrt{X}$ | Residual |
| :--- | :---: | :---: | :---: | :---: |
| `RH-MERT-01` | `10` | `-1` | `-0.316228` | `0/1` |
| `RH-MERT-02` | `100` | `1` | `+0.100000` | `0/1` |
| `RH-MERT-03` | `1000` | `2` | `+0.063246` | `0/1` |
| `RH-MERT-04` | `10000` | `-23` | `-0.230000` | `0/1` |
| `RH-MERT-05` | `100000` | `-48` | `-0.151789` | `0/1` |

### Degree-3 Riemann $\xi$-Function Cardano–Jensen Discriminants ($`\Delta_3(n) \gt 0`$)

| Cert ID | Jensen Cubic | Cardano Discriminant $`\Delta_3(n)`$ | Three Distinct Real Roots | Scaling Rel. Err |
| :--- | :---: | :---: | :---: | :---: |
| `RH-JENS-00` | $J^{3,0}(X)$ | `3.2423e+08` ($\gt 0$) | `[-70.37; -49.20; -28.76]` | `1.58e-12` |
| `RH-JENS-01` | $J^{3,1}(X)$ | `2.9535e+08` ($\gt 0$) | `[-72.79; -51.77; -31.81]` | `5.03e-13` |
| `RH-JENS-02` | $J^{3,2}(X)$ | `2.7581e+08` ($\gt 0$) | `[-75.09; -54.21; -34.58]` | `3.78e-13` |
| `RH-JENS-03` | $J^{3,3}(X)$ | `2.6200e+08` ($\gt 0$) | `[-77.31; -56.53; -37.14]` | `2.06e-12` |
| `RH-JENS-04` | $J^{3,4}(X)$ | `2.5196e+08` ($\gt 0$) | `[-79.43; -58.74; -39.52]` | `1.37e-12` |
| `RH-JENS-05` | $J^{3,5}(X)$ | `2.4449e+08` ($\gt 0$) | `[-81.49; -60.86; -41.77]` | `6.45e-12` |

---

## 5. Lean 4 Kernel Audit & Zenodo Open-Access Archival

- **Lean 4 Module:** [`../lean4/SvhUnified/RiemannHypothesisClockBridges.lean`](../lean4/SvhUnified/RiemannHypothesisClockBridges.lean) (`leanprover/lean4:v4.37.0-rc2`, `0` errors, `0` warnings, `0 sorryAx`, standard axioms `[propext, Classical.choice, Quot.sound]` logged in [`../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt`](../lean4/SvhUnified/AXIOM_AUDIT_LOG.txt)).
- **Audited Ecosystem Census:** Lifts SVH's machine-verified total to **`104 / 104` (`100%` machine-verified)** — `85` unique Lean 4 theorems (`A1: 67` + `A2: 8` + `A3: 6` + `A4: 4`) + `19` Exact $\mathbb{Q}$ PWZ/DLMF certificates.
- **Zenodo Archival:** All four SVH repositories are archived on **Zenodo** (`https://zenodo.org`), CERN and OpenAIRE's open-access, general-purpose research repository for persistent DataCite DOI minting and versioned preservation (Zenodo is an open-access archival repository rather than a peer-reviewed journal; deductive rigor is enforced directly by Lean 4 + Mathlib4 and zero-dependency verifiers).
