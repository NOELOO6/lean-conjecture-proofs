import Conjectures.A387084Operators
import Conjectures.IntegerPolynomialCertificate

/-! # Integer coefficient verification of the A387084 differential operators -/

namespace A387084.Certificate
open Conjectures.IntegerPolynomial
open scoped Polynomial

def q : Coeffs := [1,0,-6,0,5]
def seedCoeffs : Coeffs := [-1,0,5]
def num : Coeffs := [0,0,0,0,0,0,0,0,-256,0,256]
def den : Coeffs := pow seedCoeffs 5

theorem q_value : value q=Q := by simp [q,Q,value]; ring
theorem seed_value : value seedCoeffs=seed := by simp [seedCoeffs,seed,value]; ring
theorem num_value : value num=numerator := by simp [num,numerator,value]; ring
theorem den_value : value den=denominator := by rw [den,value_pow,seed_value]; rfl

def denseStep (w : ℕ) (p : Coeffs) : Coeffs :=
  add (mul (0::q) (deriv p)) (scale (-(w:ℤ)) (mul q p))

theorem step_value (w : ℕ) (p : Coeffs) : value (denseStep w p)=step w (value p) := by
  simp only [denseStep,value_add,value_mul,value_scale,value_deriv,value,Int.cast_zero,
    zero_add,q_value,step,Int.cast_neg,Int.cast_natCast]
  ring

end A387084.Certificate
