module

public import Conjectures.HannaLogIntegrality

/-! # Reversion of the logarithm of an integral series

The inverse of G−1 exists over the integers whenever G(0)=G′(0)=1.
Composing this inverse with exp(x)−1 gives the two-sided inverse of
log G. Both substitution identities and uniqueness are proved here.
-/

@[expose] public section
namespace Conjectures.HannaLog
open PowerSeries Finset Reversion
open scoped PowerSeries
noncomputable section

def IsReverse (f l : S) : Prop := constantCoeff l=0 ∧ f.subst l=X ∧ l.subst f=X

theorem reverse_unique {f a b : S} (hf : Vanish f) (ha : IsReverse f a)
    (hb : IsReverse f b) : a=b := by
  have h:=congrArg (subst b : S → S) ha.2.2
  rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' hf)
    (HasSubst.of_constantCoeff_zero' hb.1),hb.2.1,X_subst,
    subst_X (HasSubst.of_constantCoeff_zero' hb.1)] at h
  exact h

theorem logOne_eq : GrammarLog.logOne=log ℚ := by
  ext n
  simp [GrammarLog.logOne,coeff_log]

theorem exp_log_right : unitStep.subst (log ℚ)=X := by
  have h := GrammarLog.base_exp
  change (exp ℚ).subst GrammarLog.logOne=1+X at h
  rw [logOne_eq] at h
  rw [unitStep,subst_sub HasSubst.log,h,GrammarLog.subst_unit HasSubst.log]
  ring

private theorem reverse_inverse {a u : S} (ha : Vanish a) (h₁ : coeff 1 a=1) (e : subst a u=X) :
    subst u a=X := by
  have unit : IsUnit (coeff 1 a) := h₁ ▸ isUnit_one
  let v := a.substInvOfIsUnit unit
  have hvs : HasSubst v := HasSubst.substInvOfIsUnit ..
  have hl : subst v a=X := subst_substInvOfIsUnit_right _ ha _
  have eq := congrArg (subst v) e
  rw [subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' ha) hvs,hl,X_subst,subst_X hvs] at eq
  rw [eq,hl]

theorem log_exp_right : (log ℚ).subst unitStep=X :=
  reverse_inverse constantCoeff_log coeff_one_log exp_log_right

theorem lifted_vanish {f : ZS} (h : Vanish f) : Vanish (liftZ f) := by
  rw [Vanish,←coeff_zero_eq_constantCoeff_apply,liftZ,coeff_map,coeff_zero_eq_constantCoeff_apply,h]
  rfl

theorem lifted_inverse {p h : ZS} (hp : Vanish p) (hh : Vanish h)
    (e : p.subst h=X) : (liftZ p).subst (liftZ h)=X := by
  calc (liftZ p).subst (liftZ h)=liftZ (p.subst h) :=
         (PowerSeries.map_subst (h:=Int.castRingHom ℚ) (HasSubst.of_constantCoeff_zero' hh) p).symm
       _ = X := by rw [e];simp [liftZ]

theorem log_reversion {g : ZS} (hg : constantCoeff g=1) (g₁ : coeff 1 g=1) :
    ∃ l : S,IsReverse (logOf (liftZ g)) l ∧ l∈integralInputs ∧
      ∀ b : S,IsReverse (logOf (liftZ g)) b → b=l := by
  let p := g-1
  have hp : Vanish p := by simp [p,Vanish,hg]
  have hu : IsUnit (coeff 1 p) := by simpa [p,coeff_one,g₁] using (isUnit_one : IsUnit (1:ℤ))
  let h := p.substInvOfIsUnit hu
  have hh : Vanish h := constantCoeff_substInvOfIsUnit ..
  have ph := lifted_inverse hp hh (subst_substInvOfIsUnit_right p hp hu)
  have hp' := lifted_inverse hh hp (subst_substInvOfIsUnit_left p hp hu)
  let l := (liftZ h).subst unitStep
  have hl : Vanish l := (comp_constant unitStep_vanish _).trans (lifted_vanish hh)
  have hs := HasSubst.of_constantCoeff_zero' hl
  have hps := HasSubst.of_constantCoeff_zero' (lifted_vanish hp)
  have hhs := HasSubst.of_constantCoeff_zero' (lifted_vanish hh)
  have hes := HasSubst.of_constantCoeff_zero' unitStep_vanish
  have hlog : logOf (liftZ g)=(log ℚ).subst (liftZ p) := by
    rw [logOf_eq,show liftZ p=liftZ g-1 by simp [p]]
  have hv : Vanish (logOf (liftZ g)) := by
    rw [hlog]
    exact (comp_constant (lifted_vanish hp) _).trans constantCoeff_log
  have hls := HasSubst.of_constantCoeff_zero' hv
  have inv : IsReverse (logOf (liftZ g)) l := by
    refine ⟨hl,?_,?_⟩
    · rw [hlog,subst_comp_subst_apply hps hs]
      have t : (liftZ p).subst l=unitStep := by
        change (liftZ p).subst ((liftZ h).subst unitStep)=unitStep
        rw [←subst_comp_subst_apply hhs hes,ph,subst_X hes]
      rw [t,log_exp_right]
    · change PowerSeries.subst (logOf (liftZ g)) (PowerSeries.subst unitStep (liftZ h))=X
      rw [subst_comp_subst_apply hes hls]
      have t : unitStep.subst (logOf (liftZ g))=liftZ p := by
        rw [hlog,←subst_comp_subst_apply HasSubst.log hps,exp_log_right,subst_X hps]
      rw [t,hp']
  exact ⟨l,inv,integral_substitution h,fun _ hb => reverse_unique hv hb inv⟩

theorem original_substitution {g l : S} (hg : constantCoeff g=1)
    (hl : IsReverse (logOf g) l) : g.subst l=exp ℚ := by
  have hp : Vanish (g-1) := by simp [Vanish,hg]
  have hs := HasSubst.of_constantCoeff_zero' hl.1
  have h := hl.2.1
  rw [logOf_eq,subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' hp) hs] at h
  have v : Vanish ((g-1).subst l) := (comp_constant hl.1 _).trans hp
  have eq:=congrArg (fun z : S => unitStep.subst z) h
  rw [←subst_comp_subst_apply HasSubst.log (HasSubst.of_constantCoeff_zero' v),
    exp_log_right,subst_X (HasSubst.of_constantCoeff_zero' v),X_subst,
    subst_sub hs,GrammarLog.subst_unit hs] at eq
  change g.subst l-1=exp ℚ-1 at eq
  linear_combination eq

end
end Conjectures.HannaLog
