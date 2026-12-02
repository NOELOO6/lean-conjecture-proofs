# Proof of `arxiv-2105.00779` (Global representation of the fractional logistic solution)

## Overview

This submission proves `OMA.S_arxiv_2105_00779.main` for every `α ∈ (0, 1)` and `c ∈ (0, 1)`, establishing that the nested-quadrature series `globalFormula α c` is the unique global Volterra solution in `[0, 1]`, satisfies the Caputo Laplace-transform equation, converges absolutely, and obeys the explicit geometric error bound in the `exp(2^(1/α) t)` Bielecki weight.

## Proof Outline

1. **Kernel & Lipschitz bounds:** `clippedLogistic` is continuous, `1`-Lipschitz, nonnegative, and bounded above by `1/4`. For `α ∈ (0, 1)` and `p > 0`, Euler's Gamma integral (`Real.Gamma_eq_integral`) with scaling `x = p r` gives `∫ r in Ioi 0, exp(-(p * r)) * kernel α r = p ^ (-α)`.
2. **Continuity & Bielecki contraction:** Rescaling `r = t u` maps `fractionalIntegral α g t` to `t^α ∫ u in Ioo 0 1, kernel α u * g(t(1 - u))`, proving continuity of `quadrature α c f` on `[0, ∞)` by dominated convergence. With weight `λ = 2^(1/α)` (so `λ^(-α) = 1/2`), `quadrature α c` contracts by `1/2` in the `e^{λ t}`-weighted supremum norm, giving `|terms α c n t| ≤ (1/2)^(n + 1) e^{λ t}`.
3. **Convergence, error bound, fixed point, uniqueness:** Summing the geometric tail gives absolute convergence, `‖globalFormula α c t - (quadrature α c)^[n] (fun _ => c) t‖ ≤ e^{λ t} (1/2)^n`, locally uniform continuity on `[0, ∞)`, the fixed-point identity `u = quadrature α c u`, and uniqueness of any `IsLogisticSolution`.
4. **Invariant box `[0, 1]`:** Nonnegativity gives `u t ≥ c > 0`. If `u t > 1`, taking `t₀ = sSup {s ∈ [0, t] | u s ≤ 1}` gives `u t₀ ≤ 1` and `clippedLogistic (u s) = 0` on `(t₀, t)`, so monotonicity of `(·)^(α - 1)` yields `u t ≤ u t₀ ≤ 1`, contradiction.
5. **Caputo Laplace identity:** Converting `laplace p u - c / p` to an `ℝ≥0∞` `lintegral`, swapping integration via Tonelli (`lintegral_lintegral_swap`), and shifting `t = s + r` yields `laplace p u - c / p = p^(-α) * laplace p (logistic ∘ u)`.
