module

public import Conjectures.PathMatchings
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset

/-! # The number of matchings of each size in a path -/

@[expose] public section
namespace Conjectures.Rook.Path
open Finset
noncomputable section

def delta (j i : ℕ) : ℤ := if i=j then 1 else 0

theorem path_multiplicity (l j : ℕ) : eval l (delta j)=(Nat.choose (l-j) j:ℤ) := by
  induction l using Nat.twoStepInduction generalizing j with
  | zero =>
    rw [eval_zero]
    cases j <;> simp [delta]
  | one =>
    rw [eval_one]
    cases j with
    | zero => simp [delta]
    | succ j => cases j <;> simp [delta]
  | more l h₀ h₁ =>
    rw [eval_rec,h₁]
    cases j with
    | zero =>
      have h : shift (delta 0)=(fun _ => 0) := by funext i; simp [shift,delta]
      simp [h,eval]
    | succ j =>
      have h : shift (delta (j+1))=delta j := by funext i; simp [shift,delta]
      rw [h,h₀]
      by_cases hle : j≤l
      · rw [show l+2-(j+1)=(l-j)+1 by omega,Nat.choose_succ_succ,
          show l+1-(j+1)=l-j by omega,Nat.cast_add]
        ring
      · have hj : l+2-(j+1)<j+1 := by omega
        rw [Nat.choose_eq_zero_of_lt hj,
          Nat.choose_eq_zero_of_lt (show l-j<j by omega),
          Nat.choose_eq_zero_of_lt (show l+1-(j+1)<j+1 by omega)]
        simp

theorem eval_formula (l : ℕ) (f : ℕ → ℤ) :
    eval l f=∑ j ∈ range (l+1), (Nat.choose (l-j) j:ℤ)*f j := by
  simp_rw [← path_multiplicity]
  unfold eval
  simp_rw [Finset.sum_mul]
  rw [sum_comm]
  apply sum_congr rfl
  intro s hs
  have hb : s.card<l+1 := by
    have e := Finset.card_le_card (show s⊆range (l-1) from
      fun _ hi => mem_range.mpr ((family_iff.mp hs).1 _ hi))
    rw [Finset.card_range] at e
    omega
  simp [delta,ite_mul,mem_range,hb]

theorem odd_formula (d : ℕ) (f : ℕ → ℤ) :
    eval (2*d+1) f=∑ j ∈ range (d+1), (Nat.choose (2*d+1-j) j:ℤ)*f j := by
  rw [eval_formula]
  symm
  apply Finset.sum_subset (Finset.range_mono (by omega))
  intro j hj h
  have hi : d+1≤j := by simpa using h
  simp [Nat.choose_eq_zero_of_lt (show 2*d+1-j<j by omega)]

end
end Conjectures.Rook.Path
