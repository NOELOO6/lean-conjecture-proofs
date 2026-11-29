module

public import Conjectures.FittingCounts
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.Data.Real.Basic
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Linarith

/-! # The exact invertible proportion over the field with two elements -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Finset Matrix
noncomputable section

def mass (n : ℕ) : ℝ := gl n/(2:ℝ)^(n*n)

def factor (j : ℕ) : ℝ := 1-1/(2:ℝ)^(j+1)

theorem mass_pos (n : ℕ) : 0<mass n := div_pos (by exact_mod_cast gl_pos n) (by positivity)

theorem gl_formula (n : ℕ) : gl n = ∏ i : Fin n, ((2:ℕ)^n-2^i.val) := by
  have e : Matrix.GeneralLinearGroup (Fin n) F ≃ Auto n :=
    Matrix.GeneralLinearGroup.toLin.toEquiv.trans
      (LinearMap.GeneralLinearGroup.generalLinearEquiv F (V n)).toEquiv
  rw [gl,← Nat.card_congr e,Matrix.card_GL_field,ZMod.card]

private theorem term_eq (n : ℕ) (i : Fin n) :
    (((2:ℕ)^n-2^i.val : ℕ):ℝ)/2^n = factor i.rev.val := by
  have h : (2:ℕ)^i.val ≤ 2^n := Nat.pow_le_pow_right (by decide) i.isLt.le
  rw [Nat.cast_sub h]
  push_cast
  have ei : i.val+(i.rev.val+1)=n := by simp [Fin.rev];omega
  have ep : (2:ℝ)^i.val * 2^(i.rev.val+1)=2^n := by rw [← pow_add,ei]
  unfold factor
  field_simp
  nlinarith [congrArg (fun z : ℝ => z*2^(i.rev.val+1)) ep]

theorem mass_product (n : ℕ) : mass n=∏ j∈range n,factor j := by
  have den : (∏ _ : Fin n,(2:ℝ)^n)=2^(n*n) := by simp [pow_mul]
  rw [mass,gl_formula,Nat.cast_prod,← den,← prod_div_distrib]
  simp_rw [term_eq]
  calc
    _ = ∏ i : Fin n,factor i.val := Equiv.prod_comp Fin.revPerm (fun i : Fin n => factor i.val)
    _ = _ := Fin.prod_univ_eq_prod_range _ _

theorem mass_zero : mass 0=1 := by simp [mass_product]

theorem mass_next (n : ℕ) : mass (n+1)=mass n*(1-1/(2:ℝ)^(n+1)) := by
  simp only [mass_product,prod_range_succ,factor]

def qfactorial (k : ℕ) := ∏ j∈range k,((2:ℕ)^(j+1)-1)

def ratio (k : ℕ) : ℝ := (2:ℝ)^(k.choose 2)/(qfactorial k:ℝ)

theorem qfactorial_pos (k : ℕ) : 0<qfactorial k := by
  apply prod_pos
  intro j _
  have hj : 1<(2:ℕ)^(j+1) := one_lt_pow₀ (by decide) (by omega)
  omega

theorem ratio_balances (k : ℕ) : ratio k * (2:ℝ)^k * mass k=1 := by
  induction k with
  | zero => simp [ratio,qfactorial,mass_zero]
  | succ k ih =>
    have hg : qfactorial (k+1)=qfactorial k*(2^(k+1)-1) := prod_range_succ _ _
    have hchoose : (k+1).choose 2=k.choose 2+k := by rw [Nat.choose_succ_succ,Nat.choose_one_right,add_comm]
    have hpow : 1<(2:ℕ)^(k+1) := one_lt_pow₀ (by decide) (by omega)
    have hQ : (qfactorial k:ℝ)≠0 := by exact_mod_cast (qfactorial_pos k).ne'
    have hc : ((2:ℝ)^(k+1)-1)≠0 := by exact_mod_cast (show (2:ℤ)^(k+1)-1≠0 by exact sub_ne_zero.mpr (by exact_mod_cast hpow.ne'))
    rw [ratio,hg,hchoose,pow_add,mass_next]
    push_cast [Nat.cast_sub hpow.le]
    unfold ratio at ih
    field_simp at ih ⊢
    exact ih

end
end Conjectures.BinaryNullity
