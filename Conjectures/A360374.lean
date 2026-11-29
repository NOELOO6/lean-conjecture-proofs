/-
Primitive rows of the Wythoff array

What is the longest possible run of Wythoff rows with coprime adjacent entries?

Clark Kimberling conjectured that five is the longest run of Wythoff rows in which
adjacent entries are coprime. Rows 36 through 40 give such a run. Every six consecutive
rows contain two adjacent entries with a common factor. The exact limiting proportions of
primitive and nonprimitive rows are **6/π²** and **1 − 6/π²**, respectively, which round
to the conjectured 0.608 and 0.392.

The gcd of adjacent entries in row n is gcd(n−1, floor(nφ)). Count its divisors by
viewing the first N rows as integer points in a narrow strip. An integer change of
coordinates with determinant −1, iterated a suitable number of times, puts them in a box
of side proportional to √N and preserves divisibility. Each horizontal or vertical slice
is an interval. Counting multiples in these intervals gives a uniform summable bound, so
Möbius inversion and the Basel sum give the density.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A332938.md
-/

module

public import Conjectures.WythoffDensity

/-! Kimberling's conjecture for the complementary nonprimitive rows. -/

@[expose] public section
namespace Conjectures.Wythoff
open Filter Topology

theorem nonprimitive_prediction :
    Tendsto (fun N : ℕ => (nonprimitiveCount N:ℝ)/N) atTop (𝓝 (1-6/Real.pi^2)) ∧
    (0.3915:ℝ)<1-6/Real.pi^2 ∧ 1-6/Real.pi^2<(0.3925:ℝ) := by
  obtain ⟨a,b⟩:=numerical_density
  exact ⟨nonprimitive_density,by linarith,by linarith⟩

#print axioms nonprimitive_prediction
end Conjectures.Wythoff
