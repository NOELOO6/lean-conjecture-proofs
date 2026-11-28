import Conjectures.A268601
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# R. J. Mathar's recurrence for OEIS A080894

The sequence is defined by the exponential generating function exp(x M(x)),
where M(x) is the ordinary generating function of the Motzkin numbers.
-/

namespace A080894
open PowerSeries
open scoped PowerSeries

noncomputable section

/-- The degree-m Taylor polynomial for the exponential, evaluated at H. -/
private def taylor (H : ℚ⟦X⟧) : ℕ → ℚ⟦X⟧
  | 0 => 1
  | m + 1 => taylor H m + C ℚ (1 / ((m+1).factorial : ℚ)) * H^(m+1)

/-- Formal exp(H), computed coefficientwise from the finite Taylor sum. -/
def expSeries (H : ℚ⟦X⟧) : ℚ⟦X⟧ := mk fun n => coeff ℚ n (taylor H n)

private theorem stable (H : ℚ⟦X⟧) (hH : constantCoeff ℚ H = 0)
    {n m : ℕ} (hnm : n ≤ m) :
    coeff ℚ n (taylor H m) = coeff ℚ n (expSeries H) := by
  induction m, hnm using Nat.le_induction with
  | base => simp [expSeries]
  | succ m h ih =>
    rw [taylor, map_add, coeff_C_mul, ih]
    have hd : (X : ℚ⟦X⟧) ^ (m+1) ∣ H^(m+1) := pow_dvd_pow_of_dvd (X_dvd_iff.mpr hH) _
    rw [X_pow_dvd_iff.mp hd n (by omega), mul_zero, add_zero]

private theorem taylor_deriv (H : ℚ⟦X⟧) (m : ℕ) :
    d⁄dX ℚ (taylor H (m+1)) = (d⁄dX ℚ H) * taylor H m := by
  have step (j : ℕ) :
      d⁄dX ℚ (C ℚ (1 / ((j+1).factorial : ℚ)) * H^(j+1)) =
      d⁄dX ℚ H * (C ℚ (1 / (j.factorial : ℚ)) * H^j) := by
    simp only [Derivation.leibniz, Derivation.leibniz_pow, derivative_C, smul_zero,
      add_zero, Nat.add_sub_cancel, smul_eq_mul, nsmul_eq_mul]
    have hc : C ℚ (1 / ((j+1).factorial : ℚ)) * (j+1 : ℕ) = C ℚ (1 / (j.factorial : ℚ)) := by
      rw [← map_natCast (C ℚ) (j+1), ← map_mul]
      congr 1
      rw [Nat.factorial_succ, Nat.cast_mul]
      field_simp
    linear_combination ((d⁄dX ℚ H) * H ^ j) * hc
  induction m with
  | zero => simp [taylor, Derivation.leibniz, smul_eq_mul]
  | succ m ih =>
    change d⁄dX ℚ (taylor H (m+1) + _) = d⁄dX ℚ H * (taylor H m + _)
    rw [map_add, step, ih, mul_add]

private theorem exp_deriv (H : ℚ⟦X⟧) (hH : constantCoeff ℚ H = 0) :
    d⁄dX ℚ (expSeries H) = d⁄dX ℚ H * expSeries H := by
  ext n
  rw [coeff_derivative, ← stable H hH (le_refl (n+1)), ← coeff_derivative, taylor_deriv]
  rw [coeff_mul, coeff_mul]
  apply Finset.sum_congr rfl
  rintro ⟨i,j⟩ hij
  rw [stable H hH (Finset.antidiagonal.snd_le hij)]

/-- The branch of √(1−2X−3X²) with constant coefficient one. -/
private def radical : ℚ⟦X⟧ := A268601.root (-3) * A268601.root 1

private theorem radical_sq : radical ^ 2 = 1 - 2*X - 3*X^2 := by
  rw [radical, mul_pow, A268601.root_sq, A268601.root_sq]
  norm_num [map_ofNat]
  ring

