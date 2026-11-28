import Mathlib.RingTheory.PowerSeries.Binomial
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
# Mathar's recurrence for OEIS A268601

All generating functions here are formal power series over the rationals.
The coefficient with index zero is the constant coefficient.
-/

namespace A268601
open PowerSeries

/-- The generalized binomial expansion of (1 + cX)^r. -/
noncomputable def binom (c r : ℚ) : ℚ⟦X⟧ := rescale c (binomialSeries ℚ r)

private theorem binom_coeff (c r : ℚ) (n : ℕ) :
    coeff ℚ n (binom c r) = c ^ n * Ring.choose r n := by
  simp [binom, coeff_rescale, smul_eq_mul]

private theorem binom_add (c r s : ℚ) :
    binom c (r + s) = binom c r * binom c s := by
  simp [binom]

private theorem binom_one (c : ℚ) : binom c 1 = 1 + C ℚ c * X := by
  have h : binomialSeries ℚ (1 : ℚ) = 1 + X := by
    ext n
    rw [binomialSeries_coeff, smul_eq_mul, mul_one, map_add, coeff_one, coeff_X,
      show (1 : ℚ) = ((1 : ℕ) : ℚ) by rfl, Ring.choose_natCast]
    rcases n with _ | _ | n <;> simp [Nat.choose]
  simp [binom, h, rescale_X]

private theorem binom_zero (c : ℚ) : binom c 0 = 1 := by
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

private theorem binom_step (c r : ℚ) (n : ℕ) :
    coeff ℚ (n + 1) (binom c r) = (c * (r - n) / (n + 1)) * coeff ℚ n (binom c r) := by
  simp only [binom_coeff, pow_succ]
  have h : (n : ℚ) + 1 ≠ 0 := by positivity
  field_simp
  linear_combination (c ^ n * c) * choose_step r n

/-- The defining ordinary generating function 1/(2√(1−4X)) − 1/(4−2√(1+4X)). -/
noncomputable def series : ℚ⟦X⟧ := (2 * root (-4))⁻¹ - (4 - 2 * root 4)⁻¹

/-- The sequence itself, with OEIS offset zero. -/
noncomputable def a (n : ℕ) : ℚ := coeff ℚ n series

private noncomputable abbrev B := binom (-4) (-(1 / 2))
private noncomputable abbrev W := root 4

private theorem cleared :
    C ℚ 6 * series - C ℚ 8 * (X * series) =
    C ℚ 3 * B - C ℚ 4 * (X * B) - C ℚ 2 - W := by
  have ht : B * root (-4) = 1 := by
    rw [root, ← binom_add, neg_add_cancel, binom_zero]
  have hu := PowerSeries.mul_inv_cancel (2 * root (-4))
    (by norm_num [map_mul, map_ofNat, root_constant] : constantCoeff ℚ (2 * root (-4)) ≠ 0)
  have hv := PowerSeries.mul_inv_cancel (4 - 2 * W)
    (by norm_num [map_sub, map_mul, map_ofNat, root_constant] : constantCoeff ℚ (4 - 2 * W) ≠ 0)
  have hw : W ^ 2 = 1 + 4 * X := by simpa using root_sq 4
  have hb : 2 * (2 * root (-4))⁻¹ = B := by
    linear_combination B * hu - (2 * (2 * root (-4))⁻¹) * ht
  have hv' : (6 - 8 * X) * (4 - 2 * W)⁻¹ = 2 + W := by
    linear_combination (2 + W) * hv + (2 * (4 - 2 * W)⁻¹) * hw
  simp only [map_ofNat, series]
  linear_combination (3 - 4 * X) * hb - hv'

private theorem coeff_X_mul_succ (F : ℚ⟦X⟧) (n : ℕ) :
    coeff ℚ (n+1) (X * F) = coeff ℚ n F := by
  exact (congrArg (coeff ℚ (n + 1)) (congrArg (· * F) (pow_one (X : ℚ⟦X⟧)).symm)).trans
    (coeff_X_pow_mul F 1 n)

private theorem a_step (n : ℕ) :
    6 * a (n + 1) - 8 * a n - 3 * coeff ℚ (n + 1) B +
      4 * coeff ℚ n B + coeff ℚ (n + 1) W = 0 := by
  have h := congrArg (coeff ℚ (n + 1)) cleared
  simp only [map_sub, coeff_C_mul, coeff_succ_C, coeff_X_mul_succ] at h
  unfold a
  linarith

private theorem b_step (n : ℕ) :
    ((n : ℚ) + 1) * coeff ℚ (n+1) B - (4*n+2) * coeff ℚ n B = 0 := by
  unfold B
  rw [binom_step]
  field_simp
  ring

private theorem w_step (n : ℕ) :
    ((n : ℚ) + 1) * coeff ℚ (n+1) W - (2-4*n) * coeff ℚ n W = 0 := by
  unfold W root
  rw [binom_step]
  field_simp
  ring

