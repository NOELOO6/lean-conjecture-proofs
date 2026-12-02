# `Erdos852.erdos_852.parts.ii.R2.H1`

Proves the bridge from the integer binary-logarithm core `j * H ≤ Nat.log 2 x` to the real bound `H ≤ ε * Real.log x` by rounding `x ≥ max X 3` up to `m = ⌈x⌉₊`, bounding `(Nat.log 2 m : ℝ) ≤ 4 * Real.log x` via `2 ^ Nat.log 2 m ≤ m ≤ 2x` and `1/2 < Real.log 2`, and choosing `j > 4 / ε`.
