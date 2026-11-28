import Conjectures.BinomialSeries
import Mathlib.RingTheory.Ideal.Quotient.Basic
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Substitution

/-!
# A rational parameter for OEIS A387084

For the unique solution of g = 1 + Xg⁵, put z = (5−4g)^(−1/2), with
constant term one. Both X and the target generating function are rational
in z. The operator 8X d/dX in this parameter has polynomial coefficients.
-/

namespace A387084
open PowerSeries Conjectures.FormalBinomial
open scoped PowerSeries
noncomputable section

private def approximant : ℕ → ℚ⟦X⟧
  | 0 => 0
  | n+1 => 1+X*(approximant n)^5

private abbrev Agree (n : ℕ) (a b : ℚ⟦X⟧) := X^n ∣ a-b
private theorem coefficients (n : ℕ) (a b : ℚ⟦X⟧) :
    Agree n a b ↔ ∀ i<n, coeff i a = coeff i b := by
  simp only [Agree,X_pow_dvd_iff,map_sub,sub_eq_zero]

private theorem improve {n : ℕ} {a b : ℚ⟦X⟧} (h : Agree n a b) :
    Agree (n+1) (1+X*a^5) (1+X*b^5) := by
  obtain ⟨q,hq⟩ := h
  refine ⟨q*(a^4+a^3*b+a^2*b^2+a*b^3+b^4), ?_⟩
  rw [pow_succ]
  linear_combination X*(a^4+a^3*b+a^2*b^2+a*b^3+b^4)*hq

private theorem consecutive (n : ℕ) : Agree n (approximant n) (approximant (n+1)) := by
  induction n with
  | zero => simp [Agree]
  | succ n h => exact improve h

/-- The normalized order-five Fuss–Catalan generating series. -/
def g : ℚ⟦X⟧ := mk fun n => coeff n (approximant (n+1))

private theorem close (n : ℕ) : Agree n (approximant n) g := by
  apply (coefficients ..).mpr
  intro i hi
  rw [g,coeff_mk]
  induction n,hi using Nat.le_induction with
  | base => rfl
  | succ n hn ih => exact (((coefficients ..).mp (consecutive n)) i hn).symm.trans ih

theorem g_equation : g = 1+X*g^5 := by
  ext n
  change coeff n (mk _) = _
  rw [coeff_mk]
  exact (coefficients ..).mp (improve (close n)) n (by omega)

theorem g_zero : constantCoeff g = 1 := by
  simpa using congrArg (constantCoeff (R := ℚ)) g_equation

private theorem hasSub : HasSubst (g-1) :=
  HasSubst.of_constantCoeff_zero' (by simp [g_zero])

private def rad : ℚ⟦X⟧ := (root (-4)).subst (g-1)

private theorem rad_sq : rad^2 = 5-4*g := by
  have h := congrArg (substAlgHom hasSub) (root_sq (-4))
  rw [map_pow,map_add,map_one,map_mul,substAlgHom_X] at h
  simp only [coe_substAlgHom] at h
  change rad^2 = 1+(C (-4)).subst (g-1)*(g-1) at h
  rw [subst_C] at h
  change rad^2 = 1+C (-4)*(g-1) at h
  simp only [map_neg,map_ofNat] at h
  linear_combination h

private theorem rad_zero : constantCoeff rad = 1 := by
  have h : constantCoeff ((root (-4)-1).subst (g-1)) = 0 :=
    constantCoeff_subst_eq_zero (by change constantCoeff (g-1) = 0; simp [g_zero]) _ (by simp [root_constant])
  rw [← coe_substAlgHom hasSub,map_sub,map_one,map_sub,map_one,sub_eq_zero] at h
  simpa only [rad,coe_substAlgHom] using h

/-- The normalized reciprocal square root 1/√(5−4g). -/
def z : ℚ⟦X⟧ := rad⁻¹

theorem z_zero : constantCoeff z = 1 := by simp [z,constantCoeff_inv,rad_zero]

private theorem square_relation : (5-4*g)*z^2=1 := by
  rw [← rad_sq,← mul_pow, z, PowerSeries.mul_inv_cancel _ (by simp [rad_zero]),one_pow]

theorem four_g : 4*g*z^2=5*z^2-1 := by linear_combination -square_relation
theorem four_g_sub : 4*(g-1)*z^2=z^2-1 := by linear_combination four_g

theorem parameter_equation : X*(5*z^2-1)^5=256*z^8*(z^2-1) := by
  rw [← four_g,← four_g_sub]
  linear_combination -(1024*z^10)*g_equation

abbrev E : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧ := (X : ℚ⟦X⟧) • derivative ℚ
abbrev D : Derivation ℚ ℚ⟦X⟧ ℚ⟦X⟧ := (8 : ℚ⟦X⟧) • E

private theorem eX : E X=X := by simp [E,Derivation.smul_apply,smul_eq_mul]

private theorem eg : E g = g*(g-1)*z^2 := by
  have hd := congrArg E g_equation
  simp only [map_add,Derivation.map_one_eq_zero,Derivation.leibniz,Derivation.leibniz_pow,
    eX,zero_add,smul_eq_mul,nsmul_eq_mul] at hd
  change E g = X*(5*(g^4*(E g)))+g^5*X at hd
  have h : (5-4*g)*E g = g*(g-1) := by
    linear_combination g*hd + (g+5*E g)*(-g_equation)
  linear_combination z^2*h - (E g)*square_relation

theorem velocity : D z = z*(5*z^4-6*z^2+1) := by
  have e4 : E 4=0 := E.map_natCast 4
  have e5 : E 5=0 := E.map_natCast 5
  have hd := congrArg E square_relation
  simp only [map_sub,Derivation.map_one_eq_zero,e4,e5,
    Derivation.leibniz,Derivation.leibniz_pow,smul_eq_mul,nsmul_eq_mul] at hd
  have h : E z = 2*(E g)*z^3 := by
    apply mul_left_cancel₀ (a := (2:ℚ⟦X⟧)) (by
      intro he
      have := congrArg (constantCoeff (R := ℚ)) he
      norm_num [map_ofNat] at this)
    linear_combination z*hd - 2*(E z)*square_relation
  change 8*E z = _
  rw [h,eg]
  calc
    _ = z*(4*g*z^2)*(4*(g-1)*z^2) := by ring
    _ = _ := by rw [four_g,four_g_sub]; ring

theorem z_ne : z ≠ 0 := by
  intro h
  have := z_zero
  simp [h] at this

#print axioms parameter_equation
#print axioms velocity
end
end A387084