private theorem radical_zero : constantCoeff ℚ radical = 1 := by
  simp [radical, A268601.root_constant]

/-- H = X M(X) = (1−X−√(1−2X−3X²))/(2X). Shifting coefficients divides by X. -/
def exponent : ℚ⟦X⟧ := mk fun n => coeff ℚ (n+1) (C ℚ (1/2) * (1-X-radical))

private theorem exponent_eq : 2*X*exponent = 1-X-radical := by
  have shift : X * exponent = C ℚ (1/2) * (1-X-radical) := by
    ext n
    cases n with
    | zero => simp [coeff_zero_eq_constantCoeff_apply, radical_zero]
    | succ n =>
      rw [← pow_one (X : ℚ⟦X⟧), coeff_X_pow_mul]
      simp [exponent]
  have h : (2 : ℚ⟦X⟧) * C ℚ (1/2) = 1 := by
    rw [← map_ofNat (C ℚ) 2, ← map_mul]
    norm_num
  rw [mul_assoc, shift, ← mul_assoc, h, one_mul]

/-- The Motzkin generating equation in the variable H = X M. -/
theorem motzkin_equation : exponent = X * (1 + exponent + exponent^2) := by
  have h := radical_sq
  rw [show radical = 1-X-2*X*exponent by linear_combination exponent_eq] at h
  apply mul_left_cancel₀ (a := 4*(X : ℚ⟦X⟧))
    (mul_ne_zero (by
      intro hz
      have h₀ := congrArg (constantCoeff ℚ) hz
      norm_num [map_ofNat] at h₀) X_ne_zero)
  linear_combination -h

private theorem exponent_zero : constantCoeff ℚ exponent = 0 := by
  simpa using congrArg (constantCoeff ℚ) motzkin_equation

/-- The source's exponential generating function. -/
def F : ℚ⟦X⟧ := expSeries exponent

/-- EGF normalization: a(n) is n! times the coefficient of X^n. -/
def a (n : ℕ) : ℚ := n.factorial * coeff ℚ n F

private abbrev E : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧ := (X : ℚ⟦X⟧) • derivative ℚ

private theorem E_X : E X = X := by simp [E, Derivation.smul_apply, smul_eq_mul]

private theorem euler_exp : E F = E exponent * F := by
  simp only [E, F, Derivation.smul_apply, smul_eq_mul, exp_deriv _ exponent_zero, mul_assoc]

private def q (t : ℚ⟦X⟧) := 1+t+t^2
private def v (t : ℚ⟦X⟧) := 1-t^2
private def u (t : ℚ⟦X⟧) := t*q t

private theorem velocity : v exponent * E exponent = u exponent := by
  let t := exponent
  have ht : X * q t = t := motzkin_equation.symm
  have hd := congrArg E ht
  simp only [Derivation.leibniz, q, map_add, Derivation.map_one_eq_zero,
    Derivation.leibniz_pow, E_X, smul_eq_mul, nsmul_eq_mul] at hd
  norm_num at hd
  change X * (E t + 2 * (t * E t)) + (1+t+t^2) * X = E t at hd
  change v t * E t = u t
  unfold v u
  unfold q at *
  linear_combination -(1+t+t^2)*hd + ((1+2*t)*E t + 1+t+t^2)*ht

private def du (t : ℚ⟦X⟧) := 1+2*t+3*t^2
private def r (t : ℚ⟦X⟧) := t^5 + 2*t^4 - 5*t^2 - 3*t - 1
private def p₂ (t : ℚ⟦X⟧) := -(u t * r t)
private def dp₂ (t : ℚ⟦X⟧) := -(du t * r t + u t * (5*t^4+8*t^3-10*t-3))
private def p₃ (t : ℚ⟦X⟧) :=
  u t * (t^10+5*t^9+5*t^8-14*t^7-29*t^6-8*t^5+46*t^4+56*t^3+36*t^2+9*t+1)

