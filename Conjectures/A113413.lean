/-
Schulte’s formula for the coordination triangle

How are the entries of Schulte’s coordination triangle related to Mittag-Leffler
polynomial coefficients?

Werner Schulte related every entry below the diagonal of a Riordan array to the
coefficients of a Mittag-Leffler polynomial. This proof starts from Barry’s Delannoy sum
and Bala’s falling-factorial expansion of the polynomials. If H = (1+x)/(1−x), it also
proves M(n,m) = n! [xⁿ] Hᵐ for every pair of nonnegative integers. Exchanging the roles
of the argument and the coefficient index gives Schulte’s factor of 1/k! and the shift in
the powers of n−k.

@ivillar contributed the merged LeftToSolve statement and submitted an independent proof
while this derivation was in progress.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A113413.md
-/

module

public import Conjectures.MittagLefflerCoordination

/-! # Schulte's coordination triangle

The defining Riordan columns are powers of (1+x)/(1−x). The corresponding
Mittag-Leffler polynomials give these columns after division by the stated
factorial and the positive argument.
-/
@[expose] public section
namespace Conjectures.Schulte
open Finset Polynomial

/-- The Delannoy numbers D(n, k) = A008288(n, k), zero for n < k. -/
def D (n k : ℕ) : ℕ :=
  if k ≤ n then ∑ j ∈ Finset.range (n - k + 1), (n - k).choose j * k.choose j * 2 ^ j else 0

/-- A113413: T(n, k) = D(n, k) + D(n-1, k), with D(-1, k) = 0. -/
def T (n k : ℕ) : ℕ := D n k + if n = 0 then 0 else D (n - 1) k

/-- A137513 as a triangle with rows and columns indexed from 1. -/
noncomputable def A137513 (r c : ℕ) : ℚ := (M (r - 1)).coeff (c - 1)


theorem D_eq (k m : ℕ) : D (k+m) k=del m k := by
  unfold D del
  rw [if_pos (by omega),show k+m-k=m by omega]
  apply sum_change_cutoff
  intro j h
  rcases h with h|h
  · simp [Nat.choose_eq_zero_of_lt (show m<j by omega)]
  · simp [Nat.choose_eq_zero_of_lt (show k<j by omega)]

theorem actual_row (k m : ℕ) : (T (k+(m+1)) k:ℚ) =
    PowerSeries.coeff (m+1) (H^(k+1)) := by
  rw [coeff_row,T,if_neg (by omega),show k+(m+1)-1=k+m by omega,D_eq,D_eq]

theorem main (n k : ℕ) (h : k<n) :
    (T n k : ℚ) = (∑ i ∈ Icc 2 (k + 2), A137513 (k + 2) i * ((n - k : ℕ) : ℚ) ^ (i - 2)) /
      (k.factorial : ℚ) := by
  obtain ⟨m,rfl⟩ : ∃ m, n=k+(m+1) := ⟨n-k-1,by omega⟩
  rw [actual_row,show k+(m+1)-k=m+1 by omega]
  have he:=coeff_identity k m
  rw [eval_shift] at he
  unfold A137513
  rw [show k+2-1=k+1 by omega,eq_div_iff (by positivity)]
  apply mul_right_cancel₀ (b:=((m+1:ℕ):ℚ)) (by positivity)
  linear_combination -he

#print axioms main
#print axioms egf
end Conjectures.Schulte
