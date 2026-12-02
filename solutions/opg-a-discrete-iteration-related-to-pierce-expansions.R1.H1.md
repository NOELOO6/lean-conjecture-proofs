# Proof of `opg-a-discrete-iteration-related-to-pierce-expansions.R1.H1`

## Statement
If there exists `C : ℕ` such that `pierceLength a b ≤ C * Nat.log 2 a ^ 2` for all `0 < b < a`, then there exists `C' : ℝ` such that `(pierceLength a b : ℝ) ≤ C' * Real.log a ^ 2` for all `0 < b < a`.

## Method
Using `Real.exp_one_lt_d9` (`exp 1 < 4`), we have `exp (1 / 2) ≤ 2`, hence `1 / 2 ≤ Real.log 2`. Together with `Nat.pow_log_le_self` (`2 ^ Nat.log 2 a ≤ a`), taking logarithms gives `Nat.log 2 a ≤ 2 * Real.log a`, so `(Nat.log 2 a : ℝ) ^ 2 ≤ 4 * Real.log a ^ 2`, and `C' = 4 * C` suffices.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