private theorem deriv_u (D : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧) (t : ℚ⟦X⟧) :
    D (u t) = du t * D t := by
  simp [u, q, du, Derivation.leibniz, smul_eq_mul, nsmul_eq_mul]
  ring

private theorem deriv_p₂ (D : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧) (t : ℚ⟦X⟧) :
    D (p₂ t) = dp₂ t * D t := by
  have hc (m : ℕ) : D (m : ℚ⟦X⟧) = 0 := D.map_natCast m
  have h₂ : D 2 = 0 := hc 2
  have h₃ : D 3 = 0 := hc 3
  have h₅ : D 5 = 0 := hc 5
  simp [p₂, dp₂, r, deriv_u, Derivation.leibniz, smul_eq_mul, nsmul_eq_mul,
    h₂, h₃, h₅]
  ring

/-- Differentiate V^(k+1)Y = P F with the Euler derivation.
Here V = 1−t², V E(t) = U, and E(F) = E(t)F. -/
private theorem lift_deriv (D : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧) (k : ℕ)
    (t f y p dp : ℚ⟦X⟧) (ht : v t * D t = u t) (hf : D f = D t * f)
    (hy : v t^(k+1) * y = p * f) (hp : D p = dp * D t) :
    v t^(k+3) * D y =
      (u t * (v t*(dp+p) + 2*((k:ℚ⟦X⟧)+1)*t*p)) * f := by
  have hv : D (v t) = -(2*t*D t) := by
    simp [v, smul_eq_mul, nsmul_eq_mul, mul_assoc]
  calc
    _ = v t^2 * D (v t^(k+1) * y) -
        ((k:ℚ⟦X⟧)+1)*v t*D (v t)*(v t^(k+1)*y) := by
      simp only [Derivation.leibniz, Derivation.leibniz_pow, smul_eq_mul,
        nsmul_eq_mul, Nat.add_sub_cancel, Nat.cast_add, Nat.cast_one]
      simp only [pow_succ (v t) k, pow_add (v t) k 3]
      ring
    _ = (v t * D t) * (v t*(dp+p) + 2*((k:ℚ⟦X⟧)+1)*t*p) * f := by
      rw [hy, Derivation.leibniz, hf, hp, hv]
      simp only [smul_eq_mul]
      ring
    _ = _ := by rw [ht]

private theorem euler_powers :
    (v exponent * E F = u exponent * F) ∧
    (v exponent^3 * E (E F) = p₂ exponent * F) ∧
    (v exponent^5 * E (E (E F)) = p₃ exponent * F) := by
  let t := exponent
  have h₁ : v t * E F = u t * F := by
    rw [euler_exp, ← mul_assoc, velocity]
  have h₂ := lift_deriv E 0 t F (E F) (u t) (du t) velocity euler_exp (by simpa using h₁) (deriv_u E t)
  have g₂ : v t^3 * E (E F) = p₂ t * F := by
    rw [h₂]
    simp only [p₂, r, u, du, q, v, Nat.cast_zero]
    ring
  have h₃ := lift_deriv E 2 t F (E (E F)) (p₂ t) (dp₂ t) velocity euler_exp g₂ (deriv_p₂ E t)
  refine ⟨h₁, g₂, ?_⟩
  change v t^5 * E (E (E F)) = p₃ t * F
  rw [h₃]
  simp only [p₃, p₂, dp₂, r, u, du, q, v, Nat.cast_ofNat]
  ring

/-- The differential equation, grouped by powers of X for coefficient extraction. -/
private def lhs (f : ℚ⟦X⟧) : ℚ⟦X⟧ :=
  (C ℚ 3 * E f - C ℚ 2 * E (E f)) +
  X * (-f + C ℚ 3 * E f + C ℚ 3 * E (E f) - C ℚ 2 * E (E (E f))) +
  X^2 * (C ℚ 9 * E f + C ℚ 14 * E (E f) + C ℚ 4 * E (E (E f))) +
  X^3 * (C ℚ 15 * E f + C ℚ 21 * E (E f) + C ℚ 6 * E (E (E f)))

