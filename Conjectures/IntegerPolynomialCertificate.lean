import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Data.Rat.Cast.Defs
import Mathlib.Tactic.Ring

/-!
# Checking polynomial identities by integer coefficient arithmetic

These coefficient lists are in ascending order. Trailing zeros are allowed.
The interpretation lemmas transfer calculations on lists to ℚ[X]. A final
zero check reduces inside Lean's kernel.
-/

namespace Conjectures.IntegerPolynomial
open scoped Polynomial
abbrev Coeffs := List ℤ
abbrev Poly := Polynomial ℚ
private noncomputable abbrev T : Poly := Polynomial.X

noncomputable def value : Coeffs → Poly
  | [] => 0
  | c::cs => (c:Poly)+T*value cs

def add : Coeffs → Coeffs → Coeffs
  | [],b => b
  | a,[] => a
  | a::as,b::bs => (a+b)::add as bs

def scale (c : ℤ) (a : Coeffs) : Coeffs := a.map (c*·)

def mul : Coeffs → Coeffs → Coeffs
  | [],_ => []
  | a::as,b => add (scale a b) (0::mul as b)

def pow (a : Coeffs) : ℕ → Coeffs
  | 0 => [1]
  | n+1 => mul a (pow a n)

def weight (k : ℕ) : Coeffs → Coeffs
  | [] => []
  | a::as => (k*a)::weight (k+1) as

def deriv (a : Coeffs) : Coeffs := weight 1 a.tail

theorem value_add (a b : Coeffs) : value (add a b) = value a + value b := by
  induction a generalizing b with
  | nil => simp [add,value]
  | cons c cs ih =>
    cases b with
    | nil => simp [add,value]
    | cons d ds => simp only [add,value,Int.cast_add,ih]; ring

theorem value_scale (c : ℤ) (a : Coeffs) : value (scale c a) = c*value a := by
  induction a with
  | nil => simp [scale,value]
  | cons d ds ih =>
    change (↑(c*d):Poly)+T*value (scale c ds) = c*((d:Poly)+T*value ds)
    rw [ih,Int.cast_mul]; ring

theorem value_mul (a b : Coeffs) : value (mul a b) = value a * value b := by
  induction a with
  | nil => simp [mul,value]
  | cons c cs ih =>
    simp only [mul,value_add,value_scale,value,Int.cast_zero,zero_add,ih]
    ring

theorem value_pow (a : Coeffs) (n : ℕ) : value (pow a n) = (value a)^n := by
  induction n with
  | zero => simp [pow,value]
  | succ n ih => rw [pow,value_mul,ih,pow_succ']

private theorem value_weight (k : ℕ) (a : Coeffs) :
    value (weight k a) = (k:Poly)*value a + T*(value a).derivative := by
  induction a generalizing k with
  | nil => simp [weight,value]
  | cons c cs ih =>
    simp only [weight,value,Int.cast_mul,Int.cast_natCast,ih,Nat.cast_succ,
      map_add,Polynomial.derivative_intCast,Polynomial.derivative_mul,Polynomial.derivative_X]
    ring

theorem value_deriv (a : Coeffs) : value (deriv a) = (value a).derivative := by
  cases a with
  | nil => simp [deriv,weight,value]
  | cons c cs =>
    simp [deriv,value_weight,value,Polynomial.derivative_mul]

theorem value_zero {a : Coeffs} (h : a.all (· == 0) = true) : value a = 0 := by
  induction a with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.all_cons,Bool.and_eq_true,beq_iff_eq] at h
    simp [value,h.1,ih h.2]

def equal : Coeffs → Coeffs → Bool
  | [],bs => bs.all (· == 0)
  | as,[] => as.all (· == 0)
  | a::as,b::bs => (a==b) && equal as bs

theorem value_eq {as bs : Coeffs} (h : equal as bs = true) : value as = value bs := by
  induction as generalizing bs with
  | nil => exact (value_zero h).symm
  | cons a as ih =>
    cases bs with
    | nil => exact value_zero h
    | cons b bs =>
      simp only [equal,Bool.and_eq_true,beq_iff_eq] at h
      simp only [value,h.1,ih h.2]

end Conjectures.IntegerPolynomial
