# Erdos142.erdos_142.variants.lower.R1.H2.R3.H1.R2.H1.R2.H1.R1.H1.R3.H2

## Statement
For any prime `p`, integer `q`, and coloring `g : ZMod p → ℕ` without a monochromatic 4-term arithmetic progression of nonzero common difference, every color class `{x : ZMod p | g x = s}` has cardinality strictly less than `p`.

## Proof Outline
Since the color class is a subset of `Finset.univ : Finset (ZMod p)` (which has cardinality `p`), its cardinality is at most `p`. If it equals `p`, the color class equals `Finset.univ`, so `g` is identically `s`; then `a = 0, d = 1 ≠ 0` in `ZMod p` (as `p` is prime) forms a monochromatic 4-AP, a contradiction.
