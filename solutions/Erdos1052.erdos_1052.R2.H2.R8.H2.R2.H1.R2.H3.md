# Proof of `Erdos1052.erdos_1052.R2.H2.R8.H2.R2.H1.R2.H3`

## Summary
Proves by induction on `K` that products `∏ p ∈ P, (p + 1) / p` of at most `K` positive integers cannot approach any rational target `x` arbitrarily closely from below: there exists `δ > 0` such that any such product strictly less than `x` is at most `x - δ`. Applied to `x = D / C`, the equation `C * (2 ^ a + 1) * ∏ (p + 1) = 2 ^ a * D * ∏ p` forces `δ ≤ (D / C) / (2 ^ a + 1)`, bounding `a` and establishing finiteness.

## Verification
Verified locally with the official `tools/check.sh` checker (`verdict: accepted`, axioms `[propext, Classical.choice, Quot.sound]`, zero `sorry`, zero `native_decide`).
