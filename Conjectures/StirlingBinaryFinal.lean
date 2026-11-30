import Conjectures.StirlingBinaryGenerating

/-! # The two exponential generating functions in MathOverflow 474865 -/

namespace Conjectures.StirlingBinary
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

lemma jet_pair (c : ℤ) : derivative ℚ (jet (-c))*derivative ℚ (jet c)=1 := by
  rw [jet_deriv_exp,jet_deriv_exp,exp_mul_exp_eq_exp_add]
  simp

lemma jet_opposite (c : ℤ) : jet (-c)*derivative ℚ (jet c)=jet c := by
  by_cases h : c=0
  · subst c; simp [jet_deriv]
  apply mul_left_cancel₀ (show (C (c:ℚ):PS)≠0 by
    have hq : (c:ℚ)≠0 := by exact_mod_cast h
    intro hz
    apply hq
    have z := congrArg (PowerSeries.constantCoeff (R:=ℚ)) hz
    simpa only [constantCoeff_C,map_zero] using z)
  have hp := jet_pair c
  rw [jet_deriv (-c)] at hp
  push_cast at hp
  rw [map_neg] at hp
  linear_combination (jet_deriv c) - hp

lemma ode_unique {f g z : PS} (init : constantCoeff f=constantCoeff g)
    (d₁ : derivative ℚ f=f*z) (d₂ : derivative ℚ g=g*z) : f=g := by
  ext n
  induction n using Nat.strong_induction_on with | _ n ih
  cases n with
  | zero => simpa [coeff_zero_eq_constantCoeff_apply] using init
  | succ n =>
    apply mul_right_cancel₀ (show (n:ℚ)+1≠0 by positivity)
    rw [←coeff_derivative,←coeff_derivative,d₁,d₂,coeff_mul,coeff_mul]
    apply sum_congr rfl
    rintro ⟨i,j⟩ hij
    have e := mem_antidiagonal.mp hij
    change i+j=n at e
    rw [ih i (by omega)]

theorem generating_deriv (q : ℕ) :
    (1-jet ((q:ℤ)-1))*derivative ℚ (generating q)=generating q := by
  let c : ℤ := 1-(q:ℤ)
  have hm := congrArg (substAlgHom (R:=ℚ) (S:=ℚ) (jet_hasSubst c)) (moment_ode q)
  simp only [map_mul,map_sub,map_one,coe_substAlgHom,subst_C,subst_X (jet_hasSubst c)] at hm
  change (1-C (q:ℚ)*jet c)*((derivative ℚ (momentSeries q)).subst (jet c))=generating q at hm
  have hc : (c:ℚ)=1-(q:ℚ) := by simp [c]
  have hg : derivative ℚ (generating q)=
      (derivative ℚ (momentSeries q)).subst (jet c)*derivative ℚ (jet c) :=
    derivative_subst (jet_hasSubst c)
  rw [hg,←hm,show (q:ℤ)-1= -c by dsimp [c]; ring]
  have hj := jet_deriv c
  rw [hc,map_sub,map_one] at hj
  linear_combination
    ((derivative ℚ (momentSeries q)).subst (jet c)) * (hj - jet_opposite c)

theorem general (q : ℕ) {b : ℕ → ℤ} (hb : satisfiesRecurrence q b) :
    partialSumEGF b=(exp ℚ).subst (exponent q) := by
  rw [partial_eq q hb]
  have hz : constantCoeff (exponent q)=0 := rfl
  apply ode_unique (z:=derivative ℚ (exponent q))
  · rw [generating,subst_const (jet_zero _) _,subst_const hz _,constantCoeff_exp]
    norm_num [momentSeries,initial,constantCoeff_mk]
  · have h := generating_deriv q
    have e := exponent_inverse q
    linear_combination derivative ℚ (exponent q)*h - derivative ℚ (generating q)*e
  · rw [derivative_subst (HasSubst.of_constantCoeff_zero' hz),derivative_exp]

lemma moment_square : (1-2*X)*(momentSeries 2)^2=1 := by
  apply ode_unique (z:=0)
  · norm_num [momentSeries,initial,constantCoeff_mk]
  · have h := moment_ode 2
    norm_num [map_ofNat] at h
    simp only [Derivation.leibniz,map_sub,derivative_X,Derivation.map_one_eq_zero,
      derivative_pow,smul_eq_mul,Nat.cast_ofNat,Nat.reduceSub,pow_one,mul_zero]
    have htwo : derivative ℚ (2:PS)=0 := (derivative ℚ).map_natCast 2
    rw [htwo]
    norm_num [map_ofNat]
    linear_combination 2*momentSeries 2*h
  · simp

theorem square {b : ℕ → ℤ} (hb : satisfiesRecurrence 2 b) :
    partialSumEGF b^2*(2-exp ℚ)=exp ℚ := by
  rw [partial_eq 2 hb]
  have hs := congrArg (substAlgHom (R:=ℚ) (S:=ℚ) (jet_hasSubst (-1))) moment_square
  simp only [map_mul,map_sub,map_one,map_ofNat,map_pow,coe_substAlgHom,subst_X (jet_hasSubst _)] at hs
  change (1-2*jet (-1))*(generating 2)^2=1 at hs
  have he := jet_pair 1
  rw [jet_deriv (-1),jet_deriv_exp 1] at he
  norm_num at he
  linear_combination (exp ℚ)*hs - 2*(generating 2)^2*he

/-- Both the square-root EGF and the positive-parameter exponential formula. -/
theorem solution :
    (∀ b, satisfiesRecurrence 2 b → partialSumEGF b ^ 2 * (2-exp ℚ)=exp ℚ) ∧
    ∀ q : ℕ, 0<q → (∃ b, satisfiesRecurrence q b) ∧
      ∀ b, satisfiesRecurrence q b → partialSumEGF b=(exp ℚ).subst (exponent q) :=
  ⟨fun _ hb => square hb, fun q _ => ⟨⟨sequence q,obeys q⟩, fun _ hb => general q hb⟩⟩

#print axioms solution
end
end Conjectures.StirlingBinary
