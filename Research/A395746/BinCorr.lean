-- Credit: @NOELOO6 with Codex. Abstract cubic sieve estimates for A395746.
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace BinSieve
open Finset

theorem periodBound (f : ℕ → ℤ) (d : ℕ) (hd : 0<d)
    (hf : ∀ i, f (d+i) = f i) (he : ∑ i ∈ range d, f i = 0)
    (hb : ∀ i, f i ≤ 1) (N : ℕ) : ∑ i ∈ range N, f i ≤ d := by
  induction N using Nat.strong_induction_on with
  | h N ih =>
    by_cases h : N < d
    · calc
        _ ≤ ∑ _i ∈ range N, (1:ℤ) := sum_le_sum (fun i _ => hb i)
        _ ≤ _ := by simp; omega
    · have H := ih (N-d) (by omega)
      rw [show N=d+(N-d) by omega, sum_range_add, he,zero_add]
      simpa only [hf] using H

theorem momentBound (s : Finset ℕ) (f : ℕ → ℕ → ℤ) (L X : ℕ)
    (h : ∀ p ∈ s, ∀ q ∈ s, ∑ i ∈ range L, f p i * f q i ≤
        if p=q then (L:ℤ) else (X:ℤ)^2) :
    ∑ i ∈ range L, (∑ p ∈ s, f p i)^2 ≤ (s.card:ℤ)*L+(s.card:ℤ)^2*X^2 := by
  have E : (∑ i ∈ range L, (∑ p ∈ s, f p i)^2) =
      ∑ p ∈ s, ∑ q ∈ s, ∑ i ∈ range L, f p i*f q i := by
    simp only [pow_two,sum_mul,mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro p hp
    rw [sum_comm]
    simp only [mul_comm]
  rw [E]
  calc
    _ ≤ ∑ p ∈ s, ((L:ℤ)+ (s.card:ℤ)*X^2) := by
      apply sum_le_sum
      intro p hp
      calc
        _ ≤ ∑ q ∈ s, ((if p=q then (L:ℤ) else 0)+(X:ℤ)^2) := by
          apply sum_le_sum
          intro q hq
          refine le_trans (h p hp q hq) ?_
          split <;> linarith [sq_nonneg (X:ℤ)]
        _ = _ := by simp [sum_add_distrib,hp]
    _ = _ := by rw [sum_const,nsmul_eq_mul]; ring
end BinSieve
namespace BinSieve
open Finset
theorem tripleLower (s : Finset ℕ) (idx : Finset ℕ → ℕ)
    (inj : Set.InjOn idx (s.powersetCard 3))
    (F G : ℕ → ℤ) (L : ℕ)
    (good : ∀ t ∈ s.powersetCard 3, idx t < L ∧
      (F (idx t) = (s.card:ℤ)-3 ∨ G (idx t) = (s.card:ℤ)-3)) :
    (s.card.choose 3 : ℤ)*((s.card:ℤ)-3)^2 ≤
      (∑ i ∈ range L, (F i)^2) + ∑ i ∈ range L, (G i)^2 := by
  let S := s.powersetCard 3
  have sub : S.image idx ⊆ range L := by
    rintro x hx
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (good t ht).1
  rw [← sum_add_distrib]
  calc
    _ = ∑ _t ∈ S, ((s.card:ℤ)-3)^2 := by simp [S]
    _ ≤ ∑ t ∈ S, (F (idx t)^2 + G (idx t)^2) := by
      apply sum_le_sum
      intro t ht
      rcases (good t ht).2 with eq | eq
      · rw [eq];exact le_add_of_nonneg_right (sq_nonneg _)
      · rw [eq];exact le_add_of_nonneg_left (sq_nonneg _)
    _ = ∑ i ∈ S.image idx, (F i ^ 2 + G i ^ 2) := by rw [sum_image inj]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg sub (fun i _ _ => add_nonneg (sq_nonneg _) (sq_nonneg _))
end BinSieve
namespace BinSieve
private theorem choose3 (m : ℕ) (hm : 3 ≤ m) :
    6*(m.choose 3:ℚ) = (m:ℚ)*((m:ℚ)-1)*((m:ℚ)-2) := by
  have a := Nat.choose_succ_right_eq m 1
  have b := Nat.choose_succ_right_eq m 2
  simp only [Nat.reduceAdd,Nat.choose_one_right] at a b
  have A := congrArg (fun x : ℕ => (x:ℚ)) a
  have B := congrArg (fun x : ℕ => (x:ℚ)) b
  simp only [Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub (show 1 ≤ m by omega),
    Nat.cast_sub (show 2 ≤ m by omega),Nat.cast_one] at A B
  rw [← A]
  linarith only [B]
theorem sieveAlgebra (m L X : ℕ) (hm : 3 ≤ m) (hL : 24*L ≤ X^3+24)
    (H : (m.choose 3 : ℤ)*((m:ℤ)-3)^2 ≤ 2*((m:ℤ)*L+(m:ℤ)^2*X^2)) :
    ((m:ℚ)-3)^4 ≤ (X:ℚ)^3/2+12+12*m*(X:ℚ)^2 := by
  have A : (3:ℚ) ≤ m := by exact_mod_cast hm
  have Lb : (24:ℚ)*L ≤ (X:ℚ)^3+24 := by exact_mod_cast hL
  have B : (m.choose 3 : ℚ)*((m:ℚ)-3)^2 ≤ 2*((m:ℚ)*L+(m:ℚ)^2*X^2) := by
    exact_mod_cast H
  have pos : 0 ≤ (m:ℚ)-3 := by linarith
  have pos1 : 0 ≤ (m:ℚ)-1 := by linarith
  apply le_of_mul_le_mul_left _ (show (0:ℚ)<m by linarith)
  calc
    _ = (m:ℚ)*(m-3)*(m-3)*(m-3)^2 := by ring
    _ ≤ (m:ℚ)*(m-1)*(m-2)*(m-3)^2 := by gcongr <;> linarith
    _ = 6*(m.choose 3:ℚ)*((m:ℚ)-3)^2 := by rw [choose3 m hm]
    _ ≤ _ := by nlinarith only [B,mul_le_mul_of_nonneg_left Lb (show (0:ℚ) ≤ m by positivity)]
end BinSieve
#print axioms BinSieve.momentBound
#print axioms BinSieve.tripleLower
#print axioms BinSieve.sieveAlgebra
