# Proof of `Erdos396.erdos_396.R4.H2.R4.H2.R3.H2`

## Statement

For any `B, L, c : ℕ`, there exists `A : ℕ` such that for all `N > A`,
$$c \cdot \left|\left\{ x < N \;\middle|\; \exists p \le B,\; p \text{ prime},\; v_p\!\left(\binom{2x}{x}\right) < 2 \, v_p\!\left(\prod_{j=0}^{L-1}(x+j+1)\right) \right\}\right| \le N.$$

## Proof Overview

After disposing of the degenerate cases `c = 0`, `L = 0`, and `B < 2`, set
- `C0 := 4 * c * (B + 1) * L + 1`, `t := C0`, `M := L * t`,
- `k := max (12 * M + 1) (48 * (B + 1) * c + 1)`,
- `A := max L (B ^ k)`.

For any `N > A`, every exceptional `x < N` (witnessed by some prime `p ≤ B`) falls into one of two sets:

1. **High rising-factorial valuation (`bad1`)**: there exist prime `p ≤ B` and `j < L` with `p ^ t ∣ x + j + 1`.
   - Mapping `x ↦ (x + j + 1) / p ^ t - 1` injects into `Finset.range ((N + L) / p ^ t)`.
   - Since `p ^ t ≥ 2 ^ t > C0`, summing over all primes `p ≤ B` and `j < L` gives `4 * c * bad1.card ≤ N + L ≤ 2 * N`, hence `2 * c * bad1.card ≤ N`.

2. **Low central-binomial carry count (`bad2`)**: there exists prime `p ≤ B` with `S p k x < 2 * M`, where `S p k x` counts base-`p` digit positions `r < k` of `x` with digit `d ≥ (p + 1) / 2` (equivalently `p ≤ 2 * d`).
   - By an elementary self-contained proof of Legendre's formula and digit-carry arithmetic, `S p k x ≤ x.centralBinom.factorization p`.
   - On `Finset.range (p ^ k)`, induction on `k` via `x = q * p + d` establishes the exact integer variance identity
     $$\sum_{x=0}^{p^k-1} \bigl(p \cdot S(p, k, x) - k \lfloor p/2 \rfloor\bigr)^2 = k \lfloor p/2 \rfloor (p - \lfloor p/2 \rfloor) p^k.$$
   - Since `p ≤ 3 ⌊p/2⌋` and `12 * M ≤ k`, Chebyshev's inequality bounds the residue count modulo `p ^ k` by `12 * p ^ k / k`.
   - Periodicity `S p k (x % p ^ k) = S p k x` and `p ^ k ≤ B ^ k < N` extend this to `k * bad_N(p).card ≤ 24 * N`, so summing over `p ≤ B` gives `2 * c * bad2.card ≤ N`.

Combining both bounds yields `2 * c * bad.card ≤ 2 * N`, hence `c * bad.card ≤ N`.
