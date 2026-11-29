module

public import Mathlib.Combinatorics.Enumerative.Partition.Basic
public import Mathlib.Data.Multiset.Sort
public import Mathlib.Data.Multiset.Lattice
public import Mathlib.Data.List.Lex
public import Mathlib.Order.Interval.Finset.Nat

/-! # Decreasing lexicographic ranks of integer partitions

The sorted list of parts is an injective key. Counting larger keys gives
each rank from zero to one less than the partition number exactly once.
Adding a first part larger than the remaining sum gives a full block
whose tails run through every partition of that sum.
-/

@[expose] public section
namespace Conjectures.KimberlingParts
open Finset
noncomputable section
open Classical
abbrev Part := Nat.Partition
def key {n : ℕ} (p : Part n) : List ℕ := p.parts.sort (· ≥ ·)
def nthPart (n : ℕ) : Finset (Part n) := univ.filter fun p =>
  (univ.filter fun q : Part n => key p < key q).card=n-1
def a (n : ℕ) := ∑ p∈nthPart n,p.parts.card
def f (n : ℕ) := ∑ p∈nthPart n,p.parts.sup

theorem parts_key {n : ℕ} (p : Part n) : (↑(key p):Multiset ℕ)=p.parts :=
  Multiset.sort_eq ..
theorem key_inj {n : ℕ} : Function.Injective (@key n) := by
  intro p q h
  apply Nat.Partition.ext
  rw [←parts_key p,←parts_key q,h]

def higher {n : ℕ} (p : Part n) := univ.filter fun q : Part n => key p < key q
def rank {n : ℕ} (p : Part n) := (higher p).card
def count (r : ℕ) := Fintype.card (Part r)
def before (r : ℕ) := ∑ i∈range r,count i

@[simp] theorem mem_higher {n : ℕ} (p q : Part n) : q∈higher p ↔ key p < key q := by
  simp [higher]

theorem rank_strict {n : ℕ} {p q : Part n} (h : key p < key q) : rank q < rank p := by
  apply card_lt_card
  refine ssubset_of_subset_of_ne (fun x hx => (mem_higher ..).mpr (h.trans ((mem_higher ..).mp hx))) ?_
  intro e
  have hq : q∈higher p := (mem_higher ..).mpr h
  rw [←e,mem_higher] at hq
  exact lt_irrefl _ hq

theorem rank_inj {n : ℕ} : Function.Injective (@rank n) := by
  intro p q h
  rcases lt_trichotomy (key p) (key q) with hp|he|hq
  · have := rank_strict hp;omega
  · exact key_inj he
  · have := rank_strict hq;omega

theorem rank_lt {n : ℕ} (p : Part n) : rank p < count n := by
  change (higher p).card < (univ : Finset (Part n)).card
  apply card_lt_card
  refine ssubset_of_subset_of_ne (subset_univ _) ?_
  intro e
  have h : p∈higher p := e.symm ▸ mem_univ _
  simpa using h

theorem exists_rank {r j : ℕ} (hj : j < count r) : ∃ p : Part r,rank p=j := by
  have e : (univ : Finset (Part r)).image rank=range (count r) := by
    apply eq_of_subset_of_card_le
    · intro x hx
      obtain ⟨p,_,rfl⟩:=mem_image.mp hx
      exact mem_range.mpr (rank_lt p)
    · rw [card_range,card_image_of_injective _ rank_inj]
      exact le_rfl
  have h : j∈(univ : Finset (Part r)).image rank := e ▸ mem_range.mpr hj
  simpa using h

theorem values {n : ℕ} (p : Part n) (h : rank p=n-1) :
    a n=p.parts.card ∧ f n=p.parts.sup := by
  have e : nthPart n={p} := by
    ext q
    simp only [nthPart,mem_filter,mem_univ,true_and,mem_singleton]
    change rank q=n-1 ↔ q=p
    rw [←h]
    exact rank_inj.eq_iff
  simp [a,f,e]

def attach {n r : ℕ} (hr : 2*r < n) (p : Part r) : Part n where
  parts := (n-r)::ₘp.parts
  parts_pos := by intro x hx;rcases Multiset.mem_cons.mp hx with rfl|hx
                  · omega
                  · exact p.parts_pos hx
  parts_sum := by rw [Multiset.sum_cons,p.parts_sum];omega

theorem attach_key {n r : ℕ} (hr : 2*r < n) (p : Part r) :
    key (attach hr p)=(n-r)::key p := by
  apply Multiset.sort_cons
  intro b hb
  have := Nat.Partition.le_of_mem_parts hb
  omega

theorem attach_inj {n r : ℕ} (hr : 2*r < n) : Function.Injective (attach hr) := by
  intro p q h
  have e:=congrArg key h
  rw [attach_key,attach_key] at e
  exact key_inj (List.cons.inj e).2

theorem attach_sup {n r : ℕ} (hr : 2*r < n) (p : Part r) : (attach hr p).parts.sup=n-r := by
  change ((n-r)::ₘp.parts).sup=n-r
  rw [Multiset.sup_cons,sup_eq_left]
  exact Multiset.sup_le.mpr fun _ hb => (Nat.Partition.le_of_mem_parts hb).trans (by omega)

theorem key_head {n : ℕ} (hn : 0 < n) (p : Part n) : ∃ t,key p=p.parts.sup::t := by
  have hm:=parts_key p
  have hs : (key p).Pairwise (· ≥ ·) := Multiset.pairwise_sort ..
  cases e : key p with
  | nil => rw [e] at hm;have h:=p.parts_sum;rw [←hm] at h;simp at h;omega
  | cons x t =>
    refine ⟨t,?_⟩
    rw [e] at hm hs
    have le : (↑t:Multiset ℕ).sup ≤ x := Multiset.sup_le.mpr (fun y hy => (List.pairwise_cons.mp hs).1 y hy)
    change x::ₘ(↑t:Multiset ℕ)=p.parts at hm
    rw [←hm,Multiset.sup_cons,sup_eq_left.mpr le]

theorem represented {n r : ℕ} (hr : 2*r < n) (q : Part n) (h : q.parts.sup=n-r) :
    ∃ p : Part r,attach hr p=q := by
  obtain ⟨t,ht⟩:=key_head (by omega) q
  rw [h] at ht
  have hm:=parts_key q
  rw [ht] at hm
  change (n-r)::ₘ(↑t:Multiset ℕ)=q.parts at hm
  refine ⟨⟨t,?_,?_⟩,?_⟩
  · intro y hy
    apply q.parts_pos
    rw [←hm]
    exact Multiset.mem_cons_of_mem hy
  · have e:=q.parts_sum
    rw [←hm,Multiset.sum_cons] at e
    omega
  · exact Nat.Partition.ext hm

end
end Conjectures.KimberlingParts
