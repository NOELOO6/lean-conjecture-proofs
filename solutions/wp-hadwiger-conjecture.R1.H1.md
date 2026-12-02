# Proof of `wp-hadwiger-conjecture.R1.H1` (Levi's Theorem, 1955)

## Statement
Every compact convex body `K ⊆ ℝ²` with nonempty interior is covered by `4` smaller positive homothets (`CoveredBy K 4`), and `¬ CoveredBy K 3 ↔ IsParallelepiped K`.

## Proof Sketch
1. **Affine invariance and the unit square:** `CoveredBy` and `IsParallelepiped` are invariant under affine equivalences of `ℝ²`. The unit square `[0, 1]²` is covered by `4` homothets of ratio `3/4`, and cannot be covered by `3` smaller homothets because no homothet of ratio `< 1` can contain two of its `4` corners.
2. **Boltyanski's illumination lemma:** If `K` is illuminated by `m` directions `d₁, …, d_m` (every `p ∈ K` has `p + t • dᵢ ∈ interior K` for some `i` and `t > 0`), compactness and convexity produce uniform `ε, ρ > 0` and a ratio `λ ∈ (0, 1)` giving `CoveredBy K m`.
3. **Dual criterion via Hahn–Banach:** After translating so `0 ∈ interior K`, `d` illuminates `p ∈ K` whenever `⟨e(θ), d⟩ < 0` for every outward normal angle `θ ∈ normalCone K p`, proved by `geometric_hahn_banach_point_open` and sequential compactness of `[-π, π]`.
4. **Normal-cone decomposition on `ℝ`:** For each `p ∈ K`, `normalCone K p` is closed, `2π`-periodic, convex on arcs of length `< π`, and contains no antipodal pair `{θ, θ + π}`. The open interiors `openNormal K p` are pairwise disjoint for distinct `p ∈ K`; setting `U = ⋃_{p ∈ K} openNormal K p`, connectedness of `(a, a + π)` ensures every open arc of length `π` contains a clean angle in `Uᶜ`.
5. **Dichotomy:** If three clean angles `ψ₁ < ψ₂ < ψ₃ < ψ₁ + 2π` have all three cyclic gaps `< π`, the three inward directions `-e((ψ₁+ψ₂)/2)`, `-e((ψ₂+ψ₃)/2)`, `-e((ψ₃+ψ₁+2π)/2)` illuminate every `p ∈ K`, yielding `CoveredBy K 3` (hence `CoveredBy K 4`). Otherwise, `Uᶜ` consists modulo `2π` of exactly two antipodal pairs `{ψ₁, s, ψ₁ + π, s + π}`, forcing `K` to equal the parallelogram bounded by those four supporting lines (`IsParallelepiped K`).
