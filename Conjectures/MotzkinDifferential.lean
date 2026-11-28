import Conjectures.BinomialSeries
import Mathlib.RingTheory.PowerSeries.Exp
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
open PowerSeries Conjectures.FormalBinomial
open scoped PowerSeries

noncomputable section

/-- The formal exponential evaluated at a series with zero constant coefficient. -/
def expSeries (H : ℚ⟦X⟧) : ℚ⟦X⟧ := (exp ℚ).subst H

private theorem exp_deriv (H : ℚ⟦X⟧) (hz : constantCoeff H = 0) :
    d⁄dX ℚ (expSeries H) = d⁄dX ℚ H * expSeries H := by
  simp only [expSeries, derivative_subst (HasSubst.of_constantCoeff_zero' hz),derivative_exp]
  exact mul_comm _ _

/-- The branch of √(1−2X−3X²) with constant coefficient one. -/
private def radical : ℚ⟦X⟧ := root (-3) * root 1

private theorem radical_sq : radical ^ 2 = 1 - 2*X - 3*X^2 := by
  rw [radical, mul_pow, root_sq, root_sq]
  norm_num [map_ofNat]
  ring

private theorem radical_zero : constantCoeff (R := ℚ) radical = 1 := by
  simp [radical, root_constant]

/-- H = X M(X) = (1−X−√(1−2X−3X²))/(2X). Shifting coefficients divides by X. -/
def exponent : ℚ⟦X⟧ := mk fun n => coeff (n+1) (C (1/2) * (1-X-radical))

private theorem exponent_eq : 2*X*exponent = 1-X-radical := by
  have shift : X * exponent = C (1/2) * (1-X-radical) := by
    ext n
    cases n with
    | zero => simp [coeff_zero_eq_constantCoeff_apply, radical_zero]
    | succ n =>
      rw [← pow_one (X : ℚ⟦X⟧), coeff_X_pow_mul]
      simp [exponent]
  have h : (2 : ℚ⟦X⟧) * C (1/2) = 1 := by
    rw [← map_ofNat (C (R := ℚ)) 2, ← map_mul]
    norm_num
  rw [mul_assoc, shift, ← mul_assoc, h, one_mul]

/-- The Motzkin generating equation in the variable H = X M. -/
theorem motzkin_equation : exponent = X * (1 + exponent + exponent^2) := by
  have h := radical_sq
  rw [show radical = 1-X-2*X*exponent by linear_combination exponent_eq] at h
  apply mul_left_cancel₀ (a := 4*(X : ℚ⟦X⟧))
    (mul_ne_zero (by
      intro hz
      have h₀ := congrArg (constantCoeff (R := ℚ)) hz
      norm_num [map_ofNat] at h₀) X_ne_zero)
  linear_combination -h

private theorem exponent_zero : constantCoeff (R := ℚ) exponent = 0 := by
  simpa using congrArg (constantCoeff (R := ℚ)) motzkin_equation

/-- The source's exponential generating function. -/
def F : ℚ⟦X⟧ := expSeries exponent

/-- EGF normalization: a(n) is n! times the coefficient of X^n. -/
def a (n : ℕ) : ℚ := n.factorial * coeff n F

abbrev E : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧ := (X : ℚ⟦X⟧) • derivative ℚ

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
def lhs (f : ℚ⟦X⟧) : ℚ⟦X⟧ :=
  (C 3 * E f - C 2 * E (E f)) +
  X * (-f + C 3 * E f + C 3 * E (E f) - C 2 * E (E (E f))) +
  X^2 * (C 9 * E f + C 14 * E (E f) + C 4 * E (E (E f))) +
  X^3 * (C 15 * E f + C 21 * E (E f) + C 6 * E (E (E f)))

theorem differential_equation : lhs F = 0 := by
  let t := exponent
  let c₀ := 3*(v t)^4*u t - 2*(v t)^2*p₂ t
  let c₁ := -(v t)^5 + 3*(v t)^4*u t + 3*(v t)^2*p₂ t - 2*p₃ t
  let c₂ := 9*(v t)^4*u t + 14*(v t)^2*p₂ t + 4*p₃ t
  let c₃ := 15*(v t)^4*u t + 21*(v t)^2*p₂ t + 6*p₃ t
  have ht : X * q t = t := motzkin_equation.symm
  have hq : q t ≠ 0 := by
    intro h
    have := congrArg (constantCoeff (R := ℚ)) h
    simp [q, t, exponent_zero] at this
  have hv : v t ≠ 0 := by
    intro h
    have := congrArg (constantCoeff (R := ℚ)) h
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


end
end A080894
