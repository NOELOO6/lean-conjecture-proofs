/-
The exponential of the Motzkin series

Does Mathar’s recurrence follow from the exponential generating function built from the
Motzkin series?

Emanuele Munarini’s sequence is defined by the exponential generating function F(x) =
exp(x M(x)), with M the ordinary Motzkin generating function. In 2020, R. J. Mathar
conjectured a recurrence involving four consecutive terms. A080894.recurrence proves it
for every index from 3 onward.

The proof writes t = x M(x) and uses t = x(1+t+t²). This makes both x and x dt/dx
rational functions of t. Applying the operator x d/dx three times to exp(t) gives a
polynomial identity. Extracting the coefficient of each power of x and restoring the
factorial from the exponential generating function gives the recurrence.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A080894.md
-/

import Conjectures.MotzkinDifferential

/-! # The all-index recurrence for the exponential of the Motzkin generating series -/

namespace A080894
open PowerSeries
open scoped PowerSeries
noncomputable section

private theorem coeff_euler (n : ℕ) (f : ℚ⟦X⟧) :
    coeff n (E f) = n * coeff n f := by
  change coeff n (X * (d⁄dX ℚ f)) = _
  cases n with
  | zero => simp [coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [← pow_one (X : ℚ⟦X⟧), coeff_X_pow_mul, coeff_derivative, Nat.cast_succ, mul_comm]

/-- Mathar's conjecture for every index at which all four terms are defined. -/
theorem recurrence (n : ℕ) (hn : 3 ≤ n) :
    (-2*(n:ℚ)+3)*a n + (-2*(n:ℚ)^3+9*(n:ℚ)^2-9*n+1)*a (n-1) +
    ((n:ℚ)-1)*(n-2)*(4*(n:ℚ)^2-2*n-3)*a (n-2) +
    3*((n:ℚ)-1)*(n-3)*(2*n-1)*(n-2)^2*a (n-3) = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 3 k]
  rw [show k+3-1 = k+2 by omega, show k+3-2 = k+1 by omega, show k+3-3 = k by omega]
  have h := congrArg (coeff (k+3)) differential_equation
  have shift₁ (f : ℚ⟦X⟧) : coeff (k+3) (X*f) = coeff (k+2) f := by
    simpa only [pow_one] using coeff_X_pow_mul f 1 (k+2)
  have shift₂ (f : ℚ⟦X⟧) : coeff (k+3) (X^2*f) = coeff (k+1) f :=
    coeff_X_pow_mul f 2 (k+1)
  have shift₃ (f : ℚ⟦X⟧) : coeff (k+3) (X^3*f) = coeff k f := coeff_X_pow_mul f 3 k
  simp only [lhs, map_add, map_sub, map_neg, shift₁, shift₂, shift₃, coeff_C_mul,
    coeff_euler, map_zero] at h
  simp only [a, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ] at h ⊢
  linear_combination (((k:ℚ)+2)*(k+1)*(k.factorial:ℚ)) * h

#print axioms recurrence

end
end A080894
