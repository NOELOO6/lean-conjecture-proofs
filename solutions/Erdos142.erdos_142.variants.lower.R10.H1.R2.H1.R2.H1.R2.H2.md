# Proof of `Erdos142.erdos_142.variants.lower.R10.H1.R2.H1.R2.H1.R2.H2`

## Statement
There is `C ≥ 0` such that for every `m` and every nonempty `S ⊆ ℕ` with `Nat.log2 x = m` for all
`x ∈ S` (a dyadic shell `S ⊆ [2^m, 2^(m+1))`), there are `r`, a colouring `col` and a map `f` with
`r · |S| ≤ C (m+1) 2^m`, `col x < r` and `f x ∈ S` for all `x < 2^m`, and equal colours forcing
equal translations (`col x = col y → f x + y = f y + x`).

We take `C = 2`.

## Proof
1. **Shell bounds.** Every `s ∈ S` satisfies `s < 2^(m+1)` and `x ≤ s` for all `x < 2^m`
   (using `Nat.log2_self_le`, `Nat.lt_log2_self`; the case `s = 0` forces `m = 0`).
2. **Double counting.** For `x < 2^m`, the translations `t < T := 2^(m+1)` with `x + t ∈ S`
   are in bijection with `S` (`t ↦ x + t`). Hence for any `U ⊆ [0, 2^m)`,
   `∑_{t<T} |{x ∈ U : x + t ∈ S}| = |U|·|S|`, so some `t` covers at least `|U|·|S| / T` points of `U`.
3. **Greedy cover with harmonic bound.** By strong induction on `n = |U|`, there is a set `L` of
   translations covering `U` with `|L|·|S| ≤ T · H(n)`, where `H` is the harmonic number:
   remove the `c ≥ n|S|/T` points covered by the chosen `t`, recurse, and use
   `H(n) − H(n−c) ≥ c/n`.
4. **Dyadic harmonic bound.** `H(2^m) ≤ m + 1`, since `H(2a) − H(a) ≤ a/(a+1) ≤ 1`.
5. **Colouring.** Apply step 3 to `U = [0, 2^m)`, choose a covering translation `t(x) ∈ L` for each
   `x`, colour `x` by the index of `t(x)` in `L` (`L.equivFin`), and set `f x = x + t(x)`.
   Then `r = |L|`, `r·|S| ≤ 2^(m+1)(m+1) = 2(m+1)2^m`, and equal colours give equal translations.
