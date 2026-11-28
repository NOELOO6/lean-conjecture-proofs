import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
import Mathlib.Tactic.Ring

/-! # The skew-alternating row statistic on integer partitions

Represent a partition by its Ferrers column heights. The ith row length
is the number of columns higher than i, with row indices starting at zero.
The positive signs in the skew-alternating sum occur in rows 0,3,4,7,8,...
-/

namespace Conjectures.SkewPartition
open Finset

def positive (i : ℕ) : Bool := i%4==0 || i%4==3

def rowLen {n : ℕ} (p : n.Partition) (i : ℕ) := p.parts.countP (i<·)

def skew {n : ℕ} (p : n.Partition) : ℤ :=
  ∑ i ∈ range n, if positive i then (rowLen p i : ℤ) else -(rowLen p i : ℤ)

/-- Number of positive rows in a column of height h. -/
def weight (h : ℕ) := 2*(h/4) + if h%4=0 then 0 else 1

def flip (h : ℕ) := 4*weight h-h

theorem weight_zero : weight 0=0 := rfl

theorem height_bounds (h : ℕ) : weight h≤h ∧ h≤3*weight h := by
  unfold weight
  split <;> omega

theorem height_flip (h : ℕ) :
    weight (flip h)=weight h ∧ flip (flip h)=h ∧ flip h+h=4*weight h := by
  unfold flip weight
  split_ifs <;> omega

theorem flip_pos {h : ℕ} (hh : 0<h) : 0<flip h := by
  have := height_bounds h
  have := (height_flip h).2.2
  omega

def tally (s : Multiset ℕ) := (s.map weight).sum

theorem tally_bounds (s : Multiset ℕ) : tally s ≤ s.sum ∧ s.sum ≤ 3*tally s := by
  induction s using Multiset.induction with
  | empty => simp [tally]
  | cons h s ih =>
    have hh := height_bounds h
    change (Multiset.map weight s).sum ≤ s.sum ∧ _ at ih
    simp only [tally,Multiset.map_cons,Multiset.sum_cons] at ih ⊢
    omega

theorem tally_flip (s : Multiset ℕ) :
    tally (s.map flip)=tally s ∧ (s.map flip).sum+s.sum=4*tally s := by
  induction s using Multiset.induction with
  | empty => simp [tally]
  | cons h s ih =>
    have hw := (height_flip h).1
    have hh := (height_flip h).2.2
    rw [Multiset.map_cons]
    change tally (flip h ::ₘ s.map flip)=tally (h ::ₘ s) ∧
      (flip h ::ₘ s.map flip).sum+(h ::ₘ s).sum=4*tally (h ::ₘ s)
    have add (a : ℕ) (t : Multiset ℕ) : tally (a ::ₘ t)=weight a+tally t := by simp [tally]
    rw [add,add,hw,ih.1,Multiset.sum_cons,Multiset.sum_cons]
    exact ⟨rfl, by omega⟩

theorem flip_involutive (s : Multiset ℕ) : (s.map flip).map flip = s := by
  simp only [Multiset.map_map]
  simp [(height_flip _).2.1]

private theorem sign_sum (h : ℕ) :
    (∑ i ∈ range h, if positive i then (1:ℤ) else -1)=2*(weight h : ℤ)-h := by
  induction h with
  | zero => simp [weight]
  | succ h ih =>
    rw [sum_range_succ,ih]
    simp only [positive, Bool.or_eq_true,beq_iff_eq,weight,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
    split_ifs <;> push_cast <;> omega

private theorem column_contribution (h B : ℕ) (hh : h≤B) :
    (∑ i ∈ range B, if i<h then (if positive i then (1:ℤ) else -1) else 0)=2*(weight h:ℤ)-h := by
  rw [← sign_sum]
  rw [← sum_filter]
  congr 1
  ext i
  simp
  omega

private theorem rectangular_sum (s : Multiset ℕ) (B : ℕ) (hs : ∀ h∈s,h≤B) :
    (∑ i ∈ range B, if positive i then ((s.countP (i<·)):ℤ) else -(s.countP (i<·):ℤ))=
      2*(tally s:ℤ)-(s.sum:ℤ) := by
  induction s using Multiset.induction with
  | empty => simp [tally]
  | cons h s ih =>
    have hh := hs h (by simp)
    have ih' := ih fun a ha => hs a (by simp [ha])
    have hc := column_contribution h B hh
    simp only [Multiset.countP_cons,Multiset.sum_cons,Nat.cast_add]
    rw [show tally (h ::ₘ s)=weight h+tally s by simp [tally], Nat.cast_add]
    calc
      _ = (∑ i ∈ range B, if positive i then ((s.countP (i<·)):ℤ) else -(s.countP (i<·):ℤ))+
          ∑ i ∈ range B, if i<h then (if positive i then (1:ℤ) else -1) else 0 := by
        rw [← sum_add_distrib]
        apply sum_congr rfl
        intro i _
        split_ifs <;> simp_all
        ring
      _ = _ := by rw [ih',hc]; ring

theorem skew_eq {n : ℕ} (p : n.Partition) : skew p=2*(tally p.parts:ℤ)-n := by
  simpa [skew,rowLen,p.parts_sum] using rectangular_sum p.parts n (fun _ h => p.le_of_mem_parts h)

#print axioms skew_eq
end Conjectures.SkewPartition
