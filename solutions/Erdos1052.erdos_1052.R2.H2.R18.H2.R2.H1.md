# Proof of `Erdos1052.erdos_1052.R2.H2.R18.H2.R2.H1`

## Summary
Proves that for odd `C` coprime to `7 * 43`, if `b = 2 ^ a * (7 ^ 3 * C)` and `u = ∏ q ∈ b.primeFactors, (1 + q ^ b.factorization q)` satisfy `u * ∏ p ∈ S, (1 + p) = (2 * b) * ∏ p ∈ S, p` for a finite set `S` of primes, then `43 ∈ S`. Since `b.factorization 7 = 3`, `43 ∣ 1 + 7 ^ 3 ∣ u`, while `43` is prime and does not divide `2 * b`, forcing `43` to divide one of the primes in `S`.

## Verification
Verified locally with the official `tools/check.sh` checker (`verdict: accepted`, axioms `[propext, Classical.choice, Quot.sound]`, zero `sorry`, zero `native_decide`).
