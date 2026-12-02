# Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H1

## Statement
For any prime `p`, integer `q`, and coloring `g : ZMod p → ℕ` with `g x < q` for all `x` and no monochromatic 4-term arithmetic progression of nonzero common difference, we have `2 ≤ q` and there exists `s < q` with `p ≤ q * #{x : ZMod p | g x = s}`.

## Proof Outline
1. Since `p` is prime, `(1 : ZMod p) ≠ 0`. If `q ≤ 1`, then `g x = 0` for all `x`, so `(0, 1)` gives a monochromatic 4-AP, contradicting the hypothesis; hence `2 ≤ q`.
2. The color classes `{x : ZMod p | g x = s}` for `s ∈ Finset.range q` partition `Finset.univ : Finset (ZMod p)`, so the sum of their cardinalities equals `p`.
3. If `q * #{x | g x = s} < p` for every `s < q`, summing over the nonempty set `Finset.range q` yields `q * p < q * p`, a contradiction.