private theorem differential_equation : lhs F = 0 := by
  let t := exponent
  let c₀ := 3*(v t)^4*u t - 2*(v t)^2*p₂ t
  let c₁ := -(v t)^5 + 3*(v t)^4*u t + 3*(v t)^2*p₂ t - 2*p₃ t
  let c₂ := 9*(v t)^4*u t + 14*(v t)^2*p₂ t + 4*p₃ t
  let c₃ := 15*(v t)^4*u t + 21*(v t)^2*p₂ t + 6*p₃ t
  have ht : X * q t = t := motzkin_equation.symm
  have hq : q t ≠ 0 := by
    intro h
    have := congrArg (constantCoeff ℚ) h
    simp [q, t, exponent_zero] at this
  have hv : v t ≠ 0 := by
    intro h
    have := congrArg (constantCoeff ℚ) h
    simp [v, t, exponent_zero] at this
  have cert : c₀ + X*c₁ + X^2*c₂ + X^3*c₃ = 0 := by
    apply mul_left_cancel₀ (pow_ne_zero 3 hq)
    rw [mul_zero]
    calc
      _ = (q t)^3*c₀ + (X*q t)*(q t)^2*c₁ + (X*q t)^2*q t*c₂ + (X*q t)^3*c₃ := by ring
      _ = 0 := by
        rw [ht]
        dsimp only [c₀,c₁,c₂,c₃,p₃,p₂,r,u,v,q]
        ring
  obtain ⟨h₁,h₂,h₃⟩ := euler_powers
  change v t * E F = u t * F at h₁
  change v t^3 * E (E F) = p₂ t * F at h₂
  change v t^5 * E (E (E F)) = p₃ t * F at h₃
  apply mul_left_cancel₀ (pow_ne_zero 5 hv)
  rw [mul_zero]
  calc
    _ = (c₀ + X*c₁ + X^2*c₂ + X^3*c₃) * F := by
      simp only [lhs, c₀, c₁, c₂, c₃, map_ofNat]
      linear_combination
        ((15*X^3+9*X^2+3*X+3)*(v t)^4) * h₁ +
        ((21*X^3+14*X^2+3*X-2)*(v t)^2) * h₂ +
        (6*X^3+4*X^2-2*X) * h₃
    _ = 0 := by rw [cert, zero_mul]

private theorem coeff_euler (n : ℕ) (f : ℚ⟦X⟧) :
    coeff ℚ n (E f) = n * coeff ℚ n f := by
  change coeff ℚ n (X * (d⁄dX ℚ f)) = _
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
  have h := congrArg (coeff ℚ (k+3)) differential_equation
  have shift₁ (f : ℚ⟦X⟧) : coeff ℚ (k+3) (X*f) = coeff ℚ (k+2) f := by
    simpa only [pow_one] using coeff_X_pow_mul f 1 (k+2)
  have shift₂ (f : ℚ⟦X⟧) : coeff ℚ (k+3) (X^2*f) = coeff ℚ (k+1) f :=
    coeff_X_pow_mul f 2 (k+1)
  have shift₃ (f : ℚ⟦X⟧) : coeff ℚ (k+3) (X^3*f) = coeff ℚ k f := coeff_X_pow_mul f 3 k
  simp only [lhs, map_add, map_sub, map_neg, shift₁, shift₂, shift₃, coeff_C_mul,
    coeff_euler, map_zero] at h
  simp only [a, Nat.factorial_succ, Nat.cast_mul, Nat.cast_succ, Nat.cast_add,
    Nat.cast_ofNat] at h ⊢
  linear_combination (((k:ℚ)+2)*(k+1)*(k.factorial:ℚ)) * h

#print axioms recurrence

end
end A080894
