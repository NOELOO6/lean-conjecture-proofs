# Proof of `Erdos142.erdos_142.variants.lower.R3.H2.R2.H2.R1.H1.R1.H3.R31.H1`

## Statement
For every prime `p`, every `f : ZMod p → ℝ` with `|f x| ≤ 1`, every `θ ≥ 0`, and every `ξ : ZMod p → ZMod p → ZMod p`, if the 2-fold derivative spectrum satisfies
`p ^ 4 * θ ≤ ∑ h₁, ∑ h₂, ‖∑ x, f x * f (x + h₁) * f (x + h₂) * f (x + h₁ + h₂) * e(x * ξ h₁ h₂ / p)‖ ^ 2`,
then `θ ^ 4 * p ^ 4 ≤ ∑ h₁, Q(ξ h₁)`, where `Q(φ)` counts additive quadruples `(a, b, c, d)` in `(ZMod p)^4` with `a + b = c + d` and `φ a + φ b = φ c + φ d`.

## Proof Sketch
1. For each fixed `h₁ : ZMod p`, define `g₁ x = f x * f (x + h₁)`. Since `|f| ≤ 1`, we have `|g₁ x| ≤ 1`, and the inner sum over `h₂` is the 1-fold derivative spectrum `S(h₁)` of `g₁` with phase `ξ h₁`.
2. Applying the 1-fold Gowers Cauchy–Schwarz chain (reindexing by `u = x - y`, applying Cauchy–Schwarz twice, and evaluating character orthogonality on `ZMod p`) yields `S(h₁) ^ 4 ≤ p ^ 9 * Q(ξ h₁)` for every `h₁`.
3. Applying Cauchy–Schwarz twice over `h₁ : ZMod p` gives `(∑ h₁, S(h₁)) ^ 4 ≤ p ^ 3 * ∑ h₁, S(h₁) ^ 4 ≤ p ^ 12 * ∑ h₁, Q(ξ h₁)`.
4. Combining with `p ^ 4 * θ ≤ ∑ h₁, S(h₁)` and cancelling `p ^ 12 > 0` gives `θ ^ 4 * p ^ 4 ≤ ∑ h₁, Q(ξ h₁)`.
