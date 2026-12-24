# Before vs. After Artifact — How PWZ (*A=B*) & NIST DLMF Ch. 16 Upgraded SVH

> **Navigation:** [← Side-by-Side Changelog](01_Foundations_to_Synthesis_Changelog.md) &nbsp;|&nbsp; [What Improved Home](README.md) &nbsp;|&nbsp; [Ch. 04 Full Derivation](../chapters/04_PWZ_AB_and_NIST_DLMF_Ch16_Unification.md) &nbsp;|&nbsp; [Repository Home](../README.md)

This standalone artifact explains — in both **plain human prose** and **exact rendered LaTeX** — exactly what **Petkovšek–Wilf–Zeilberger (*A=B*)** and **NIST DLMF Chapter 16** changed inside SVH's hypergeometric framework, and how to read every upgraded formula effortlessly.

![Chapter 04 PWZ A=B and NIST DLMF Ch 16 Upgrade](../figures/fig_04_pwz_ab_and_dlmf_ch16_unification.svg)

---

## 1. Plain-English Reading Guide for the Key Symbols

Before comparing Before vs. After, here is what each core symbol in Chapter 04 actually does:

1. **The Euler Log-Derivative Operator $\vartheta = t \frac{d}{dt}$:**
   - Think of $\vartheta$ as a "degree detector" for power series: when you apply $\vartheta$ to a single monomial $t^m$, you differentiate ($m t^{m-1}$) and immediately multiply back by $t$, getting **$m \cdot t^m$**.
   - Therefore, applying $\vartheta$ three times ($\vartheta^3$) simply multiplies $t^m$ by **$m^3$**. That is why the 3rd-order Picard–Fuchs differential equation below is simply the differential-operator twin of SVH's cubic coefficient ratio.
2. **Parametric Excess $`s = \sum b_j - \sum a_i`$ (NIST DLMF §16.2):**
   - Subtract the sum of the upper parameters from the sum of the lower parameters in $`{}_{q+1}F_q`$.
   - When $s \gt 0$, the series converges cleanly right at $t = 1$. When $s = 0$, it diverges logarithmically like $\ln(1 - t)$. When $s = -1$, it has a **clean simple pole** $\sim \frac{K}{1 - t}$ — matching the exact Planck photon occupancy $\mu(t) = \frac{t}{1 - t}$.
3. **WZ 1-Line Certificate $R(n, k)$ (*A=B*, Ch. 7):**
   - Instead of writing a long proof by induction to verify a sum $\sum_k F(n, k) = 1$, you supply ONE rational fraction $R(n, k)$. Setting $G(n, k) = R(n, k)\thinspace F(n, k)$ makes the vertical step $F(n+1, k) - F(n, k)$ equal to the horizontal telescope $G(n, k+1) - G(n, k)$, whose sum over all $k$ collapses to $0$ instantly.

---

## 2. Five Concrete "Before vs. After" Mathematical Upgrades

### Upgrade 1 — SVH Stage-4 Double-Pole Clock Partial Sums (`GOSP-01`)
- **Foundations Edition (Before):** Known only as an infinite series $`{}_2F_1(1, \frac{3}{2};\thinspace \frac{1}{2};\thinspace u) = \frac{1 + u}{(1 - u)^2} = \sum_{n=0}^{\infty} (2n + 1) u^n`$, without a general finite-sum decision engine.
- **Unified Synthesis (After PWZ Gosper):** Given $t(n) = \frac{2n+1}{2^n}$, our exact $\mathbb{Q}$ Gosper solver computes the rational multiplier $M(n) = \frac{-2n - 3}{n + 1/2}$ automatically and proves the exact finite partial sum:

$$
\sum_{n=0}^{N-1} \frac{2n + 1}{2^n} = 6 - \frac{4N + 6}{2^N} \qquad (\text{verified in exact } \mathbb{Q} \text{ for } N = 2 \dots 15).
$$

- **Bonus Decision Power (`GOSP-04`):** Fed the harmonic term $t(n) = \frac{1}{n+1}$, the exact same solver returns `nil`, **mathematically proving** that $`H_N = \sum_{n=0}^{N-1} \frac{1}{n+1}`$ has no hypergeometric closed form.

