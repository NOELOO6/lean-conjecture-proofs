# Proof of `Erdos821.erdos_821.variants.lichtman.R2.H1`

## Statement
If there exist natural numbers `a, b` with `0 < b`, `71568 * b < 100000 * a`, and infinitely many `n` satisfying `n ^ a < Erdos821.g n ^ b`, then there exists `c > (0.71568 : ℝ)` such that `(n : ℝ) ^ c < (Erdos821.g n : ℝ)` for infinitely many `n`.

## Method
Set `c = (a : ℝ) / (b : ℝ)`. Since `b > 0` and `71568 * b < 100000 * a`, `0.71568 < c`. For every `n` with `n ^ a < Erdos821.g n ^ b`, casting to `ℝ` and raising both sides to the positive power `1 / b` via `Real.rpow_lt_rpow` and `Real.rpow_mul` yields `(n : ℝ) ^ (a / b) < (Erdos821.g n : ℝ)`, so infinitude transfers by `Set.Infinite.mono`.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
