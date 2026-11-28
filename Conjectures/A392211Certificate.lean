import Conjectures.A392211Operators
import Conjectures.IntegerPolynomialCertificate

/-! # Polynomial arithmetic used to check the certificate for A392211 -/

namespace A392211.Certificate
open Conjectures.IntegerPolynomial
open scoped Polynomial

def dn : Coeffs := [1,0,1]
def vn : Coeffs := [1,0,-15,0,4]
def rn : Coeffs := [0,1,0,-4]
def fn : Coeffs := [0,1,1]

theorem dd_value : value dn=pd := by simp [dn,pd,value]; ring
theorem vv_value : value vn=pv := by simp [vn,pv,value]; ring
theorem rr_value : value rn=pr := by simp [rn,pr,value]; ring
theorem ff_value : value fn=pF := by simp [fn,pF,value]; ring

def denseStep (b : ℕ) (p : Coeffs) : Coeffs :=
  mul rn (add (mul (mul (deriv p) dn) vn)
    (add (scale (-1) (mul (mul p (deriv dn)) vn))
      (scale (-(b:ℤ)) (mul (mul p dn) (deriv vn)))))

theorem step_value (b : ℕ) (p : Coeffs) : value (denseStep b p)=step b (value p) := by
  simp only [denseStep,value_add,value_mul,value_scale,value_deriv,dd_value,vv_value,
    rr_value,step,Int.cast_neg,Int.cast_one,Int.cast_natCast]
  ring

end A392211.Certificate
