module

public import Conjectures.ReversionContinuity
public import Mathlib.RingTheory.PowerSeries.Exp
public import Mathlib.RingTheory.Polynomial.Pochhammer
public import Mathlib.NumberTheory.Harmonic.Defs

/-! # The first two surviving coefficients of a forward difference of iterates -/
@[expose] public section
namespace Conjectures.ExpIteration
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def E : ℚ⟦X⟧ := exp ℚ-1

def U : ℚ⟦X⟧ := mk (fun j => 1/((j+1).factorial:ℚ))

theorem E_factor : E=X*U := by
  ext n
  cases n with
  | zero => simp [E,coeff_zero_eq_constantCoeff_apply,constantCoeff_exp]
  | succ n => simp [E,U,coeff_exp,coeff_succ_X_mul]

theorem E_vanish : constantCoeff E=0 := by simp [E_factor]
theorem E_sub : HasSubst E := HasSubst.of_constantCoeff_zero' E_vanish

def act : Module.End ℚ ℚ⟦X⟧ := (substAlgHom (R:=ℚ) E_sub).toLinearMap
def delta : Module.End ℚ ℚ⟦X⟧ := act-1
def diff (k : ℕ) : ℚ⟦X⟧ := (delta^k) X

theorem act_eq (v : ℚ⟦X⟧) : act v=subst E v := congrFun (coe_substAlgHom E_sub) v

theorem U_zero : constantCoeff U=1 := by rw [←coeff_zero_eq_constantCoeff_apply];norm_num [U,Nat.factorial]
theorem U_one : coeff 1 U=1/2 := by norm_num [U,Nat.factorial]
theorem U_two : coeff 2 U=1/6 := by norm_num [U,Nat.factorial]

theorem two_product (f g : ℚ⟦X⟧) :
    coeff 2 (f*g)=constantCoeff f*coeff 2 g+coeff 1 f*coeff 1 g+coeff 2 f*constantCoeff g := by
  rw [coeff_mul,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  simp [sum_range_succ,coeff_zero_eq_constantCoeff_apply,add_assoc]

theorem U_pow_one (d : ℕ) : coeff 1 (U^d)=(d:ℚ)/2 := by
  rw [coeff_one_pow,U_one,U_zero,one_pow];ring

theorem U_pow_two (d : ℕ) : coeff 2 (U^d)=(d:ℚ)/6+d*(d-1:ℚ)/8 := by
  induction d with
  | zero => norm_num
  | succ d ih =>
    rw [pow_succ,two_product,ih,U_pow_one,map_pow,U_zero,U_one,U_two,one_pow]
    push_cast;ring

theorem act_jets (v : ℚ⟦X⟧) :
    constantCoeff (act v)=constantCoeff v ∧ coeff 1 (act v)=coeff 1 v ∧
    coeff 2 (act v)=coeff 2 v+coeff 1 v/2 := by
  rw [act_eq]
  refine ⟨Conjectures.Reversion.comp_constant E_vanish v,?_,?_⟩
  · rw [Conjectures.Reversion.coeff_comp E v E_vanish]
    simp [sum_range_succ,E,coeff_exp]
  · rw [Conjectures.Reversion.coeff_comp E v E_vanish]
    simp [sum_range_succ,two_product,pow_two,E,coeff_exp,constantCoeff_exp]
    ring

theorem delta_step (d : ℕ) (v : ℚ⟦X⟧) :
    ∃ w : ℚ⟦X⟧, delta (X^d*v)=X^(d+1)*w ∧
    constantCoeff w=d/2*constantCoeff v ∧
    coeff 1 w=(d/6+d*(d-1:ℚ)/8)*constantCoeff v+(d+1)/2*coeff 1 v := by
  let z := U^d*act v-v
  obtain ⟨v0,v1,v2⟩ := act_jets v
  have z0 : constantCoeff z=0 := by simp [z,U_zero,v0]
  obtain ⟨w,hw⟩ := X_dvd_iff.mpr z0
  refine ⟨w,?_,?_,?_⟩
  · change act (X^d*v)-X^d*v=_
    rw [act_eq]
    rw [subst_mul E_sub,subst_pow E_sub,subst_X E_sub,E_factor,mul_pow,pow_succ]
    rw [show subst (X*U) v=act v by rw [←E_factor,act_eq]]
    rw [mul_assoc,←mul_sub,mul_assoc];exact congrArg (fun u => X^d*u) hw
  · have h := congrArg (coeff 1) hw
    simpa [z,coeff_one_mul,map_pow,U_zero,U_pow_one,v0,v1,
      coeff_succ_X_mul,coeff_zero_eq_constantCoeff_apply] using h.symm
  · have h := congrArg (coeff 2) hw
    rw [show coeff 2 (X*w)=coeff 1 w from coeff_succ_X_mul 1 w] at h
    rw [show coeff 2 z=coeff 2 (U^d*act v)-coeff 2 v by simp [z],two_product,map_pow,U_zero,one_pow,one_mul,U_pow_one,U_pow_two,v0,v1,v2] at h
    linarith

end
end Conjectures.ExpIteration
