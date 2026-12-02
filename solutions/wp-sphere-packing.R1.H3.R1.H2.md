# Proof of `wp-sphere-packing.R1.H3.R1.H2`

## Statement
If every finite unit-ball packing with centers in the 6-dimensional cube `[0, L]^6` satisfies `|F| · vol(B₁) ≤ D · L⁶`, then every unit-ball packing `C ⊆ ℝ⁶` has `upperDensity 6 C ≤ D`.

## Proof Sketch
1. Construct the cubic lattice basis `b` of side length `L` via `exists_basis_of_det_ne_zero (Matrix.diagonal (fun _ => L))`, whose fundamental domain `ZSpan.fundamentalDomain b` has volume `L⁶` and coordinatewise lies in `[0, L]^6`.
2. For each radius `R > 0`, every ball `B(x, 1)` (`x ∈ C`) meeting `B(0, R)` has center `x ∈ B(0, R + 1)`, so its lattice floor `z = ZSpan.floor b x` lies in the finite set `S` of lattice points flooring points of `B(0, R + 1)`.
3. Each cell `C ∩ (-z + ·)⁻¹'(ZSpan.fundamentalDomain b)` is finite (bounded packing of disjoint unit balls) and translates into `[0, L]^6`, giving ball volume at most `D · L⁶` by hypothesis.
4. The translates of `ZSpan.fundamentalDomain b` for `z ∈ S` are pairwise disjoint and contained in `B(0, R + 1 + 2δ)` (`δ = ∑ ‖b i‖`), so `|S| · L⁶ ≤ vol(B(0, R + 1 + 2δ))`.
5. Hence the density at radius `R` is at most `D · ((R + 1 + 2δ) / R)⁶`, which tends to `D` as `R → ∞`, yielding `upperDensity 6 C ≤ D`.
