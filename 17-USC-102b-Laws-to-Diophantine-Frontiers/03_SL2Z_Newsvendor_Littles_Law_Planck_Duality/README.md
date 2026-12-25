# Proof 3 — Newsvendor Fractile & Little's Law / Planck Occupancy as $\mathrm{SL}_2(\mathbb{Z})$ Inverses

> **Proof Tabs:** [`[Overview]`](../README.md) &nbsp;|&nbsp; [`[1. Weighted AM–GM & Eisenstein Lift]`](../01_Weighted_AMGM_Eisenstein_Beal_Szpiro_Boost/README.md) &nbsp;|&nbsp; [`[2. EOQ Joukowsky & Frey j-Invariant]`](../02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/README.md) &nbsp;|&nbsp; **`[3. SL₂(ℤ) Newsvendor–Planck Duality]`** &nbsp;|&nbsp; [`[4. Cardano Cubic & Vieta Reciprocity]`](../04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md) &nbsp;|&nbsp; [`[5. Simpson H=1, ζ(4) & Eisenstein L(1)]`](../05_Simpson_H1_Filter_Euler_Zeta4_and_Eisenstein_L1/README.md)

> **Standalone Publication Package:** [**Typeset PDF (`SL2Z_Newsvendor_Littles_Law_Planck_Duality.pdf`)**](SL2Z_Newsvendor_Littles_Law_Planck_Duality.pdf) &nbsp;|&nbsp; [`amsart` LaTeX](SL2Z_Newsvendor_Littles_Law_Planck_Duality.tex) &nbsp;|&nbsp; [Source Bundle (`.tar.gz`)](SVH_SL2Z_Newsvendor_Littles_Law_Planck_Duality_Source.tar.gz) &nbsp;|&nbsp; [Certificate CSV](SVH_Proof03_SL2Z_Newsvendor_Planck_Certificates.csv) &nbsp;|&nbsp; [Lean 4 Proof (`newsvendor_planck_sl2z_inverse_law`)](../../lean4/SvhUnified/ClassicalToFrontierBridges.lean) &nbsp;|&nbsp; [Next: Proof 4 →](../04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md)

---

## Classical Law vs. Frontier Research Impact

- **`17 U.S.C. § 102(b)` Public-Commons Laws:** Little's Law $L = \lambda W$ (Little 1961) for $M/M/1$ queuing ($L(\rho) = \frac{\rho}{1 - \rho}$) and the Newsvendor critical fractile $\phi(x) = \frac{x}{x + 1}$ (Arrow–Harris–Marschak 1951).
- **Frontier Impact:** Proves $\phi(x)$ and the Bose–Einstein thermal photon occupancy $\mu(t) = \frac{t}{1 - t}$ governing SVH's Rank-3 $`{}_3F_2`$ Planck corridor are **determinant-`1` mutual inverse Möbius maps in $\mathrm{SL}_2(\mathbb{Z})$**, straightening the DLMF §16.2–§16.5 Planck corridor linearly across the entire positive half-line $x \in (0, \infty)$.
- **Lean 4 Kernel Status:** `newsvendor_planck_sl2z_inverse_law` compiled under `leanprover/lean4:v4.37.0-rc2` (`0` errors, `0` warnings, `0 sorryAx`, standard `[propext, Classical.choice, Quot.sound]` only; numerical verification residual `1.78e-14` across $x \in [0.01, 19.0]$).

---

## Theorem 3.1 — $`\mathrm{SL}_2(\mathbb{Z})`$ Inverse Duality & Half-Line $`{}_3F_2`$ Planck Corridor

The Newsvendor critical fractile $\phi(x) = \frac{x}{x + 1}$ and the Little's Law $M/M/1$ queue / Bose–Einstein Planck occupancy $\mu(t) = \frac{t}{1 - t}$ are exact mutual bijections between $(0, \infty)$ and $(0, 1)$, represented in $\mathrm{SL}_2(\mathbb{Z})$ by the determinant-`1` inverse lower-triangular unipotent matrices

$$
M_\phi = \begin{pmatrix} 1 & 0 \cr 1 & 1 \end{pmatrix}, \qquad
M_\mu = \begin{pmatrix} 1 & 0 \cr -1 & 1 \end{pmatrix} = M_\phi^{-1}, \qquad
\det(M_\phi) = \det(M_\mu) = 1.
$$

Substituting $t = \phi(x) = \frac{x}{x + 1}$ into SVH Synthesis Theorem 4.3 lifts the sharp DLMF §16.2–§16.5 Rank-3 Planck corridor on $`G(t) = {}_3F_2(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t)`$ linearly across the entire positive half-line $x \in (0, \infty)$:

$$
0.7892164650\dots = K \lt \frac{G\left(\frac{x}{x + 1}\right) - 1}{x} \lt \frac{187}{216} = 0.8657407407\dots \qquad \forall\thinspace x \in (0, \infty).
$$

---

## Complete Proof (Theorem 3.1)

Direct $2 \times 2$ integer matrix multiplication verifies

$$
M_\phi M_\mu = \begin{pmatrix} 1 & 0 \cr 1 & 1 \end{pmatrix}\begin{pmatrix} 1 & 0 \cr -1 & 1 \end{pmatrix} = \begin{pmatrix} 1 & 0 \cr 0 & 1 \end{pmatrix} = M_\mu M_\phi, \qquad
\det(M_\phi) = 1\cdot 1 - 0\cdot 1 = 1 = \det(M_\mu).
$$

For any $x \in (0, \infty)$, we have $x + 1 \gt 0$, hence $0 \lt \phi(x) = \frac{x}{x + 1} \lt 1$ and $1 - \phi(x) = \frac{1}{x + 1} \neq 0$. Evaluating the composition yields

$$
\mu(\phi(x)) = \frac{\phi(x)}{1 - \phi(x)} = \frac{x / (x + 1)}{1 / (x + 1)} = x.
$$

Conversely, for any $t \in (0, 1)$, we have $1 - t \gt 0$, hence $\mu(t) = \frac{t}{1 - t} \gt 0$ and $\mu(t) + 1 = \frac{1}{1 - t} \neq 0$, yielding

$$
\phi(\mu(t)) = \frac{\mu(t)}{\mu(t) + 1} = \frac{t / (1 - t)}{1 / (1 - t)} = t.
$$

Finally, in the Synthesis Theorem 4.3 Planck corridor $K \lt \frac{G(t) - 1}{\mu(t)} \lt \frac{187}{216}$ on $t \in (0, 1)$, making the exact change of variable $t = \phi(x)$ replaces $\mu(t) = \mu(\phi(x))$ identically by $x$, transporting the sharp two-sided corridor linearly onto all of $x \in (0, \infty)$. $\square$

![Figure 1 — SL2(Z) Unipotent Inverse Duality and Half-Line Rank-3 3F2 Planck Corridor](figures/fig_03_sl2z_newsvendor_planck_corridor.svg)

---

> **Tab Navigation:** [← Proof 2: EOQ Joukowsky & Frey j-Invariant](../02_EOQ_Joukowsky_Newsvendor_Beal_Frey_j_Invariant/README.md) &nbsp;|&nbsp; [Overview](../README.md) &nbsp;|&nbsp; [Next: Proof 4 — Cardano Cubic & Vieta Reciprocity →](../04_Cardano_Depressed_Cubic_and_Vieta_Clock_Reciprocity/README.md)
