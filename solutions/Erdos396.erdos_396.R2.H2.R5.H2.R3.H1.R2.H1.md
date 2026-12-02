# Proof of `Erdos396.erdos_396.R2.H2.R5.H2.R3.H1.R2.H1`

## Summary
Proves that for every `i : ℕ`, with uniform constant `A = 40`, for every `M > i + 1` and all `T ≥ max (2 ^ 2000) (2 ^ (400 * M))`, at least `T / 40` indices `t ∈ range T` satisfy `p ^ 2 ≤ 2 * (M * (t + 1) - 1)` for all primes `p ∣ M * (t + 1) - 1 - i`.

The proof develops elementary two-sided Mertens estimates (`log X - 9 ≤ ∑_{p ≤ X} (log p) / p ≤ log X + log 4`) from `∏_{p ≤ X} p ≤ 4 ^ X`, Legendre's valuation recursion `(p - 1) * v_p(X!) ≤ X`, and `X log X - X ≤ log (X!)`. Splitting `(√(M T), T / 2]` at `√(√(M T) · (T / 2))` gives `∑_{√(M T) < p ≤ T / 2} 1 / p ≤ 90 / 100`, while primes `p ∈ (√(M T), M T]` contribute at most `(21 / 1000) * T` boundary hits, leaving at least `(29 / 1000) * T ≥ T / 40` good values in `[T / 2, T)`.

## Verification
Verified locally with the official `tools/check.sh` checker (`verdict: accepted`, axioms `[propext, Classical.choice, Quot.sound]`, zero `sorry`, zero `native_decide`).
