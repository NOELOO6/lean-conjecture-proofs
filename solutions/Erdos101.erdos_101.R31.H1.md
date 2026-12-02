# Proof of `Erdos101.erdos_101.R31.H1`

## Statement
Given a five-free finite planar point set `S : Finset ℝ²` (`NonCollinearFor 5 (S : Set ℝ²)`) and a finite set `B` of four-point lines (`∀ L ∈ B, L ∈ linesWithPointsFor 4 (S : Set ℝ²)`), construct `X : Finset ℝ`, `f : ℝ → ℝ`, and `M : Finset (ℝ × ℝ)` such that:
- `X.card = S.card` and `M.card = B.card`,
- every affine line `y = m x + c` meets the graph of `f` over `X` in at most `4` points, and
- every `(m, c) ∈ M` meets the graph of `f` over `X` in exactly `4` points.

## Proof Summary
1. **Generic shear-rotation parameter (`exists_injOn_uMap`):** Define the linear chart `u_t(p) = p₀ + t p₁`, `v_t(p) = p₁ - t p₀`. Distinct points `p ≠ q` in `S` share `u_t(p) = u_t(q)` only for the single forbidden parameter `t = -(p₀ - q₀) / (p₁ - q₁)` (when `p₁ ≠ q₁`). Choosing `t` strictly above the maximum of this finite bad set makes `u_t` injective on `S`.
2. **Function graph representation:** Set `X = S.image u_t` (`|X| = |S|`) and `f(u_t(p)) = v_t(p)` on `X`. Any affine relation `v_t(p) = m u_t(p) + c` rearranges to `(m + t) p₀ + (m t - 1) p₁ + c = 0`, whose linear part is never `(0, 0)` since `t² + 1 > 0`. Hence points satisfying it are collinear (`collinear_of_affine_eq`), so `NonCollinearFor 5 S` yields the universal cap `≤ 4`.
3. **Bijection on four-point lines (`mem_affineSpan_pair_iff_uv`):** Since `(u_t, v_t)` has determinant `1 + t² > 0` (`uv_eq_imp_eq`), any line `L = affineSpan ℝ {p, q}` through distinct points `p, q ∈ S` satisfies `r ∈ L ↔ v_t(r) = m_L u_t(r) + c_L` for all `r ∈ ℝ²`. Mapping `L ↦ (m_L, c_L)` is therefore injective on `B` (`|M| = |B|`) and preserves the exact `4`-point incidence count on `S`.
