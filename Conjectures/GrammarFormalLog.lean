module

public import Conjectures.ReversionContinuity
public import Mathlib.RingTheory.PowerSeries.Exp

/-! # Exponentiating finite sums of logarithms formally over the rationals -/

@[expose] public section
namespace Conjectures.GrammarLog
open PowerSeries Finset Reversion
open scoped PowerSeries
noncomputable section
abbrev S := ℚ⟦X⟧

def formalExp (f : S) := subst f (PowerSeries.exp ℚ)
def logOne : S := mk fun n => if n=0 then 0 else (-1:ℚ)^(n+1)/(n:ℚ)
def atom (w : ℕ) : S := subst (X^w) logOne

theorem log_zero : Vanish logOne := by rw [Vanish,← coeff_zero_eq_constantCoeff_apply]; simp [logOne]
theorem atom_zero {w : ℕ} (hw : 0<w) : Vanish (atom w) :=
  (comp_constant (vanish_pow (by simp [Vanish] : Vanish (X:S)) hw) _).trans log_zero

theorem ode_unique {f g z : S} (init : constantCoeff f=constantCoeff g)
    (d₁ : derivative ℚ f=f*z) (d₂ : derivative ℚ g=g*z) : f=g := by
  ext n
  induction n using Nat.strong_induction_on with | _ n ih
  cases n with
  | zero => simpa [coeff_zero_eq_constantCoeff_apply] using init
  | succ n =>
    apply mul_right_cancel₀ (show (n:ℚ)+1≠0 by positivity)
    rw [← coeff_derivative,← coeff_derivative,d₁,d₂,coeff_mul,coeff_mul]
    apply sum_congr rfl
    rintro ⟨i,j⟩ hij
    have e:=mem_antidiagonal.mp hij
    change i+j=n at e
    rw [ih i (by omega)]

theorem exp_init {f : S} (hf : Vanish f) : constantCoeff (formalExp f)=1 :=
  (comp_constant hf _).trans constantCoeff_exp

theorem exp_deriv {f : S} (hf : Vanish f) : derivative ℚ (formalExp f)=formalExp f*derivative ℚ f := by
  rw [formalExp,derivative_subst (HasSubst.of_constantCoeff_zero' hf),derivative_exp]

theorem exp_add {f g : S} (hf : Vanish f) (hg : Vanish g) :
    formalExp (f+g)=formalExp f*formalExp g := by
  have vs : Vanish (f+g) := by simp [Vanish,hf,hg]
  apply ode_unique (z:=derivative ℚ (f+g))
  · rw [exp_init vs,map_mul,exp_init hf,exp_init hg,one_mul]
  · exact exp_deriv vs
  · rw [Derivation.leibniz,exp_deriv hf,exp_deriv hg,map_add];simp only [smul_eq_mul];ring

theorem exp_zero : formalExp 0=1 := by
  have vz : Vanish (0:S) := by simp [Vanish]
  apply ode_unique (z:=0)
  · simp [exp_init vz]
  · simpa using exp_deriv vz
  · simp

theorem log_derivative (n : ℕ) : coeff n (derivative ℚ logOne)=(-1:ℚ)^n := by
  rw [coeff_derivative,logOne,coeff_mk,if_neg (Nat.succ_ne_zero _),pow_succ _ (n+1),pow_succ _ n]
  push_cast;field_simp

theorem base_exp : formalExp logOne=1+X := by
  apply ode_unique (z:=derivative ℚ logOne)
  · rw [exp_init log_zero];simp
  · exact exp_deriv log_zero
  · rw [map_add,derivative_one,derivative_X,zero_add,add_mul,one_mul]
    ext n
    cases n with
    | zero => rw [map_add,coeff_zero_X_mul,log_derivative];norm_num
    | succ n =>
      rw [map_add,coeff_succ_X_mul,log_derivative,log_derivative,pow_succ,coeff_one,if_neg (by omega)]
      ring

theorem subst_unit {a : S} (h : HasSubst a) : subst a (1:S)=1 := by
  rw [← coe_substAlgHom (R:=ℚ) h,map_one]

theorem exp_atom {w : ℕ} (hw : 0<w) : formalExp (atom w)=1+X^w := by
  have hx:=(HasSubst.of_constantCoeff_zero' (vanish_pow (by simp [Vanish] : Vanish (X:S)) hw))
  have h:=congrArg (subst ((X:S)^w) : S → S) base_exp
  rw [formalExp,subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' log_zero) hx,
    subst_add hx,subst_unit hx,subst_X hx] at h
  exact h

theorem exp_pool {ι : Type*} (s : Finset ι) (w : ι → ℕ) (h : ∀ i∈s,0<w i) :
    formalExp (∑ i∈s,atom (w i))=∏ i∈s,(1+X^(w i)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [exp_zero]
  | insert i s hi ih =>
    have rest : ∀ j∈s,0<w j := fun j hj => h j (mem_insert_of_mem hj)
    have v : Vanish (∑ j∈s,atom (w j)) := by
      rw [Vanish,map_sum];exact sum_eq_zero fun j hj => atom_zero (rest j hj)
    rw [sum_insert hi,prod_insert hi,exp_add (atom_zero (h i (mem_insert_self ..))) v,exp_atom (h i (mem_insert_self ..)),ih rest]

end
end Conjectures.GrammarLog