### Upgrade 2 — Exact Lower Planck Wall From Parametric Excess (`DLMF-16.2`)
- **Foundations Edition (Before):** The lower Planck corridor constant `0.7892164650` was computed via a truncated numerical infinite product.
- **Unified Synthesis (After NIST DLMF §16.2 & §16.11):** For SVH's Rank-3 factor $`G(t) = {}_3F_2\left(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t\right)`$, the parametric excess is $s = (1 + 1) - \left(\frac{2}{3} + \frac{11}{12} + \frac{17}{12}\right) = -1$, proving analytically in one line:

$$
G(t) \sim \frac{K}{1 - t} \quad (t \to 1^{-}), \qquad
K = \frac{1}{\Gamma\left(\frac{2}{3}\right)\Gamma\left(\frac{11}{12}\right)\Gamma\left(\frac{17}{12}\right)} = 0.7892164650\dots
$$

### Upgrade 3 — Exact 3rd-Order Picard–Fuchs Differential Equation (`DLMF-16.8`)
- **Foundations Edition (Before):** Described only via the series recurrence ratio $`\frac{b_m}{b_{m-1}} = 1 - \frac{7}{48 m^2} + \frac{5}{432 m^3}`$.
- **Unified Synthesis (After NIST DLMF §16.8):** Promoted directly to its exact Fuchsian differential equation on the extended complex plane $\Phi = \mathbb{C} \cup \lbrace\infty\rbrace$ (where $\vartheta = t \frac{d}{dt}$):

$$
\left[\vartheta^3 - t\left(\vartheta + \frac{2}{3}\right)\left(\vartheta + \frac{11}{12}\right)\left(\vartheta + \frac{17}{12}\right)\right] G(t) = 0.
$$

Reading the exponents at all three singularities immediately reveals:
- **$t = 0$:** $`\lbrace 0, 0, 0 \rbrace`$ (Maximal Unipotent Monodromy `MUM(0)`),
- **$t = 1$:** $`\lbrace 0, 1, -1 \rbrace`$ (exact simple Planck pole),
- **$t = \infty$:** $`\left\lbrace \frac{2}{3}, \frac{11}{12}, \frac{17}{12} \right\rbrace`$ (non-integer differences $\implies$ **three pure power-series outer branches with zero logarithms**).

### Upgrade 4 — Exact `Bezel-Barrier Tangent` Slope & Curvature (`DLMF-16.3`)
- **Foundations Edition (Before):** Evaluated from the first term $b_1$ alone.
- **Unified Synthesis (After NIST DLMF §16.3.1):** Directly connected to the general $k$-th derivative shift law, delivering both the exact **upper Planck corridor wall** (`Bezel-Barrier Tangent` slope) and exact origin curvature:

$$
G'(0) = \frac{187}{216} \approx 0.8657407407, \qquad G''(0) = \frac{623645}{373248} \approx 1.6708595893.
$$

### Upgrade 5 — Clausen Square Lift & Balanced $`{}_3F_2(1)`$ WZ Certificate (`DLMF-16.12`, `WZ-03`)
- **Foundations Edition (Before):** Stage-4 $`{}_2F_1`$ rational clocks and Rank-3 $`{}_3F_2`$ motives had no explicit algebraic squaring bridge.
- **Unified Synthesis (After DLMF §16.12.2 + PWZ Ch. 7):** Ships an exact $\mathbb{Q}$ verified Clausen identity lifting $(a, b) = (\frac{1}{3}, \frac{1}{4})$ straight from $`{}_2F_1`$ to $`{}_3F_2`$, paired with a live pointwise WZ rational certificate for the balanced Pfaff–Saalschütz $`{}_3F_2(1)`$ summation theorem:

$$
\left[{}_2F_1\left(\frac{1}{3}, \frac{1}{4};\enspace \frac{13}{12};\enspace z\right)\right]^2 = {}_3F_2\left(\frac{2}{3}, \frac{1}{2}, \frac{7}{12};\enspace \frac{13}{12}, \frac{7}{6};\enspace z\right) \qquad (\text{verified } n = 0 \dots 14).
$$
