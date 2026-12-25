# Proof 4 — Cardano's Depressed Cubic ($\Leftrightarrow$ DLMF §16.2 $s = -1$) & Universal Vieta Clock Reciprocity

> **Proof Tabs:** [`[Overview]`](../README.md) &nbsp;|&nbsp; [`[1. Weighted AM–GM & Eisenstein Lift]`](../01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) &nbsp;|&nbsp; [`[2. EOQ Joukowsky & Frey j-Invariant]`](../02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/README.md) &nbsp;|&nbsp; [`[3. SL₂(ℤ) Newsvendor–Planck Duality]`](../03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md) &nbsp;|&nbsp; **`[4. Cardano Cubic & Vieta Reciprocity]`** &nbsp;|&nbsp; [`[5. Simpson H=1, ζ(4) & Eisenstein L(1)]`](../05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)

> **Standalone Publication Package:** [**Typeset PDF (`Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity.pdf`)**](Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity.pdf) &nbsp;|&nbsp; [`amsart` LaTeX](Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity.tex) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity_Source.tar.gz) &nbsp;|&nbsp; [Certificate CSV](SVH_Proof04_Cardano_3F2_and_Vieta_Clock_Certificates.csv) &nbsp;|&nbsp; [Lean 4 Proofs](../../lean4/SvhUnified/ClassicalToFrontierBridges.lean) &nbsp;|&nbsp; [Next: Proof 5 →](../05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)

---

## Classical Law vs. Frontier Research Impact

- **`17 U.S.C. § 102(b)` Public-Commons Laws:** Cardano's depressed cubic ($m^3 + pm + q = 0$, zero $m^2$ term) and Vieta's elementary symmetric root relations.
- **Frontier Impact:**
  1. Proves the exact algebraic equivalence between Cardano's depressed-cubic condition ($e_1 = 0$) and NIST DLMF §16.2 parametric excess $s = -1$ on SVH's Rank-3 $`{}_3F_2`$ motive — explaining why $\log N$ drift vanishes and the pole residue converges cleanly to $K = 0.7892164650$.
  2. Proves universal fixed-point multiplier reciprocity $`g'(z_1)\cdot g'(z_2) = 1`$ over **any field $K$** ($\mathbb{Q}, \mathbb{R}, \mathbb{C}$) across all `4,444` rational Möbius Argand clocks.
- **Lean 4 Kernel Status:** Both `rank3_3f2_cardano_depressed_cubic_law` (`0/1` exact $\mathbb{Q}$) and `mobius_clock_vieta_multiplier_reciprocity` (universal over `[Field K]`) compile under `leanprover/lean4:v4.37.0-rc2` with `0` errors, `0` warnings, `0 sorryAx`.

---

## Theorem 4.1 — Cardano Depressed Cubic $\Longleftrightarrow$ DLMF §16.2 Excess $s = -1$

Over $\mathbb{Q}$, the shifted parameters $`(\alpha_1, \alpha_2, \alpha_3) = (-\frac{1}{3}, -\frac{1}{12}, +\frac{5}{12})`$ of SVH's Rank-3 motive $`G(t) = {}_3F_2(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t) = \sum_{m \ge 0} b_m t^m`$ satisfy $`\alpha_1 + \alpha_2 + \alpha_3 = 0`$ (equivalently DLMF §16.2 excess $s = 2 - 3 = -1$), making the recurrence numerator an exact Cardano depressed cubic:

$$
\left(m - \frac{1}{3}\right)\left(m - \frac{1}{12}\right)\left(m + \frac{5}{12}\right)
= m^3 - \frac{7}{48}m + \frac{5}{432}
\quad\Longrightarrow\quad
\frac{b_m}{b_{m-1}} = 1 - \frac{7}{48 m^2} + \frac{5}{432 m^3}.
$$

### Complete Proof (Theorem 4.1)

For any $`{}_3F_2(a_1, a_2, a_3;\thinspace 1, 1;\thinspace t) = \sum_{m \ge 0} b_m t^m`$, the hypergeometric term ratio is

$$
\frac{b_m}{b_{m-1}} = \frac{(m + \alpha_1)(m + \alpha_2)(m + \alpha_3)}{m^3}, \qquad \alpha_i := a_i - 1.
$$

