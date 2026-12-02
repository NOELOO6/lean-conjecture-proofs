# Proof of `Erdos142.erdos_142.variants.lower.R10.H1.R3.H2.R1.H1`

## Statement
For every `S : Set ℕ` and `k : ℕ∞`, `S.IsAPOfLengthFree k` holds if and only if `k ≤ 1` or there do not exist `a, d : ℕ` with `0 < d` such that `a + i * d ∈ S` for all `i : ℕ` with `(i : ℕ∞) < k`.

## Method
If `k ≤ 1`, both sides hold immediately from `Set.IsAPOfLengthFree`. Otherwise (`¬ k ≤ 1`):
- Forward: any `a, d` with `0 < d` and `a + i * d ∈ S` for all `(i : ℕ∞) < k` defines a subset `t = {a + n • d | (n : ℕ∞) < k} ⊆ S`. Injectivity of `n ↦ a + n * d` for `0 < d` yields `ENat.card ↥t = k` (for both finite `k = m` via `Fin m` and `k = ⊤` via `ℕ`), contradicting `S.IsAPOfLengthFree k`.
- Backward: any subset `t ⊆ S` with `t.IsAPOfLengthWith k a d` must have `0 < d` (since `d = 0` forces `t` to be subsingleton, giving `k = ENat.card ↥t ≤ 1`), producing the forbidden progression in `S`.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
