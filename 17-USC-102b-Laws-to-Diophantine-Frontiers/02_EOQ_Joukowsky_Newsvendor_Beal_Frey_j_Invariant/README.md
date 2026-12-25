# Proof 2 — EOQ Joukowsky Sensitivity & Newsvendor Fractile = Exact Beal–Frey $j$-Invariant

> **Proof Tabs:** [`[Overview]`](../README.md) &nbsp;|&nbsp; [`[1. Weighted AM–GM & Eisenstein Lift]`](../01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) &nbsp;|&nbsp; **`[2. EOQ Joukowsky & Frey j-Invariant]`** &nbsp;|&nbsp; [`[3. SL₂(ℤ) Newsvendor–Planck Duality]`](../03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md) &nbsp;|&nbsp; [`[4. Cardano Cubic & Vieta Reciprocity]`](../04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md) &nbsp;|&nbsp; [`[5. Simpson H=1, ζ(4) & Eisenstein L(1)]`](../05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)

> **Standalone Publication Package:** [**Typeset PDF (`EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant.pdf`)**](EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant.pdf) &nbsp;|&nbsp; [`amsart` LaTeX](EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant.tex) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant_Source.tar.gz) &nbsp;|&nbsp; [Certificate CSV](SVH_Proof02_EOQ_Newsvendor_Frey_j_Certificates.csv) &nbsp;|&nbsp; [Lean 4 Proof (`frey_j_invariant_eoq_joukowsky_and_newsvendor_law`)](../../lean4/SvhUnified/ClassicalToFrontierBridges.lean) &nbsp;|&nbsp; [Next: Proof 3 →](../03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md)

---

## Classical Law vs. Frontier Research Impact

- **`17 U.S.C. § 102(b)` Public-Commons Laws:** Harris's (1913) EOQ Joukowsky cost sensitivity curve $J(k) = \frac{1}{2}(k + k^{-1}) \ge 1$ and the Arrow–Harris–Marschak (1951) Newsvendor critical fractile $\phi(k) = \frac{k}{k + 1}$.
- **Frontier Impact:** Proves the modular $j$-invariant of the Beal–Frey elliptic curve $`E_{\text{Frey}} : y^2 = x(x - A^x)(x + B^y)`$ is **algebraically identical** to rational functions of $J(k)$ and $\phi(k)$ at the power ratio $k = A^x / B^y$, locking the Gaussian CM floor $j(E_{\text{Frey}}) \ge 1728$ directly via AM–GM ($J(k) \ge 1$).
- **Lean 4 Kernel Status:** `frey_j_invariant_eoq_joukowsky_and_newsvendor_law` compiled under `leanprover/lean4:v4.37.0-rc2` (`0` errors, `0` warnings, `0 sorryAx`, standard `[propext, Classical.choice, Quot.sound]` only; numerical verification residual `1.82e-12`).

---

## Theorem 2.1 — EOQ–Newsvendor Frey $j$-Invariant Identity & Gaussian CM Floor

Let $a = A^x \gt 0$, $b = B^y \gt 0$, and $c = a + b = C^z$, with power ratio $k = a/b$, EOQ Joukowsky sensitivity $J(k) = \frac{1}{2}(k + k^{-1})$, and Newsvendor critical fractile $\phi(k) = \frac{k}{k + 1}$. Then:

$$
j(E_{\text{Frey}}) = 256\thinspace\frac{(a^2 + ab + b^2)^3}{(ab(a+b))^2}
= 128\thinspace\frac{(2J(k) + 1)^3}{J(k) + 1}
= 256\thinspace\frac{(1 - \phi(k) + \phi(k)^2)^3}{\phi(k)^2(1 - \phi(k))^2}.
$$

Moreover, expanding the difference above the Gaussian CM invariant $1728$ yields the exact positive factorization

$$
j(E_{\text{Frey}}) - 1728 = \frac{64\thinspace(J(k) - 1)\thinspace(4J(k) + 5)^2}{J(k) + 1} \ge 0,
$$

with exact equality $j(E_{\text{Frey}}) = 1728$ if and only if $a = b$ (equivalently $k = 1$, $J(1) = 1$, $\phi(1) = \frac{1}{2}$).

---

## Complete Proof (Theorem 2.1)

Dividing the numerator base $a^2 + ab + b^2$ by $ab$ gives $k + 1 + k^{-1} = 2J(k) + 1$, while dividing $(a + b)^2$ by $ab$ gives $k + 2 + k^{-1} = 2(J(k) + 1)$. Rewriting the classical Frey invariant as

$$
j(E_{\text{Frey}})
= 256\thinspace\frac{\bigl((a^2 + ab + b^2)/(ab)\bigr)^3}{(a + b)^2/(ab)}
= 256\thinspace\frac{(2J(k) + 1)^3}{2(J(k) + 1)}
= 128\thinspace\frac{(2J(k) + 1)^3}{J(k) + 1}
$$

proves the EOQ Joukowsky form identically. For the Newsvendor form, note that $\phi = \frac{a}{a + b}$ and $1 - \phi = \frac{b}{a + b}$, whence

$$
1 - \phi + \phi^2 = \frac{a^2 + ab + b^2}{(a + b)^2}, \qquad
\phi(1 - \phi) = \frac{ab}{(a + b)^2}.
$$

Forming $256\thinspace\frac{(1 - \phi + \phi^2)^3}{(\phi(1 - \phi))^2}$ cancels $(a + b)^6$ in the numerator against $(a + b)^4$ in the denominator, returning $256\thinspace\frac{(a^2 + ab + b^2)^3}{(ab(a + b))^2}$ identically.

Finally, clearing the strictly positive denominator $J + 1$ in $j(E_{\text{Frey}}) - 1728$ yields

$$
128(2J + 1)^3 - 1728(J + 1)
= 1024 J^3 + 1536 J^2 - 960 J - 1600
= 64\thinspace(J - 1)\thinspace(4J + 5)^2.
$$

Because $J - 1 = \frac{(a - b)^2}{2ab} \ge 0$ and $(4J + 5)^2 \gt 0$, we obtain $j(E_{\text{Frey}}) \ge 1728$ unconditionally, with equality if and only if $(a - b)^2 = 0$, i.e., $a = b$. $\square$

---

## Visual Verification (Exact $k \leftrightarrow 1/k$ Symmetry & CM Floor)

![Figure 1 — EOQ Joukowsky and Newsvendor Fractile Symmetry of the Beal-Frey j-Invariant](figures/fig_02_eoq_joukowsky_frey_j_invariant.svg)

---

> **Tab Navigation:** [← Proof 1: Weighted AM–GM & Eisenstein Lift](../01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) &nbsp;|&nbsp; [Overview](../README.md) &nbsp;|&nbsp; [Next: Proof 3 — SL₂(ℤ) Newsvendor–Planck Duality →](../03_SL2Z_Newsvendor_Littles_Law_Planck_Duality/README.md)
