import Mathlib

/-!
The OEIS title defines the count as the number of extreme points of the
polytope of nonnegative symmetric real matrices with all row and column
sums at most one. For a symmetric matrix the column inequalities are the
row inequalities. Plouffe's conjecture specifies the logarithmic derivative
of the exponential generating series. The equation below clears both
denominators. Sources: https://oeis.org/A006848 and https://arxiv.org/abs/0911.4975 .
-/

namespace OMA.S_oeis_a006848

open Finset Matrix

abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) ℝ

noncomputable def row {n : ℕ} (M : Mat n) (i : Fin n) := ∑ j,M i j

def poly (n : ℕ) : Set (Mat n) := {M |
  (∀ i j,M i j=M j i) ∧ (∀ i j,0 ≤ M i j) ∧ ∀ i,row M i ≤ 1}

noncomputable def vertexCount (n : ℕ) : ℕ := ((poly n).extremePoints ℝ).ncard

open PowerSeries

abbrev S := PowerSeries ℚ

noncomputable def egf : S := PowerSeries.mk fun n => (vertexCount n:ℚ)/n.factorial

theorem main :
    d⁄dX ℚ egf*(X-1)^2*(X+1)^2=(2+X+X^4+X^5-2*X^3-2*X^2)*egf := by
  sorry

end OMA.S_oeis_a006848
