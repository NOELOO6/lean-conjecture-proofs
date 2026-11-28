module

public import Conjectures.A007052
public import Conjectures.ConsecutivePartitions
public import Mathlib.Algebra.BigOperators.Fin

/-! # Equality with the original order-consecutive partition count

The next-to-last union has m+1 elements and may start in n−m+1 places.
The resulting sum over all preceding intervals has the same second-order
recurrence as Wiseman's restricted ordered partitions.
-/

@[expose] public section
namespace Conjectures.OrderedPartition
open Finset
noncomputable section

def smallerSum (v : ℕ → ℕ) (n : ℕ) := ∑ i ∈ range n, (n-i+1)*v i

theorem smallerSum_succ (v : ℕ → ℕ) (n : ℕ) :
    smallerSum v (n+1)=smallerSum v n+(∑ i ∈ range n, v i)+2*v n := by
  simp only [smallerSum]
  rw [sum_range_succ,← sum_add_distrib]
  congr 1
  · apply sum_congr rfl
    intro i hi
    have e := mem_range.mp hi
    rw [show n+1-i+1=n-i+1+1 by omega,add_mul,one_mul]
  · simp

theorem balance (n : ℕ) : sequence (n+2)+2*sequence n=4*sequence (n+1) := by
  rw [← complete_count,← complete_count,← complete_count]
  simp only [weighted_eq,counts,one_mul,zero_mul,add_zero]
  omega

theorem interval_sum (n : ℕ) : 1+smallerSum sequence n=sequence n := by
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n h₀ h₁ =>
    have s₁ := smallerSum_succ sequence n
    have s₂ := smallerSum_succ sequence (n+1)
    rw [Finset.sum_range_succ] at s₂
    have hb := balance n
    change smallerSum sequence (n+2)=_ at s₂
    omega

theorem count_consecutive (a n : ℕ) : Nat.card (Consecutive a n)=sequence n := by
  induction n using Nat.strong_induction_on generalizing a with
  | h n ih =>
    let (m : Fin n) (o : Fin (n-m.val+1)) : Fintype (Consecutive (a+o.val) m.val) := Fintype.ofFinite _
    rw [← Nat.card_congr (wrapEquiv a n),Nat.card_sum,Nat.card_unique]
    change 1+Nat.card ((m : Fin n) × (o : Fin (n-m.val+1)) × Consecutive (a+o.val) m.val)=_
    rw [Nat.card_sigma]
    have h : ∀ m : Fin n, Nat.card ((o : Fin (n-m.val+1)) × Consecutive (a+o.val) m.val)=
        (n-m.val+1)*sequence m.val := by
      intro m
      rw [Nat.card_sigma]
      simp_rw [ih _ m.isLt]
      simp
    simp_rw [h]
    rw [Fin.sum_univ_eq_sum_range (fun i => (n-i+1)*sequence i)]
    exact interval_sum n

theorem wiseman (n : ℕ) : Nat.card (Partitions n)=Nat.card (Consecutive 0 n) :=
  (count_partitions n).trans (count_consecutive 0 n).symm

#print axioms wiseman
end
end Conjectures.OrderedPartition
