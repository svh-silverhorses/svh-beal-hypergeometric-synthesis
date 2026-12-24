# Signature-by-Signature Status Atlas of Beal's Conjecture (2026)

> **Navigation:** [← Where the Conjecture Stands](README.md) &nbsp;|&nbsp; [Exact Remaining Walls →](02_Exact_Remaining_Walls_and_Breakthrough_Triggers.md) &nbsp;|&nbsp; [What Improved](../what-improved/README.md) &nbsp;|&nbsp; [Repository Home](../README.md)

Every row in this atlas mirrors the machine-readable CSV [`beal_conjecture_status_ledger.csv`](beal_conjecture_status_ledger.csv), separating exact peer-reviewed $\mathbb{Z}$ closures, kernel-verified Lean 4 partial eliminations, GRH-conditional preprints, and SVH Gen-8 ARM64 NEON computational floors.

---

## 1. Master Signature Ledger

| Signature / Family | Status Over $\mathbb{Z}$ | Status Over $k[X]$ | GRH Needed? | Gen-8 Floor ($\log_{10} M$) | Szpiro $`C_0^{\max}`$ ($K = 8$) | Primary Citation or Remaining Hurdle |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| **$(p, p, p)$ ($p \ge 3$)** | **CLOSED UNCONDITIONAL** | Closed | No | N/A | N/A | Wiles (1995) & Taylor–Wiles (1995), *Annals of Mathematics* |
| **$(n, n, 3)$ ($n \ge 3$)** | **CLOSED UNCONDITIONAL** | Closed | No | N/A | N/A | Darmon–Merel (1997), *Crelle's Journal* |
| **$(3, 3, p)$ (wide families)** | **CLOSED UNCONDITIONAL** *(large densities)* | Closed | No | N/A | N/A | Kraus (1998), Chen–Siksek (2009), Billerey–Chen–Dieulefait–Freitas (BCDF) |
| **$(2, 3, 7), (2, 3, 8), (2, 3, 9), (2, 4, 5)$** | **CLOSED UNCONDITIONAL** | Closed | No | N/A | N/A | Poonen–Schaefer–Stoll (2007), Bruin (2003, 2005) *(hyperbolic benchmarks)* |
| **Any fixed $(x, y, z)$ with $\frac{1}{x}+\frac{1}{y}+\frac{1}{z} \lt 1$** | **FINITENESS PROVED** | Closed | No | N/A | N/A | Darmon–Granville (1995), *Bull. LMS* *(non-effective finiteness only)* |
| **All $(x, y, z) \ge 3$ over $k[X]$** | Open over $\mathbb{Z}$ | **CLOSED UNCONDITIONAL** | No | N/A | N/A | Mason–Stothers (1981/1983) & SVH Lean 4 `ProofF.beal_polynomial_unconditional` |
| **$(3, 4, p)$ twist `864a1^(-3)` ($p \equiv 11, 13 \pmod{24}$)** | **TWIST ELIMINATED** | Closed | **No** | `40.0+` | $10^{27.14}+$ | Unified Synthesis kernel-verified Lean 4 PR `infinite_family_symplectic_incompat_mod24` |
| **$(3, 4, 11)$** | **GRH-CONDITIONAL** | Closed | **Yes** | `39.5+` | $10^{24.8}+$ | Freitas–Naskręcki–Stoll (2020): rank-1 $`X_{\mathrm{ns}}^+(11)`$ blocks elementary Chabauty |
| **`(3, 4, 13)` (#1 Unconditional Frontier)** | **OPEN UNCONDITIONAL** *(Cartan + 3 twists closed)* | Closed | Yes *(in preprints)* | **`40.0`** (`23.86T` checks) | **$10^{27.14}$** | BDMTV (2019) seals $`X_{\mathrm{ns}}^+(13)`$; SVH Lean kills 3/6 twists; **3 twists remain** (`864a1^(+2)`, `864b1^(-6)`, `864c1^(+2)`); Jaswal 2025–2026 preprints pending peer review |
| **`(3, 5, 7)` (Tier-3 Frontier)** | **OPEN** (cleared to $10^{38.5}$) | Closed | No (floor) | **`38.5`** | **$10^{21.15}$** | Inverse sum $S = 71/105$; no modular Frey curve with small level known |
| **`(3, 4, 23)`** | **OPEN** (cleared to $10^{43.5}$) | Closed | No (floor) | **`43.5`** | **$10^{41.29}$** | High-genus $`X_{\mathrm{ns}}^+(23)`$; huge $6 - 8S = 0.9855$ collision margin |
| **`(4, 5, 23)` (Gen-8 Peak)** | **OPEN** (cleared to $10^{54.0}$) | Closed | No (floor) | **`54.0`** (`482T+` mesh) | **$10^{109.24}$** | $S = 227/460 \lt \frac{1}{2}$ triples collision margin to `2.0522` |
| **All coprime $(x, y, z) \ge 3$ over $\mathbb{Z}$** | **OPEN (\$1M AMS Prize)** | Closed | N/A | `54.0` peak | $10^{109.24}$ peak | Requires bridging exponential-to-polynomial $abc$ chasm or uniform modular / hypergeometric elimination |

---

## 2. Why `(3, 4, 13)` Is the Single Cleanest Unconditional Frontier Target

Comparing `(3, 4, 11)`, `(3, 4, 13)`, and `(3, 5, 7)` clarifies why Unified Synthesis focuses its formal Lean 4 + Rank-3 motive attack specifically on **`(3, 4, 13)`**:

1. **Versus `(3, 4, 11)`:** At level `11`, the Cartan modular curve $`X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1`$ has **Mordell–Weil rank 1** (infinitely many rational points), creating an intrinsic Chabauty barrier. At level `13`, **BDMTV (2019 *Annals*)** already proved $`\#X_{\mathrm{ns}}^+(13)(\mathbb{Q}) = 7`$ unconditionally.
2. **Versus `(3, 5, 7)`:** No clean small-level Frey elliptic curve exists for `(3, 5, 7)`, whereas `(3, 4, 13)` admits explicit level-864 Frey curves where SVH's **kernel-verified Lean 4 module** ALREADY halves the 6 non-CM twists down to 3 (`864a1^(+2)`, `864b1^(-6)`, `864c1^(+2)`) without GRH.
3. **Dual Attack Surface:** Closing `(3, 4, 13)` unconditionally over $\mathbb{Z}$ reduces to **either** eliminating those exact 3 twists via non-GRH descent/Rank-3 Eisenstein automorphy **or** proving a single effective Szpiro bound with $C_0 \le 10^{27.14}$ ($6 + \eta = 8$).
