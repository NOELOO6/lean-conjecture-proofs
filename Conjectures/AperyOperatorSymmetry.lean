import Conjectures.AperyFiniteODE

namespace AperyODE

open Polynomial

variable {K : Type*} [Field K]

/-- At a simple root of the cubic the constant term determines all
coefficients below the characteristic. -/
theorem solution_coeff_unique {p : ℕ} [CharP K p] {b c a z : K} (hc : c ≠ 0)
    {f g : K[X]} (hf : op b c a f = 0) (hg : op b c a g = 0)
    (h0 : g.coeff 0 = z*f.coeff 0) :
    ∀ k < p, g.coeff k = z*f.coeff k := by
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro hk
    cases k with
    | zero => exact h0
    | succ j =>
      cases j with
      | zero =>
        have ef := op_zero b c a f
        have eg := op_zero b c a g
        rw [hf, coeff_zero] at ef
        rw [hg, coeff_zero, h0] at eg
        apply mul_left_cancel₀ hc
        linear_combination z * ef - eg
      | succ j =>
        have nz : ((j+2 : ℕ) : K) ≠ 0 := by
          rw [Ne, CharP.cast_eq_zero_iff K p]
          exact Nat.not_dvd_of_pos_of_lt (by omega) hk
        have nz' : (j:K)+2 ≠ 0 := by simpa using nz
        have ef := op_succ b c a f j
        have eg := op_succ b c a g j
        rw [hf, coeff_zero] at ef
        rw [hg, coeff_zero, ih j (by omega) (by omega), ih (j+1) (by omega) (by omega)] at eg
        apply mul_left_cancel₀ (mul_ne_zero hc (pow_ne_zero 2 nz'))
        linear_combination z * ef - eg

private theorem shift_derivative (t : K) (f : K[X]) :
    taylor t (derivative f) = derivative (taylor t f) := by
  simp [taylor_apply, derivative_comp]

/-- Translate the differential operator to any other root of its cubic.
The discriminant of the new leading term enters through the new linear coefficient. -/
theorem translate_at_root (b c a t : K) (root : t^3+b*t^2+c*t=0) (f : K[X]) :
    taylor t (op b c a f) =
      op (3*t+b) (3*t^2+2*b*t+c) (t+a) (taylor t f) := by
  have cubic : taylor t (X^3 + C b * X^2 + C c * X) =
      X^3 + C (3*t+b) * X^2 + C (3*t^2+2*b*t+c)*X := by
    have h := congrArg (C : K → K[X]) root
    simp only [map_add, map_mul, map_pow, map_zero] at h
    simp only [map_add, taylor_mul, taylor_X_pow, taylor_C, taylor_X,
      map_mul, map_pow, Polynomial.C_ofNat]
    linear_combination h
  simp only [op, map_add, shift_derivative, taylor_mul, cubic, taylor_X, taylor_C]
  rw [add_assoc X (C t) (C a)]

end AperyODE