/-- R. J. Mathar's fourth-order recurrence, in the original indexing. -/
theorem recurrence (n : ℕ) (hn : 4 ≤ n) :
    3 * (n : ℚ) * (n-1) * a n
    - 8 * (n-1) * (5*n-12) * a (n-1)
    + 4 * (28*n-73) * a (n-2)
    + 160 * (2*n-5) * (2*n-7) * a (n-3)
    - 192 * (2*n-5) * (2*n-7) * a (n-4) = 0 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [Nat.add_comm 4 k]
  rw [show k+4-1 = k+3 by omega, show k+4-2 = k+2 by omega,
    show k+4-3 = k+1 by omega, show k+4-4 = k by omega]
  let z : ℚ := k
  have ha₄ := a_step (k+3)
  have ha₃ := a_step (k+2)
  have ha₂ := a_step (k+1)
  have ha₁ := a_step k
  have hb₄ := b_step (k+3)
  have hb₃ := b_step (k+2)
  have hb₂ := b_step (k+1)
  have hb₁ := b_step k
  have hw₄ := w_step (k+3)
  have hw₃ := w_step (k+2)
  have hw₂ := w_step (k+1)
  push_cast at *
  -- Eliminate the four successive coefficients using the two first-order binomial recurrences.
  linear_combination
    ((z+3)*(z+4)/2) * ha₄ - (2*(z+3)*(3*z+4)) * ha₃
    - (2*(2*z+1)*(2*z+3)) * ha₂ + (24*(2*z+1)*(2*z+3)) * ha₁
    + (3*(z+3)/2) * hb₄ - (14*z+11) * hb₃ - (8*(7*z+2)) * hb₂
    + (48*(2*z+3)) * hb₁ - ((z+3)/2) * hw₄
    + (8*z+13) * hw₃ - (12*(2*z+3)) * hw₂

private theorem root_unique {c : ℚ} {t : ℚ⟦X⟧}
    (hsq : t ^ 2 = 1 + C ℚ c * X) (hc : coeff ℚ 0 t = 1) : t = root c := by
  obtain h | h := sq_eq_sq_iff_eq_or_eq_neg.mp (hsq.trans (root_sq c).symm)
  · exact h
  · rw [coeff_zero_eq_constantCoeff_apply, h, map_neg, root_constant] at hc
    norm_num at hc

/-- The proposed LeftToSolve statement, with arbitrary series satisfying its defining equations.
Reference: https://github.com/lefttosolve2/open-math-agents/pull/17147 -/
theorem leftToSolve (T W G : ℚ⟦X⟧) (hT : T ^ 2 = 1 - 4 * X)
    (hT₀ : coeff ℚ 0 T = 1) (hW : W ^ 2 = 1 + 4 * X) (hW₀ : coeff ℚ 0 W = 1)
    (hG : G * (2 * T * (4 - 2 * W)) = (4 - 2 * W) - 2 * T)
    (_hG₀ : coeff ℚ 0 G = 0) (n : ℕ) (hn : 4 ≤ n) :
    (-3*(n : ℚ)+3*(n : ℚ)^2) * coeff ℚ n G
    + (-96+136*(n : ℚ)-40*(n : ℚ)^2) * coeff ℚ (n-1) G
    + (-292+112*(n : ℚ)) * coeff ℚ (n-2) G
    + (5600-3840*(n : ℚ)+640*(n : ℚ)^2) * coeff ℚ (n-3) G
    + (-6720+4608*(n : ℚ)-768*(n : ℚ)^2) * coeff ℚ (n-4) G = 0 := by
  have ht : T = root (-4) := root_unique (by simpa [sub_eq_add_neg] using hT) hT₀
  have hw : W = root 4 := root_unique (by simpa using hW) hW₀
  subst T
  subst W
  let u := 2 * root (-4)
  let v := 4 - 2 * root 4
  have hu : u * u⁻¹ = 1 := PowerSeries.mul_inv_cancel u (by norm_num [u, map_ofNat, root_constant])
  have hv : v * v⁻¹ = 1 := PowerSeries.mul_inv_cancel v (by norm_num [v, map_ofNat, root_constant])
  change G * (u * v) = v - u at hG
  have h : G = series := by
    change G = u⁻¹ - v⁻¹
    calc
      G = G * (u * v) * (u⁻¹ * v⁻¹) := by
        rw [show G * (u * v) * (u⁻¹ * v⁻¹) = G * (u * u⁻¹) * (v * v⁻¹) by ring, hu, hv]
        simp
      _ = u⁻¹ - v⁻¹ := by
        rw [hG]
        linear_combination u⁻¹ * hv - v⁻¹ * hu
  subst G
  have hr := recurrence n hn
  unfold a at hr
  linear_combination hr

#print axioms recurrence
#print axioms leftToSolve

end A268601
