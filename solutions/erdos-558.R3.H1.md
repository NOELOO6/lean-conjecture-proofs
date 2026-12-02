# Proof of `erdos-558.R3.H1`

## Statement
For all `k : ℕ`, `R k 2 2 ≤ k ^ 2 + k + 2` and for every prime `p ≤ k`, `p ^ 2 < R k 2 2`.

## Method
1. **Upper bound (`R k 2 2 ≤ k ^ 2 + k + 2`):** For `k = 0`, `Sym2 (Fin 2) → Fin 0` is empty so `Forces 0 2 2 2` holds vacuously. For `k ≥ 1`, let `n = k ^ 2 + k + 2` and suppose a `k`-coloring `c : Sym2 (Fin n) → Fin k` avoids monochromatic `K_{2,2}`. Double counting monochromatic ordered cherries `(u, v, w)` (`v ≠ w`, `u ∉ {v, w}`, `c(u,v) = c(u,w) = i`) gives `Total + n(n-1) = ∑_u ∑_i d(u, i)^2 ≥ n(n-1)^2 / k` by Cauchy–Schwarz on each vertex's `k` color degrees (`∑_i d(u, i) = n - 1`), while avoiding `K_{2,2}` bounds each pair-color fiber by `1`, giving `Total ≤ k n (n - 1)`. Together these force `n(n-1)^2 ≤ k(kn(n-1) + n(n-1))`, contradicting `n - 1 = k^2 + k + 1 > k^2 + k`.
2. **Lower bound (`p ^ 2 < R k 2 2` for prime `p ≤ k`):** Identify `Fin (p ^ 2)` with `ZMod p × ZMod p` via base-`p` quotient/remainder and color `{u, v}` by `a * x + b + y ∈ ZMod p` (embedded into `Fin k`). In the field `ZMod p`, any monochromatic `K_{2,2}` forces `(a₁ - a₂)(x₁ - x₂) = 0`, collapsing one side and yielding a contradiction. Monotonicity of `Forces` then gives `p ^ 2 < R k 2 2`.

## Verification
Verified locally via `upstream-lts/tools/check.sh` with standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).
