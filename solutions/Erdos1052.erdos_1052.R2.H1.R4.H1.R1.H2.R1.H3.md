# Proof of `Erdos1052.erdos_1052.R2.H1.R4.H1.R1.H2.R1.H3`

## Summary
Proves that for any prime bound `P : ℕ` and exponent bound `A : ℕ → ℕ`, the product `∏ q ∈ E, q ^ f q` over any finite set `E` of primes `q ≤ P` with `f q ≤ A q` is uniformly bounded above by `B = ∏ q ∈ Finset.Icc 1 P, q ^ A q`.

## Verification
Verified locally with the official `tools/check.sh` checker (`verdict: accepted`, axioms `[propext, Classical.choice, Quot.sound]`, zero `sorry`, zero `native_decide`).
