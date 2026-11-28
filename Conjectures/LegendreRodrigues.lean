module

public import Conjectures.LegendreRational

/-! # Ordinary Legendre polynomials from the shifted normalization

Mathlib's shifted polynomial has generating argument (1-t)/2.
Composing with this affine map gives the ordinary Legendre polynomial,
as checked by Rodrigues' defining formula.
-/

@[expose] public section
namespace Conjectures.LegendreDiagonal
open Polynomial Finset
noncomputable section

def affine : ℚ[X] := C (1/2:ℚ)*(1-X)
def shifted (m : ℕ) := (shiftedLegendre m).map (Int.castRingHom ℚ)
def legendre (m : ℕ) : ℚ[X] := (shifted m).comp affine

theorem iter_affine (p : ℚ[X]) (k : ℕ) :
    derivative^[k] (p.comp affine)=C ((-1/2:ℚ)^k)*(derivative^[k] p).comp affine := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply',ih,derivative_C_mul,derivative_comp,Function.iterate_succ_apply']
    have h : derivative affine=C (-1/2:ℚ) := by simp [affine,neg_div,div_eq_mul_inv]
    rw [h,pow_succ,map_mul,mul_assoc]

theorem shifted_rodrigues (m : ℕ) :
    derivative^[m] ((X:ℚ[X])^m*(1-X)^m)=(m.factorial:ℚ[X])*shifted m := by
  have h := congrArg (fun p : ℤ[X] => p.map (Int.castRingHom ℚ)) (factorial_mul_shiftedLegendre_eq m)
  simpa [←iterate_derivative_map,shifted] using h.symm

theorem rodrigues (m : ℕ) :
    derivative^[m] (((X:ℚ[X])^2-1)^m)=C ((2:ℚ)^m*(m.factorial:ℚ))*legendre m := by
  have e : (X:ℚ[X])^2-1=C (-4:ℚ)*(affine*(1-affine)) := by
    unfold affine
    have half : 2*C (1/2:ℚ)=(1:ℚ[X]) := by
      change C (2:ℚ)*C (1/2:ℚ)=C 1
      rw [←map_mul]
      norm_num
    rw [show C (-4:ℚ)=(-4:ℚ[X]) by simp only [map_neg,map_ofNat]]
    linear_combination -(X-1)*(2*C (1/2:ℚ)*X-2*C (1/2:ℚ)+X+1)*half
  rw [e,mul_pow,←map_pow,iterate_derivative_C_mul]
  have a : (affine*(1-affine))^m=((X:ℚ[X])^m*(1-X)^m).comp affine := by simp [mul_pow]
  rw [a,iter_affine,shifted_rodrigues,mul_comp]
  simp only [natCast_comp,legendre]
  have c : (-4:ℚ)^m*(-1/2:ℚ)^m=2^m := by rw [←mul_pow]; norm_num
  rw [←mul_assoc,←map_mul,c,map_mul]
  simp only [map_natCast]
  ring

end
end Conjectures.LegendreDiagonal