By Vieta's elementary symmetric sums on $`(m + \alpha_1)(m + \alpha_2)(m + \alpha_3) = m^3 + e_1 m^2 + e_2 m + e_3`$, the quadratic coefficient is $`e_1 = \alpha_1 + \alpha_2 + \alpha_3 = (a_1 + a_2 + a_3) - 3 = -(s + 1)`$, where $`s = (1 + 1) - (a_1 + a_2 + a_3)`$ is the NIST DLMF §16.2 parametric excess. Hence the Cardano depressed-cubic condition $e_1 = 0$ holds if and only if $s = -1$. Directly over $\mathbb{Q}$:

$$
e_1 = \frac{-4 - 1 + 5}{12} = 0, \qquad
e_2 = \frac{1}{36} - \frac{5}{36} - \frac{5}{144} = -\frac{21}{144} = -\frac{7}{48}, \qquad
e_3 = \left(-\frac{1}{3}\right)\left(-\frac{1}{12}\right)\left(\frac{5}{12}\right) = \frac{5}{432}.
$$

Dividing by $m^3$ gives $`\frac{b_m}{b_{m-1}} = 1 - \frac{7}{48 m^2} + \frac{5}{432 m^3}`$. Because the $`\frac{e_1}{m}`$ harmonic drift term vanishes identically and $`\sum_{m \ge 1}\lvert -\frac{7}{48 m^2} + \frac{5}{432 m^3}\rvert \lt \infty`$, the infinite product $`\prod_{m \ge 1}(b_m / b_{m-1})`$ converges absolutely to the finite pole residue $K = [\Gamma(\frac{2}{3})\Gamma(\frac{11}{12})\Gamma(\frac{17}{12})]^{-1} = 0.7892164650\dots$. $\square$

---

## Theorem 4.2 — Universal Vieta Fixed-Point Multiplier Reciprocity Over Any Field $K$

Let $K$ be any field, let $a, b, c, d \in K$ with $ad - bc \neq 0$, and let $`z_1 \neq z_2 \in K`$ be distinct fixed points of the Möbius Argand clock $g(z) = \frac{az + b}{cz + d}$ solving $cz^2 + (d - a)z - b = 0$. Then Vieta forces $`(c z_1 + d)(c z_2 + d) = ad - bc \neq 0`$ and exact derivative multiplier reciprocity:

$$
g'(z_1)\cdot g'(z_2) = \frac{ad - bc}{(c z_1 + d)^2} \cdot \frac{ad - bc}{(c z_2 + d)^2} = 1.
$$

### Complete Proof (Theorem 4.2)

Subtracting the two fixed-point equations $`c z_1^2 + (d - a)z_1 - b = 0`$ and $`c z_2^2 + (d - a)z_2 - b = 0`$ yields

$$
(z_1 - z_2)\bigl(c(z_1 + z_2) + (d - a)\bigr) = 0.
$$

Because $K$ is a field and $`z_1 - z_2 \neq 0`$, cancelling $`z_1 - z_2`$ proves Vieta's sum identity $`c(z_1 + z_2) = a - d`$ unconditionally (including when $c = 0$). Substituting $`d - a = -c(z_1 + z_2)`$ back into $`c z_1^2 + (d - a)z_1 - b = 0`$ collapses it to $`-c z_1 z_2 - b = 0`$, proving Vieta's product identity $`c z_1 z_2 = -b`$. Expanding the product of the two clock denominators therefore reduces identically:

$$
(c z_1 + d)(c z_2 + d)
= c(c z_1 z_2) + d\bigl(c(z_1 + z_2)\bigr) + d^2
= c(-b) + d(a - d) + d^2
= ad - bc \neq 0.
$$

In particular neither $`c z_1 + d`$ nor $`c z_2 + d`$ vanishes, and squaring gives $`(c z_1 + d)^2 (c z_2 + d)^2 = (ad - bc)^2`$, which rearranges immediately to $`g'(z_1)\cdot g'(z_2) = 1`$. Consequently, every hyperbolic rational clock in SVH's `4,444`-clock atlas pairs one attracting fixed point ($`\lvert g'(z_1)\rvert \lt 1`$) with its exact reciprocal repeller ($`\lvert g'(z_2)\rvert = \lvert g'(z_1)\rvert^{-1} \gt 1`$). $\square$

![Figure 1 — Cardano Depressed Cubic Convergence and Universal Vieta Clock Multiplier Reciprocity](figures/fig_04_cardano_depressed_cubic_and_vieta_reciprocity.svg)

---

> **Tab Navigation:** [← Proof 3: SL₂(ℤ) Newsvendor–Planck Duality](../03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md) &nbsp;|&nbsp; [Overview](../README.md) &nbsp;|&nbsp; [Next: Proof 5 — Simpson H=1, ζ(4) & Eisenstein L(1) →](../05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)
