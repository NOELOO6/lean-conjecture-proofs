module

public import Conjectures.KurkovAlternating
public import Mathlib.RingTheory.PowerSeries.Log
public import Mathlib.RingTheory.PowerSeries.Derivative

/-! # The logarithmic generating function on alternating binary masks

F = 1 + x + x² + 2!x³ + ⋯. The factorial convolution gives F G = K
and D = (1+x)G. Direct coefficient comparison gives
F' = F + x(1+x)K, so F times the alternating-mask series is F'.
-/

@[expose] public section
namespace Conjectures.Kurkov
open Finset PowerSeries
open scoped PowerSeries
noncomputable section
abbrev S := ℚ⟦X⟧

def F : S := mk fun n => match n with | 0 => 1 | j+1 => (j.factorial:ℚ)
def G : S := mk fun n => (g n:ℚ)
def DS : S := mk fun n => (D n:ℚ)
def LS : S := mk fun n => (lag n:ℚ)
def KS : S := mk fun n => (K n:ℚ)
def J : S := derivative ℚ F

private theorem coeff_J (n : ℕ) : coeff n J=(n+1).factorial := by
  rw [J,coeff_derivative,F,coeff_mk,Nat.factorial_succ]
  push_cast
  ring

private theorem lag_series : LS=X*G := by
  ext n
  cases n with
  | zero => simp [LS,lag,coeff_zero_eq_constantCoeff_apply]
  | succ n => simp [LS,lag,G,coeff_succ_X_mul]

private theorem D_series : DS=(1+X)*G := by
  rw [add_mul,one_mul,←lag_series]
  ext n
  cases n with
  | zero => simp [DS,G,LS,D,v,g,twos,val,b_zero,lag]
  | succ n => simp [DS,G,LS,D,v_one,lag]

private theorem factorial_shape : F=1+X+X*(X*J) := by
  ext n
  cases n with
  | zero => simp [F,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    cases n with
    | zero => simp [F,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply]
    | succ n => simp [F,coeff_succ_X_mul,coeff_J,coeff_X]

private theorem kernel : KS=DS+X*(J*LS) := by
  ext n
  cases n with
  | zero => simp [KS,DS,K,D,v,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    rw [map_add,coeff_succ_X_mul,coeff_mul,Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp only [coeff_J,KS,DS,LS,coeff_mk]
    have h := D_conv (n+1)
    have eq : (n+1-(0+1))=n := by omega
    simp only [Nat.succ_sub_succ_eq_sub] at h
    exact_mod_cast h.symm

private theorem multiply : F*G=KS := by
  rw [kernel,D_series,lag_series]
  nth_rw 1 [factorial_shape]
  ring

private theorem J_expand : J=F+X*(KS+X*KS) := by
  ext n
  rw [coeff_J]
  cases n with
  | zero => simp [F,coeff_zero_eq_constantCoeff_apply]
  | succ n =>
    cases n with
    | zero => norm_num [F,KS,K,coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply]
    | succ n =>
      simp only [map_add,coeff_succ_X_mul,F,KS,coeff_mk,K]
      push_cast
      rw [Nat.factorial_succ (n+1+1),Nat.factorial_succ (n+1),Nat.factorial_succ n]
      push_cast
      ring

theorem log_equation : F*(1+X*DS)=J := by
  rw [J_expand,←multiply,D_series]
  ring

private theorem log_inverse : (1+X)*(derivative ℚ (PowerSeries.log ℚ))=(1:S) := by
  rw [PowerSeries.deriv_log,add_mul,one_mul]
  ext n
  cases n with
  | zero => simp [coeff_zero_eq_constantCoeff_apply]
  | succ n => simp [coeff_succ_X_mul,pow_succ]

theorem log_derivative : derivative ℚ (logOf F)=1+X*DS := by
  have fc : constantCoeff F=1 := by simp [F,constantCoeff_mk]
  have hs : HasSubst (F-1) := HasSubst.of_constantCoeff_zero' (by simp [fc])
  have u := congrArg (fun P : S => P.subst (F-1)) log_inverse
  have os : (1:S).subst (F-1)=1 := by rw [←coe_substAlgHom hs,map_one]
  simp only [subst_mul hs,subst_add hs,os,subst_X hs] at u
  have v₀ : 1+(F-1)=F := by ring
  rw [v₀] at u
  have fn : F≠0 := by intro eq; rw [eq,map_zero] at fc; norm_num at fc
  apply mul_left_cancel₀ fn
  rw [log_equation,logOf_eq,derivative_subst hs]
  rw [map_sub,derivative_one,sub_zero,←mul_assoc,u,one_mul]
  rfl

theorem logarithmic_coefficient (n : ℕ) :
    (n+1:ℚ)*coeff (n+1) (logOf F)=(val ((4^n-1)/3):ℚ) := by
  have h := congrArg (coeff n) log_derivative
  rw [coeff_derivative] at h
  cases n with
  | zero => simpa [val,b_zero,coeff_zero_eq_constantCoeff_apply] using h
  | succ n => simpa [coeff_succ_X_mul,DS,D,alt_val,mul_comm] using h

end
end Conjectures.Kurkov
