# Proof of `Erdos396.erdos_396.R4.H2.R3.H2.R1.H1.R1.H2.R1.H1`

## Summary
Proves that for every `D : ℕ`, there exist `k ≥ 1` and `A : ℕ` (specifically `k = 2 * max 1 (24 * D) + 1`, `A = 2`) such that for every `N ≥ A`, there is an exceptional set `E ⊆ {0, …, N - 1}` with `D * E.card ≤ N` outside which every `m < N` divisible by a prime `p` with `p ^ k ≤ N` admits `t : ℕ` with `p ^ t ≤ 2 * ((m / p) % p ^ t)`.

The proof combines:
1. A base-`p` digit-counting bound showing that for any prime `p` with `L = Nat.log p N ≥ 2`, at most `2 * (N / p) * (2 / 3) ^ (L - 1)` integers `m < N` fail the carry condition for `p`.
2. An elementary Chebyshev bound `∑_{p ≤ X} (log p) / p ≤ 2 * log X` derived directly from `∏_{p ≤ X} p ^ (X / p) ∣ X! ≤ X ^ X`, giving `∑_{Nat.log p N = L} (1 / p) ≤ 2 * (L + 1) / L ≤ 4`.
3. A telescoping geometric sum over `L ∈ [k, Nat.log 2 N]` bounding `E.card ≤ 24 * N * (2 / 3) ^ (k - 1) ≤ N / D`.

## Verification
Verified locally with the official `tools/check.sh` checker (`verdict: accepted`, axioms `[propext, Classical.choice, Quot.sound]`, zero `sorry`, zero `native_decide`).
