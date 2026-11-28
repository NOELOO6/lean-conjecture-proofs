module

public import Conjectures.StaircaseRows
public import Mathlib.Combinatorics.Enumerative.Bell

/-! # Identification with the classical Bell and Aitken triangle

The kth partial row sum is the binomial transform of a stretch of Bell
numbers. At k=0 it is the nth Bell number, and at k=n it is the next.
-/

@[expose] public section
namespace Conjectures.Superprimorial
open Finset
noncomputable section

def aitken (n k : ℕ) := ∑ i ∈ range (k+1), k.choose i * (n-i).bell

theorem aitken_left (n : ℕ) : aitken n 0=n.bell := by simp [aitken]

theorem aitken_right (n : ℕ) : aitken n n=(n+1).bell := by
  simp [aitken,Nat.bell_succ,Nat.range_succ_eq_Iic]

theorem aitken_add (n k : ℕ) : aitken (n+1) (k+1)=aitken (n+1) k+aitken n k := by
  simp only [aitken]
  have h := sum_range_succ' (fun i => k.choose i * (n+1-i).bell) (k+1)
  rw [sum_range_succ] at h
  simp only [Nat.choose_eq_zero_of_lt (Nat.lt_succ_self _),zero_mul,add_zero,
    Nat.choose_zero_right,one_mul,Nat.sub_zero,Nat.add_sub_add_right] at h
  rw [sum_range_succ']
  simp only [Nat.choose_succ_succ,add_mul,Nat.add_sub_add_right,sum_add_distrib,
    Nat.choose_zero_right,one_mul,Nat.sub_zero]
  simp only [Nat.succ_eq_add_one] at *
  omega

theorem total_aitken (n k : ℕ) (hk : k≤n) : total n k=aitken n k := by
  induction n generalizing k with
  | zero =>
    have : k=0 := by omega
    rw [this,total_origin,aitken_left,Nat.bell_zero]
  | succ n ih =>
    induction k with
    | zero =>
      rw [total_zero,row_zero,ih _ le_rfl,aitken_right,aitken_left]
    | succ k ik =>
      rw [total_succ,row_succ (by omega),ik (by omega),ih _ (by omega),aitken_add]

def triangle (n : ℕ) : ℕ → ℕ
  | 0 => n.bell
  | k+1 => aitken (n-1) k

theorem row_triangle (n k : ℕ) (hk : k≤n) : row n k=triangle n k := by
  cases k with
  | zero => rw [← total_zero,total_aitken _ _ (by omega),aitken_left]; rfl
  | succ k =>
    cases n with
    | zero => omega
    | succ n => rw [row_succ (by omega),total_aitken _ _ (by omega)]; rfl

end
end Conjectures.Superprimorial
