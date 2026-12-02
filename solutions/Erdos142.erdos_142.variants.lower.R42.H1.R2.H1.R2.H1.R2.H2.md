# Proof of `Erdos142.erdos_142.variants.lower.R42.H1.R2.H1.R2.H1.R2.H2`

## Statement
There exists a constant `D ≥ 0` such that for every `j : ℕ` and every `S ⊆ [1, 2^j]`, some translate `t + S` contains a set `P` of primes `≤ 4 · 2^j` satisfying `|S| ≤ D · |P| · (j + 1)`.

## Proof Sketch
1. **Double counting shifts:** Letting `N = 2^j`, `Q = {p prime : N < p ≤ 4N}`, and `P_t = {p ∈ Q : ∃ s ∈ S, p = t + s}` for `t ∈ [1, 4N]`, the injective map `(s, p) ↦ (p - s, p)` from `S × Q` into `Σ_{t ∈ [1, 4N]} P_t` gives `|S| · |Q| ≤ ∑_{t=1}^{4N} |P_t|`, so some `t` satisfies `|S| · |Q| ≤ 4N · |P_t|`.
2. **Elementary Chebyshev lower bound on `|Q|` for `j ≥ 16`:** Using `4^(2N) ≤ (4N + 1) · C(4N, 2N)`, the Legendre–Kummer bound `p^{v_p(C(4N, 2N))} ≤ 4N` (with `v_p ≤ 1` for `p > 4 · 2^{j/2}`), and Erdős's primorial bound `∏_{p ≤ N} p ≤ 4^N`, we obtain `2^(2N) ≤ 2^((j + 3) + (j + 2)(4 · 2^{j/2} + |Q|))`, yielding `2^j ≤ 2(j + 1)|Q|` for all `j ≥ 16`.
3. **Small scales `j < 16`:** Bertrand's postulate (`Nat.exists_prime_lt_and_le_two_mul`) gives `|Q| ≥ 1`, so `|S| ≤ 4 · 2^{15} · |P_t| ≤ 131072 · |P_t| · (j + 1)`. Combining both regimes yields `D = 131072`.
