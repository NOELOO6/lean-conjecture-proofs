import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-! # Generalized binomial series and their normalized square roots over ℚ -/

namespace Conjectures.FormalBinomial
open PowerSeries

/-- The generalized binomial expansion of (1 + cX)^r. -/
noncomputable def binom (c r : ℚ) : ℚ⟦X⟧ := rescale c (binomialSeries ℚ r)

theorem binom_coeff (c r : ℚ) (n : ℕ) :
    coeff ℚ n (binom c r) = c ^ n * Ring.choose r n := by
  simp [binom, coeff_rescale, smul_eq_mul]

theorem binom_add (c r s : ℚ) :
    binom c (r + s) = binom c r * binom c s := by
  simp [binom]

private theorem binom_one (c : ℚ) : binom c 1 = 1 + C ℚ c * X := by
  have h : binomialSeries ℚ (1 : ℚ) = 1 + X := by
    ext n
    rw [binomialSeries_coeff, smul_eq_mul, mul_one, map_add, coeff_one, coeff_X,
      show (1 : ℚ) = ((1 : ℕ) : ℚ) by rfl, Ring.choose_natCast]
    rcases n with _ | _ | n <;> simp [Nat.choose]
  simp [binom, h, rescale_X]

theorem binom_zero (c : ℚ) : binom c 0 = 1 := by
  ext n
  cases n <;> simp [binom_coeff, coeff_one, Ring.choose_zero_right]

/-- Square root with constant term one. -/
noncomputable def root (c : ℚ) : ℚ⟦X⟧ := binom c (1 / 2)

theorem root_sq (c : ℚ) : root c ^ 2 = 1 + C ℚ c * X := by
  rw [root, pow_two, ← binom_add, show (1 / 2 + 1 / 2 : ℚ) = 1 by norm_num, binom_one]

theorem root_constant (c : ℚ) : constantCoeff ℚ (root c) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, root, binom_coeff, Ring.choose_zero_right]
  simp

private theorem choose_step (r : ℚ) (n : ℕ) :
    ((n : ℚ) + 1) * Ring.choose r (n + 1) = (r - n) * Ring.choose r n := by
  apply mul_left_cancel₀ (a := (n.factorial : ℚ)) (by exact_mod_cast Nat.factorial_ne_zero n)
  have h := Ring.descPochhammer_eq_factorial_smul_choose r (n + 1)
  rw [descPochhammer_succ_right, Polynomial.smeval_mul, Polynomial.smeval_sub,
    Polynomial.smeval_X, Polynomial.smeval_natCast, Ring.descPochhammer_eq_factorial_smul_choose,
    Nat.factorial_succ] at h
  simp only [pow_zero, nsmul_eq_mul, mul_one, Nat.cast_mul, Nat.cast_succ] at h
  linear_combination -h

theorem binom_step (c r : ℚ) (n : ℕ) :
    coeff ℚ (n + 1) (binom c r) = (c * (r - n) / (n + 1)) * coeff ℚ n (binom c r) := by
  simp only [binom_coeff, pow_succ]
  have h : (n : ℚ) + 1 ≠ 0 := by positivity
  field_simp
  linear_combination (c ^ n * c) * choose_step r n

theorem root_unique {c : ℚ} {t : ℚ⟦X⟧}
    (hsq : t ^ 2 = 1 + C ℚ c * X) (hc : coeff ℚ 0 t = 1) : t = root c := by
  obtain h | h := sq_eq_sq_iff_eq_or_eq_neg.mp (hsq.trans (root_sq c).symm)
  · exact h
  · rw [coeff_zero_eq_constantCoeff_apply, h, map_neg, root_constant] at hc
    norm_num at hc

end Conjectures.FormalBinomial
