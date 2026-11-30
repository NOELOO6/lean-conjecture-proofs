import Mathlib

/-! Centering an odd power at two neighboring points gives an odd monic polynomial after averaging. -/
namespace Conjectures.SymplecticWalk
open Finset Polynomial
noncomputable section

def binCoeff (j r : ℕ) (a : ℚ) : ℚ :=
  ((2*j+1).choose (2*r+1) : ℚ) * a^(2*(j-r))

def centerPoly (j : ℕ) (a : ℚ) : Polynomial ℚ :=
  ∑ r ∈ range (j+1), C (binCoeff j r a) * X^r

lemma binCoeff_top (j : ℕ) (a : ℚ) : binCoeff j j a = 1 := by simp [binCoeff]

lemma poly_coeff (j r : ℕ) (a : ℚ) :
    (centerPoly j a).coeff r = if r ≤ j then binCoeff j r a else 0 := by
  unfold centerPoly
  simp only [finsetSum_coeff,coeff_C_mul,coeff_X_pow,mul_ite,mul_one,mul_zero]
  simp

lemma poly_degree (j : ℕ) (a : ℚ) : (centerPoly j a).natDegree = j := by
  apply le_antisymm
  · apply natDegree_le_iff_coeff_eq_zero.mpr
    intro r hr
    simp [poly_coeff,not_le.mpr hr]
  · apply le_natDegree_of_ne_zero
    simp [poly_coeff,binCoeff_top]

lemma poly_monic (j : ℕ) (a : ℚ) : (centerPoly j a).Monic := by
  unfold Monic leadingCoeff
  simp [poly_degree,poly_coeff,binCoeff_top]

lemma split_pairs (f : ℕ → ℚ) (d : ℕ) :
    ∑ i ∈ range (2*d), f i = ∑ j ∈ range d, (f (2*j)+f (2*j+1)) := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [show 2*(d+1)=2*d+1+1 by omega,sum_range_succ,sum_range_succ,ih,sum_range_succ (f:=fun j => f (2*j)+f (2*j+1))]
    ring

lemma centered_power (v a : ℚ) (j : ℕ) :
    (v-a)^(2*j+1)+(v+a)^(2*j+1) = 2*v*(centerPoly j a).eval (v^2) := by
  rw [sub_eq_add_neg,add_pow,add_pow,← Finset.sum_add_distrib]
  rw [show 2*j+1+1 = 2*(j+1) by omega,split_pairs]
  simp only [centerPoly,eval_finsetSum,eval_mul,eval_C,eval_pow,eval_X,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro r hr
  have h : r ≤ j := by simpa using hr
  have e0 : 2*j+1-2*r = 2*(j-r)+1 := by omega
  have e1 : 2*j+1-(2*r+1) = 2*(j-r) := by omega
  simp only [e0,e1,pow_add,pow_one,pow_mul,neg_sq,binCoeff]
  ring

end
end Conjectures.SymplecticWalk
