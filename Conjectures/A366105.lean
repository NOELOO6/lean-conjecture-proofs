module

public import Conjectures.KimberlingPartitionBlocks
public import Mathlib.Order.Interval.Finset.Basic

/-! # Kimberling's conjectures on the n-th partition of n (A366105)

A sufficiently long first part leaves the tail unrestricted. In the
block with tail sum r, the n-th partition of n has first part n−r
and its tail takes each possible rank. Hook tails give infinitely many
occurrences of every permitted length. Entire blocks give arbitrarily
long runs of increasing consecutive first parts.
-/

@[expose] public section
namespace Conjectures.KimberlingParts
open Finset
noncomputable section
open Classical

/-- The partition (r−k,1,…,1) has exactly k+1 parts. -/
def hook (r : ℕ) (k : Fin r) : Part r where
  parts := (r-k.val)::ₘMultiset.replicate k.val 1
  parts_pos := by
    intro x hx
    rcases Multiset.mem_cons.mp hx with rfl|h
    · have := k.isLt;omega
    · have h' := Multiset.eq_of_mem_replicate h
      omega
  parts_sum := by simp

theorem hook_length (r : ℕ) (k : Fin r) : (hook r k).parts.card=k.val+1 := by
  simp [hook]

theorem count_lower (r : ℕ) : r ≤ count r := by
  have h : Function.Injective (hook r) := by
    intro a b e
    have t:=congrArg (fun p : Part r => p.parts.card) e
    simp only [hook_length] at t
    exact Fin.ext (by omega)
  simpa [count] using Fintype.card_le_of_injective _ h

theorem before_bound {r : ℕ} (hr : 5 ≤ r) : 2*r ≤ before r := by
  induction r,hr using Nat.le_induction with
  | base =>
    have h : (∑ i∈range 5,i) ≤ before 5 := Finset.sum_le_sum (fun i _ => count_lower i)
    simpa [sum_range_succ] using h
  | succ r hr ih =>
    have h:=count_lower r
    rw [before,sum_range_succ]
    change 2*(r+1) ≤ before r+count r
    omega

theorem position {r : ℕ} (hr : 5 ≤ r) (p : Part r) :
    let n := before r+rank p+1
    a n=p.parts.card+1 ∧ f n=n-r := by
  dsimp only
  let n:=before r+rank p+1
  have h := before_bound hr
  have hn : 2*r < n := by dsimp [n];omega
  have er : rank (attach hn p)=n-1 := by simp [attach_rank,n]
  have eq:=values (attach hn p) er
  simpa [attach,Multiset.sup_cons,show p.parts.sup ≤ n-r from (head_bound p).trans (by omega),
    sup_eq_left] using eq

theorem each_length (m : ℕ) (hm : 1 < m) : Set.Infinite {n : ℕ | 1 ≤ n ∧ a n=m} := by
  apply Set.infinite_of_forall_exists_gt
  intro N
  let r:=N+m+5
  have hr : 5 ≤ r := by dsimp [r];omega
  let k : Fin r := ⟨m-2,by dsimp [r];omega⟩
  let p := hook r k
  let n:=before r+rank p+1
  have b:=before_bound hr
  have h := (position hr p).1
  have len : p.parts.card=m-1 := by rw [show p=hook r k from rfl,hook_length];dsimp [k];omega
  refine ⟨n,⟨by dsimp [n];omega,?_⟩,?_⟩
  · change a (before r+rank p+1)=m
    rw [h,len];omega
  · dsimp [n];dsimp [r] at b ⊢;omega

theorem consecutive_parts (m : ℕ) (hm : 1 ≤ m) :
    ∃ i : ℕ,∀ j : ℕ,1 ≤ j → j ≤ m → f (i+j)=f (i+1)+(j-1) := by
  let r:=m+5
  have hr : 5 ≤ r := by dsimp [r];omega
  have b:=before_bound hr
  have c:=count_lower r
  have rm : m ≤ r := by dsimp [r];omega
  have h (j : ℕ) (hj : 1 ≤ j) (hjm : j ≤ m) : f (before r+j)=before r+j-r := by
    obtain ⟨p,hp⟩:=exists_rank (r:=r) (j:=j-1) (by omega)
    have t:=(position hr p).2
    rwa [hp,show before r+(j-1)+1=before r+j by omega] at t
  refine ⟨before r,fun j hj hjm => ?_⟩
  rw [h j hj hjm,h 1 (by decide) hm]
  omega

theorem kimberling_partition_conjectures :
    (∀ m : ℕ,1 < m → Set.Infinite {n : ℕ | 1 ≤ n ∧ a n=m}) ∧
    (∀ m : ℕ,1 ≤ m → ∃ i : ℕ,∀ j : ℕ,1 ≤ j → j ≤ m → f (i+j)=f (i+1)+(j-1)) :=
  ⟨each_length,consecutive_parts⟩

#print axioms kimberling_partition_conjectures
end
end Conjectures.KimberlingParts
