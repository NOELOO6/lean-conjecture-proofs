# Proof of `Erdos396.erdos_396.R3.H2.R4.H3.R2.H2.R2.H2`

## Statement
For all `k, B ∈ ℕ` with `2(k + 1) ≤ B`, there exist `d, L ∈ ℕ` such that for all `T ≥ L`, with `M = (B!)²`, there is a finite exceptional set `E ⊆ {0, …, T - 1}` of cardinality at most `(k + 1) * ⌊T / B⌋` capturing every `t < T` for which some `i ≤ k` and prime `p > B` satisfy `p^d ≤ 2MT`, `p ∣ (n - i)` (where `n = M(t + 1) - 1`), and `2(n mod p^j) < p^j` for every `1 ≤ j ≤ 2n`.

## Proof Overview
1. **Parameter choice:** Set `s = max 1 (48 B)`, `d₀ = 2s + 1`, `d = 2 d₀`, and `L = max (2M) (2B)`. For `T ≥ L`, any prime `p` with `p^d ≤ 2MT ≤ T²` satisfies `p^{d₀} ≤ T`, so `r = ⌊log_p T⌋ ≥ d₀`.
2. **Base-`p` digit sieve along the progression `n = M(t + 1) - 1`:** Since `p > B` is prime, `gcd(p^r, M) = 1`. Because `p ≥ 3`, the carry-free condition `2(n mod p^j) < p^j` holds automatically for `j ≥ 2n + 1` as well, forcing all base-`p` digits `d_1, …, d_{r-1}` of `n` to lie below `p / 2` (at most `⌊(p+1)/2⌋^{r-1}` possibilities), while `p ∣ (n - i)` and `i < B < p` pin the units digit `n mod p = i`. Coprimality of `M` and `p^r` makes `t ↦ ((n mod p^r) / p, ⌊t / p^r⌋)` injective, giving at most `2 T (2/3)^{r-1} / p` exceptional `t < T` per pair `(i, p)`.
3. **Elementary Chebyshev shell bound and geometric summation:** From `∏_{p ≤ X} p^{⌊X/p⌋} ∣ X! ≤ X^X`, we obtain `∑_{p ≤ X} (log p) / p ≤ 2 log X`, hence `∑_{⌊log_p T⌋ = r} 1/p ≤ 4`. Summing over shells `r ∈ [d₀, ⌊log_2 T⌋]` gives at most `24 T (2/3)^{2s} ≤ T / (2B) ≤ ⌊T / B⌋` exceptional `t` for each `i ≤ k`, and summing over `0 ≤ i ≤ k` yields `|E| ≤ (k + 1) ⌊T / B⌋`.
