# Where Beal's Conjecture Stands Today (2026 Honest Mathematical Dossier)

> **Navigation:** [Repository Home](../README.md) &nbsp;|&nbsp; [What Improved](../what-improved/README.md) &nbsp;|&nbsp; **Where the Conjecture Stands** &nbsp;|&nbsp; [Signature Atlas →](01_Signature_by_Signature_Status_Atlas.md)

**Beal's Conjecture (Andrew Beal, 1993; AMS \$1,000,000 Prize):** If $A^x + B^y = C^z$ where $A, B, C, x, y, z \in \mathbb{Z}_{+}$ with $x, y, z \ge 3$, then $A, B,$ and $C$ must share a common prime factor ($\gcd(A, B, C) \gt 1$).

This folder gives a **100% transparent, non-hyped status report** on exactly what is proved unconditionally over $\mathbb{Z}$, what is proved unconditionally over polynomials $k[X]$, what is formally kernel-verified in Lean 4, what remains GRH-conditional or pending peer review, what is cleared computationally by SVH's Gen-8 NEON Mesh, and the **four exact mathematical walls** that still separate humanity from a full proof over $\mathbb{Z}$.

![Where Beal Conjecture Stands Today Five-Tier Map](../figures/fig_08_where_beal_conjecture_stands_map.svg)

---

## 1. The Five-Tier Honesty Classification (2026)

| Tier | Mathematical Status | Verified Landmarks & Unified Synthesis Contributions | Unconditional Over $\mathbb{Z}$? |
| :---: | :--- | :--- | :---: |
| **Tier 1** | **Unconditionally Closed Over $\mathbb{Z}$** *(Peer-Reviewed)* | **Wiles / Taylor–Wiles (1995):** $(p, p, p)$ (Fermat's Last Theorem). **Darmon–Merel (1997):** $(n, n, 3)$. **Poonen–Schaefer–Stoll (2007) & Bruin (2003–2005):** $(2, 3, 7), (2, 3, 8), (2, 3, 9), (2, 4, 5)$. **Kraus / Chen–Siksek / BCDF:** wide infinite families of $(3, 3, p)$ & $(r, r, p)$. **Darmon–Granville (1995):** strictly *finite* coprime solutions for every fixed $(x, y, z)$ with $\frac{1}{x} + \frac{1}{y} + \frac{1}{z} \lt 1$. | **YES** *(for listed signatures)* |
| **Tier 2** | **Unconditionally Closed Over $k[X]$ & Kernel-Verified Partial Kills** | **Mason–Stothers (1981/1983) & SVH Lean 4 `ProofF`:** full Beal Conjecture unconditionally closed over polynomials $k[X]$. **BDMTV (2019 *Annals*):** $`\#X_{\mathrm{ns}}^+(13)(\mathbb{Q}) = 7`$ exact (closes Cartan obstruction for `(3, 4, 13)`). **Unified Synthesis Lean 4 PR ([`A03_Halberstadt_Symplectic_PR.lean`](../lean4/SvhUnified/A03_Halberstadt_Symplectic_PR.lean)):** unconditionally eliminates twist `864a1^(-3)` for **all primes $p \equiv 11, 13 \pmod{24}$**, kills `864b1^(+2)` via Halberstadt $\mathrm{III}^{\ast}$, and locks Window-2 to $C \equiv 9 \pmod{16}$ for all odd $p$. | **YES** (for $k[X]$ & listed twists / Cartan curves) |
| **Tier 3** | **GRH-Conditional & Pending Peer-Review Frontier** | **Freitas–Naskręcki–Stoll (2020):** $(3, 4, 11)$ solved conditional on GRH (rank-1 $`X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1`$ blocks elementary Chabauty). **Manvir Jaswal (2025–2026 preprints, explicitly pending peer review):** progress on $(3, 4, p)$, yet **`(3, 4, 13)` remains GRH-conditional** — leaving **`(3, 4, 13)` as the #1 open unconditional Beal signature**. | **NO** *(GRH / preprint)* |
| **Tier 4** | **Computationally Cleared & Proof-Collision Ready** *(SVH Gen-8 NEON)* | **`482T+` coprime checks across 65 signatures (`0` hits):** clears `(3, 5, 7)` past $10^{38.5}$ ($`C_0^{\max} = 10^{21.15}`$), `(3, 4, 13)` past $10^{40.0}$ ($`C_0^{\max} = 10^{27.14}`$), `(3, 4, 23)` past $10^{43.5}$ ($`C_0^{\max} = 10^{41.29}`$), and `(4, 5, 23)` past $10^{54.0}$ (**$`C_0^{\max} = 10^{109.24}`$** at $6 + \eta = 8$). | **NO** *(finite floor; instant closure once effective Szpiro arrives)* |
| **Tier 5** | **Full Beal Conjecture Over $\mathbb{Z}$** | **OPEN.** No unconditional proof over $\mathbb{Z}$ exists yet for all $(x, y, z) \ge 3$ — nor even unconditionally for `(3, 4, 13)` or `(3, 5, 7)`. Four concrete structural walls remain (detailed in [`02_Exact_Remaining_Walls_and_Breakthrough_Triggers.md`](02_Exact_Remaining_Walls_and_Breakthrough_Triggers.md)). | **OPEN** |

---

## 2. Files & Artifacts Inside `where-the-conjecture-stands/`

- [**`01_Signature_by_Signature_Status_Atlas.md`**](01_Signature_by_Signature_Status_Atlas.md) — Exact signature-by-signature ledger from $(p, p, p)$ through `(3, 4, 13)`, `(3, 5, 7)`, `(3, 4, 23)`, `(4, 5, 23)`, and general $(x, y, z)$, comparing literature theorems, GRH dependence, and SVH Gen-8 floors.
- [**`02_Exact_Remaining_Walls_and_Breakthrough_Triggers.md`**](02_Exact_Remaining_Walls_and_Breakthrough_Triggers.md) — Maps the **four exact remaining mathematical walls** and specifies what triggers instant signature closure the day any single wall is breached.
- [**`beal_conjecture_status_ledger.csv`**](beal_conjecture_status_ledger.csv) — Machine-readable `14`-row CSV tracking every signature family's $\mathbb{Z}$ status, $k[X]$ status, GRH status, Gen-8 floor, Proof-Collision $`C_0^{\max}`$ ceiling, and primary citation.
