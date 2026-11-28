module

public import Conjectures.A285356

@[expose] public section
/-!
# Nonincreasing rows of the consecutive-partition triangle
Source: https://oeis.org/A285356 (Hartmut F. W. Höft, April 2017)
Credit: @NOELOO6

A length-k partition is the list a,...,a+k-1 with a positive and sum
at most n. The triangle entry is the difference of successive counts.
The lower square-root cutoff is written equivalently as n ≤ k(k+1).
The last clause identifies the rightmost inversion and every later entry.
-/
namespace Conjectures.StaircaseClassification
open Finset

def parts (n k : ℕ) : Finset (List ℕ) :=
  ((Icc 1 n).filter fun a => (List.range' a k).sum≤n).image fun a => List.range' a k
def f (n k : ℕ) := (parts n k).card-(parts n (k+1)).card
def r (n : ℕ) := ((8*n+1).sqrt-1)/2
def right (n : ℕ) := r n-r (((r n+1)*(r n+2)/2)-1-n)
def rows : List ℕ := [1,2,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19,21,22,23,24,26,28,29,30,
   31,32,36,37,38,40,41,45,46,47,48,51,55,57,58,59,66,67,70,71,78,79,80,
   84,92,93,94,108,109,120,136,137,155]

open Conjectures.DivisorStaircase
private theorem run_agrees (n k : ℕ) (h : 0<k) : Conjectures.StaircaseClassification.f n k=run n k := by
  change (consecutivePartitions n k).card-(consecutivePartitions n (k+1)).card=_
  rw [count_partitions n k h,count_partitions n (k+1) (by omega)]
  rfl
private theorem rank_agrees (n : ℕ) : Conjectures.StaircaseClassification.r n=rank n := (rank_sqrt n).symm
private theorem position_agrees (n : ℕ) : Conjectures.StaircaseClassification.right n=rightmost n := position_eq n

theorem main :
    (rows.length=59 ∧ rows.Nodup) ∧
    (∀ n, (0<n ∧ ∀ k, 2≤k → k≤r n → f n k≤f n (k-1)) ↔ n∈rows) ∧
    (∀ n k, 0<k → k≤r n → n≤k*(k+1) → f n k=1 ∨ f n k=2) ∧
    (∀ n, 155<n → ∃ k, 2≤k ∧ k≤r n ∧ f n (k-1)=1 ∧ f n k=2 ∧
        (n≤k*(k+1) ∨ (n=174 ∧ k=12) ∨ (n=231 ∧ k=14))) ∧
    (∀ n, (n=174 ∨ n=231) → ∀ k, 2≤k → k≤r n → f n (k-1)=1 → f n k=2 → n>k*(k+1)) ∧
    ∀ n, 231<n → 2≤right n ∧ right n≤r n ∧ f n (right n-1)=1 ∧ f n (right n)=2 ∧
        ∀ k, right n<k → k≤r n → f n k=1 := by
  refine ⟨count_list,?_,?_,?_,?_,?_⟩
  · intro n
    change _ ↔ n∈listed
    rw [←classification]
    exact and_congr_right fun _ => by
      unfold noninc
      simp only [rank_agrees]
      constructor <;> intro h k hk hr <;> specialize h k hk hr <;>
        simpa only [run_agrees n k (by omega),run_agrees n (k-1) (by omega)] using h
  · intro n k h hr hc
    rw [rank_agrees] at hr
    rw [run_agrees n k h]
    exact short_runs h (le_rank.mp hr) hc
  · intro n h
    obtain ⟨k,⟨lo,hi,l,r⟩,ha⟩ := inversion_above h
    exact ⟨k,lo,hi,(run_agrees n (k-1) (by omega)).trans l,(run_agrees n k (by omega)).trans r,ha⟩
  · intro n hn k lo hi l r
    rw [run_agrees n (k-1) (by omega)] at l
    rw [run_agrees n k (by omega)] at r
    by_contra! hh
    rcases hn with rfl|rfl
    · have small : k<22 := hi.trans_lt (by decide +kernel)
      exact exceptions.1 ⟨k,by omega⟩ ⟨lo,hi,l,r⟩ hh
    · have small : k<22 := hi.trans_lt (by decide +kernel)
      exact exceptions.2 ⟨k,by omega⟩ ⟨lo,hi,l,r⟩ hh
  · intro n h
    rw [position_agrees,rank_agrees]
    obtain ⟨lo,hi,l,r,tail⟩ := last_step h
    refine ⟨lo,hi,(run_agrees _ _ (by omega)).trans l,(run_agrees _ _ (by omega)).trans r,?_⟩
    intro k hk hr
    exact (run_agrees _ _ (by omega)).trans (tail k hk hr)

end Conjectures.StaircaseClassification
