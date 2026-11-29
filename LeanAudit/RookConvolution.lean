import RookNumbers
import StirlingConv
namespace Conjectures.KurkovRooks
open Finset
open Nat (stirlingSecond)

theorem closed_eq (t h : ℕ) : closedCount t h=h.factorial*stirlingSecond t h := by
  induction t generalizing h with
  | zero => cases h <;> simp [closedCount]
  | succ t ih =>
    cases h with
    | zero => simp [closedCount]
    | succ h => simp [closedCount,ih,Nat.stirlingSecond_succ_succ,Nat.factorial_succ]; ring

private def weight (K s : ℕ) (f : ℕ→ℕ) := ∑ h ∈ range (K+1), stirlingSecond s h*f h
private def edge (K s t : ℕ) := ∑ h ∈ range (K+1), h.factorial*stirlingSecond (s+1) (h+1)*stirlingSecond t h

private theorem weight_step (K s : ℕ) (hs : s < K) (f : ℕ→ℕ) :
    weight K (s+1) f=weight K s (fun h => f (h+1)+h*f h) := by
  unfold weight
  conv_lhs => rw [sum_range_succ']
  have atom (h : ℕ) : stirlingSecond (s+1) (h+1)*f (h+1)=
      stirlingSecond s h*f (h+1)+stirlingSecond s (h+1)*((h+1)*f (h+1)) := by
    rw [Nat.stirlingSecond_succ_succ]; ring
  simp only [Nat.stirlingSecond_succ_zero,zero_mul,add_zero,atom,Nat.mul_add,sum_add_distrib]
  have hz := Nat.stirlingSecond_eq_zero_of_lt hs
  have h1 := sum_range_succ (fun h => stirlingSecond s h*f (h+1)) K
  simp [hz] at h1
  have h2 := sum_range_succ' (fun h => stirlingSecond s h*(h*f h)) K
  simp only [Nat.zero_mul,Nat.mul_zero,add_zero] at h2
  rw [h1,h2]

private theorem weight_closed (K s t : ℕ) (hs : s < K) :
    weight K s (fun h => closedCount t h+h*closedCount t (h-1)) = edge K s t := by
  unfold weight edge
  simp_rw [Nat.mul_add,sum_add_distrib]
  have h2 := sum_range_succ' (fun h => stirlingSecond s h*(h*closedCount t (h-1))) K
  simp only [Nat.zero_mul,Nat.mul_zero,add_zero,Nat.add_sub_cancel] at h2
  rw [h2]
  have h1 := sum_range_succ (fun h => stirlingSecond s h*closedCount t h) K
  have h3 := sum_range_succ (fun h => h.factorial*stirlingSecond (s+1) (h+1)*stirlingSecond t h) K
  simp only [Nat.stirlingSecond_eq_zero_of_lt hs,Nat.stirlingSecond_eq_zero_of_lt (show s+1 < K+1 by omega),zero_mul,mul_zero,add_zero] at h1 h3
  rw [h1,h3,←sum_add_distrib]
  apply sum_congr rfl
  intro h _
  rw [closed_eq,Nat.stirlingSecond_succ_succ]
  ring

private theorem weight_open (K s t : ℕ) (hs : s < K) :
    weight K s (openCount (t+1))=weight K (s+1) (openCount t)+edge K s t := by
  rw [weight_step _ _ hs,←weight_closed _ _ _ hs]
  unfold weight
  rw [←sum_add_distrib]
  apply sum_congr rfl
  intro h _
  rw [openCount]; ring

private theorem weight_base (K s : ℕ) : weight K s (openCount 0)=stirlingSecond s 0 := by
  classical
  unfold weight
  rw [sum_range_succ']
  simp [openCount]

private theorem telescope (K s t : ℕ) (ht : s+t ≤ K) :
    weight K s (openCount t)=stirlingSecond (s+t) 0+∑ i ∈ range t, edge K (s+i) (t-1-i) := by
  induction t generalizing s with
  | zero => simp [weight_base]
  | succ t ih =>
    rw [weight_open _ _ _ (by omega),ih (s+1) (by omega)]
    conv_rhs => rw [sum_range_succ']
    simp only [Nat.add_sub_cancel,add_zero,Nat.sub_zero]
    have eq (i : ℕ) : edge K (s+1+i) (t-1-i)=edge K (s+(i+1)) (t-(i+1)) := by
      congr 1 <;> omega
    simp_rw [eq]
    rw [show s+1+t=s+(t+1) by omega]; omega

theorem openConv (n : ℕ) : openCount (n+2) 0=∑ j ∈ range (n+1), j.factorial*conv (n+2) j (j+1) := by
  have ht:=telescope (n+2) 0 (n+2) (by omega)
  have wz : weight (n+2) 0 (openCount (n+2))=openCount (n+2) 0 := by
    unfold weight; rw [sum_range_succ']; simp
  rw [wz] at ht
  simp only [zero_add,Nat.stirlingSecond_succ_zero,zero_add] at ht
  rw [ht]
  unfold edge
  rw [Finset.sum_comm]
  have folded (h : ℕ) :
      (∑ x ∈ range (n+2), h.factorial*stirlingSecond (x+1) (h+1)*stirlingSecond (n+2-1-x) h)=h.factorial*conv (n+2) h (h+1) := by
    conv_rhs => rw [conv_symm,conv,Finset.sum_range_succ']
    simp only [Nat.stirlingSecond_zero_succ,zero_mul,add_zero,Finset.mul_sum,Nat.mul_assoc]
    apply sum_congr rfl; intro x _
    rw [show n+2-(x+1)=n+2-1-x by omega]
  simp_rw [folded]
  rw [sum_range_succ,sum_range_succ (n:=n+1)]
  simp [conv_small (n+2) (n+2) (n+2+1) (by omega),conv_small (n+2) (n+1) (n+1+1) (by omega)]

end Conjectures.KurkovRooks
