module

public import Conjectures.GrammarFormalLog
public import Mathlib.RingTheory.PowerSeries.Log

/-! # Hanna's exponential transform and exponential inputs

Multiplying coefficient n by (n−1)! converts an exponential generating
series into the logarithm of the required ordinary series. Addition of
inputs becomes multiplication. An input exp(jx) gives the reciprocal
linear factor 1/(1−jx).
-/

@[expose] public section
namespace Conjectures.HannaLog
open PowerSeries Finset Reversion
open scoped PowerSeries
noncomputable section
abbrev S := ℚ⟦X⟧
abbrev ZS := ℤ⟦X⟧
def weight (f : S) : S := mk fun n => if n=0 then 0 else ((n-1).factorial:ℚ)*coeff n f
def transform (f : S) : S := (exp ℚ).subst (weight f)
def phase (j : ℚ) := rescale j (exp ℚ)
def linear (j : ℚ) : S := 1-C j*X

theorem weight_zero_constant (f : S) : Vanish (weight f) := by
  rw [Vanish,←coeff_zero_eq_constantCoeff_apply,weight,coeff_mk,if_pos rfl]

theorem weight_add (f g : S) : weight (f+g)=weight f+weight g := by
  ext n
  simp only [weight,coeff_mk,map_add]
  split_ifs <;> ring

theorem transform_add (f g : S) : transform (f+g)=transform f*transform g := by
  unfold transform
  rw [weight_add]
  exact GrammarLog.exp_add (weight_zero_constant f) (weight_zero_constant g)

theorem transform_zero : transform 0=1 := by
  have h : weight 0=0 := by ext n; simp [weight]
  unfold transform
  rw [h]
  exact GrammarLog.exp_zero

theorem transform_initial (f : S) : constantCoeff (transform f)=1 :=
  GrammarLog.exp_init (weight_zero_constant f)

theorem transform_neg (f : S) : transform f*transform (-f)=1 := by
  rw [←transform_add,add_neg_cancel,transform_zero]

theorem phase_weight (j : ℚ) : weight (phase j)= -rescale (-j) GrammarLog.logOne := by
  ext n
  cases n with
  | zero =>
    rw [weight,coeff_mk,if_pos rfl,map_neg,coeff_rescale,GrammarLog.logOne,coeff_mk,if_pos rfl]
    simp
  | succ n =>
    simp only [weight,phase,coeff_mk,if_neg (Nat.succ_ne_zero _),Nat.add_one_sub_one,
      map_neg,coeff_rescale,coeff_exp,Algebra.algebraMap_self,RingHom.id_apply,GrammarLog.logOne]
    have sign : (-j)^(n+1)*(-1:ℚ)^(n+1+1)= -j^(n+1) := by
      rw [pow_succ (-1:ℚ) (n+1),←mul_assoc,←mul_pow]
      simp
    rw [←mul_div_assoc ((-j)^(n+1)) ((-1:ℚ)^(n+1+1)) _,sign,neg_div,neg_neg,Nat.factorial_succ]
    push_cast
    have h : (n.factorial:ℚ)≠0 := by positivity
    have hn : (n:ℚ)+1≠0 := by positivity
    field_simp <;> ring

theorem exp_scaled_log (a : ℚ) :
    GrammarLog.formalExp (rescale a GrammarLog.logOne)=1+C a*X := by
  have h := congrArg (rescale a) GrammarLog.base_exp
  rw [map_add,map_one,rescale_X] at h
  rw [rescale_eq_subst,GrammarLog.formalExp,subst_comp_subst_apply
    (HasSubst.of_constantCoeff_zero' GrammarLog.log_zero)] at h
  · simpa only [rescale_eq_subst,GrammarLog.formalExp] using h
  · apply HasSubst.of_constantCoeff_zero'
    simp

theorem transform_phase (j : ℚ) : transform (phase j)*linear j=1 := by
  have hz : Vanish (rescale (-j) GrammarLog.logOne) := by
    rw [Vanish,←coeff_zero_eq_constantCoeff_apply,coeff_rescale]
    simp [GrammarLog.logOne]
  have hn : Vanish (-rescale (-j) GrammarLog.logOne) := by simpa only [Vanish,map_neg,hz,neg_zero]
  unfold transform linear
  rw [phase_weight]
  change GrammarLog.formalExp _ * _=1
  rw [show (1-C j*X:S)=1+C (-j)*X by rw [map_neg];ring,← exp_scaled_log,← GrammarLog.exp_add hn hz,
    neg_add_cancel,GrammarLog.exp_zero]

theorem phase_add (a b : ℚ) : phase a*phase b=phase (a+b) :=
  exp_mul_exp_eq_exp_add a b

theorem phase_zero : phase 0=1 := by
  ext n
  cases n <;> simp [phase,coeff_rescale,coeff_one]

end
end Conjectures.HannaLog
