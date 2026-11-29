module

public import Conjectures.HannaLogInverse

/-! # Hanna's two logarithmic-reversion conjectures (A294115)

Every normalized integral series yields an integral ordinary generating
series under Hanna's transform. For G = 1 + x G^m, the reverted logarithm
is exp((1−m)x)−exp(−mx). The transformed generating function is therefore
(1+mx)/(1+(m−1)x). The theorem covers every integer m.
-/

@[expose] public section
namespace Conjectures.HannaLog
open PowerSeries Reversion
open scoped PowerSeries
noncomputable section

/-- Cross-multiplication gives the defining identity over all integer exponents. -/
def FussEquation (m : ℤ) (g : S) : Prop :=
  (g-1)*g^(-m).toNat=X*g^m.toNat

theorem integer_shift (m : ℤ) : -(m:ℚ)+(m.toNat:ℚ)=((-m).toNat:ℚ) := by
  exact_mod_cast (show -m+(m.toNat:ℤ)=((-m).toNat:ℤ) by omega)

theorem reversed_fuss (m : ℤ) {g l : S} (hg : constantCoeff g=1)
    (he : FussEquation m g) (hl : IsReverse (logOf g) l) :
    l=phase (1-(m:ℚ))-phase (-(m:ℚ)) := by
  have hs := HasSubst.of_constantCoeff_zero' hl.1
  have e:=congrArg (subst l : S → S) he
  simp only [subst_mul hs,subst_sub hs,subst_pow hs,subst_X hs,
    GrammarLog.subst_unit hs,original_substitution hg hl] at e
  have tb : phase (-(m:ℚ))*(exp ℚ)^m.toNat=(exp ℚ)^(-m).toNat := by
    rw [exp_pow_eq_rescale_exp,exp_pow_eq_rescale_exp]
    exact (phase_add _ _).trans (congrArg phase (integer_shift m))
  have z : exp ℚ≠0 := (isUnit_exp ℚ).ne_zero
  apply mul_right_cancel₀ (pow_ne_zero m.toNat z)
  calc l*(exp ℚ)^m.toNat = (exp ℚ-1)*(exp ℚ)^(-m).toNat := e.symm
       _ = ((exp ℚ-1)*phase (-(m:ℚ)))*(exp ℚ)^m.toNat := by rw [mul_assoc,tb]
       _ = _ := by
         have h : exp ℚ*phase (-(m:ℚ))=phase (1-(m:ℚ)) := by
           simpa [phase,sub_eq_add_neg] using phase_add 1 (-(m:ℚ))
         rw [sub_mul,one_mul,h]

theorem closed_difference (m : ℚ) {l : S} (rev : l=phase (1-m)-phase (-m)) :
    transform l*linear (1-m)=linear (-m) := by
  have e : transform l*transform (phase (-m))=transform (phase (1-m)) := by
    rw [←transform_add,rev,sub_add_cancel]
  apply mul_right_cancel₀ (transform_ne (phase (-m)))
  calc (transform l*linear (1-m))*transform (phase (-m)) =
      (transform l*transform (phase (-m)))*linear (1-m) := by ring
       _ = 1 := by rw [e,transform_phase]
       _ = _ := by rw [mul_comm (linear _) _,transform_phase]

/-- Rational powers of a series with constant coefficient one. -/
def rationalPower (g : S) (m : ℚ) : S := (exp ℚ).subst (C m*logOf g)

theorem rational_fuss (m : ℚ) {g l : S} (hg : constantCoeff g=1)
    (he : g=1+X*rationalPower g m) (hl : IsReverse (logOf g) l) :
    transform l*linear (1-m)=linear (-m) := by
  have hs:=HasSubst.of_constantCoeff_zero' hl.1
  have hv : Vanish (C m*logOf g) := by simp [Vanish,constantCoeff_logOf hg]
  have pw : (rationalPower g m).subst l=phase m := by
    rw [rationalPower,subst_comp_subst_apply (HasSubst.of_constantCoeff_zero' hv) hs,
      subst_mul hs,subst_C,hl.2.1,phase,rescale_eq_subst,smul_eq_C_mul]
    rfl
  have e:=congrArg (subst l : S → S) he
  rw [original_substitution hg hl,subst_add hs,GrammarLog.subst_unit hs,subst_mul hs,subst_X hs,pw] at e
  have t : l*phase m=exp ℚ-1 := by rw [e];ring
  have inv : phase m*phase (-m)=1 := by rw [phase_add,add_neg_cancel,phase_zero]
  have shift : exp ℚ*phase (-m)=phase (1-m) := by
    simpa [phase,sub_eq_add_neg] using phase_add 1 (-m)
  apply closed_difference
  calc l = l*(phase m*phase (-m)) := by rw [inv,mul_one]
       _ = (exp ℚ-1)*phase (-m) := by rw [←mul_assoc,t]
       _ = _ := by rw [sub_mul,one_mul,shift]

/-- The integral-series conclusion includes existence and uniqueness of the
reverted logarithm. The second identity is expressed without series division. -/
theorem hanna_logarithmic_reversion :
    (∀ g : ZS,constantCoeff g=1 → coeff 1 g=1 →
      ∃ l : S,IsReverse (logOf (liftZ g)) l ∧ (∃ z : ZS,liftZ z=transform l) ∧
        ∀ b : S,IsReverse (logOf (liftZ g)) b → b=l) ∧
    (∀ (m : ℤ) (g l : S),constantCoeff g=1 → FussEquation m g →
      IsReverse (logOf g) l → transform l*linear (1-(m:ℚ))=linear (-(m:ℚ))) ∧
    (∀ (m : ℚ) (g l : S),constantCoeff g=1 → g=1+X*rationalPower g m →
      IsReverse (logOf g) l → transform l*linear (1-m)=linear (-m)) :=
  ⟨fun _ hg h₁ => log_reversion hg h₁,
   fun m _ _ hg he hl => closed_difference _ (reversed_fuss m hg he hl),
   fun m _ _ hg he hl => rational_fuss m hg he hl⟩

#print axioms hanna_logarithmic_reversion
end
end Conjectures.HannaLog
