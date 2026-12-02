# Disproof of `arxiv-2104.12382` (Nonrigidity of flat ribbons)

## Overview

This submission disproves `OMA.S_arxiv_2104_12382.main` (`Determination`), which asserts that a center curve `γ`, ribbon half-width `w`, and ruling angle `α(t)` uniquely determine the surface of a flat, embedded, compact, nonplanar ribbon.

## Counterexample

Take `L = 1`, `w = 1/2`, the circular arc `γ(t) = (cos t, sin t, 0)` on `[0, 1]`, and constant orthogonal ruling angle `α(t) = π/2`. Compare two flat ribbons sharing `(L, w, γ, α)`:

1. **Vertical cylinder:** `r₀(t) = (0, 0, 1/2)`.
2. **Right circular cone:** `r₁(t) = (3/10 · cos t, 3/10 · sin t, 4/10)`.

Both satisfy `γ'(t) · r(t) = 0` (so `rulingAngle = arccos 0 = π/2`), `spanSq(γ'(t), r(t)) = 1/4 = w²`, developability `triple(γ'(t), r(t), r'(t)) = 0` (since `r₀' = 0` and `r₁' = (3/10) γ'`), regularity (`γ' + s r₁' = (1 + 3s/10) γ' ⊥ r₁` with `1 + 3s/10 ≥ 7/10 > 0`), embeddedness on `[0, 1] × [-1, 1]` (via the third coordinate and monotonicity of `cos` on `[0, 1] ⊂ [0, π]`), compactness, and local nonplanarity on every open rectangle `J × K ⊆ (0, 1) × (-1, 1)`.

However, the two surfaces are distinct: `parametrization γ r₁ (0, 1) = (13/10, 0, 4/10)` satisfies `x₀² + x₁² = 169/100 ≠ 1`, whereas every point of `surface 1 γ r₀` lies on the cylinder `x₀² + x₁² = cos² t + sin² t = 1`.
