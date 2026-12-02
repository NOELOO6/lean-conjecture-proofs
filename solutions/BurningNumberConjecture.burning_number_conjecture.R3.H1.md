# Proof of `BurningNumberConjecture.burning_number_conjecture.R3.H1`

## Statement
If every finite connected simple graph `G` on `V` satisfies `burningNumber G ≤ Nat.sqrt (|V| - 1) + 1`, then every such graph satisfies `burningNumber G ≤ ⌈Real.sqrt |V|⌉₊`.

## Method
For any finite connected graph `G`, `hG.nonempty` gives `n = Fintype.card V > 0`. Setting `s = Nat.sqrt (n - 1)`, `Nat.sqrt_le` gives `s ^ 2 ≤ n - 1 < n`, hence `(s : ℝ) ^ 2 < (n : ℝ)`. If `⌈Real.sqrt (n : ℝ)⌉₊ ≤ s`, then `Nat.ceil_le` gives `Real.sqrt (n : ℝ) ≤ s`, and squaring contradicts `(s : ℝ) ^ 2 < (n : ℝ)`. Thus `s + 1 ≤ ⌈Real.sqrt (n : ℝ)⌉₊`.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
