module

public import Mathlib.Data.List.TakeWhile
public import Mathlib.Data.Finset.Card
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Tactic

/-! # Words on a fixed diagonal

Words are stored in reverse chronological order. A block is one northeast
step followed by a monotone run along its new diagonal. The first northeast
step seen when reading backwards marks the block boundary uniquely. -/
@[expose] public section
namespace Conjectures.Skew
open Finset
abbrev Step := Fin 3

def travel (start finish : ℕ) : List Step :=
  if start ≤ finish then List.replicate (finish-start) 2 else List.replicate (start-finish) 1

def block (l k : ℕ) (w : List Step) := travel (l+1) k ++ 0::w

theorem travel_nonzero (l k : ℕ) : ∀ a∈travel l k,a != 0 := by
  intro a ha
  unfold travel at ha
  split at ha <;> have he:=List.eq_of_mem_replicate ha <;> subst a <;> decide

@[simp] theorem travel_count_zero (l k : ℕ) : (travel l k).count 0=0 := by
  unfold travel;split <;> simp [List.count_replicate]
@[simp] theorem travel_count_anti (l k : ℕ) : (travel l k).count 2=k-l := by
  unfold travel;split <;> simp_all [List.count_replicate] <;> omega
@[simp] theorem travel_count_down (l k : ℕ) : (travel l k).count 1=l-k := by
  unfold travel;split <;> simp_all [List.count_replicate] <;> omega

theorem block_unique {l r k : ℕ} {w z : List Step} (h : block l k w=block r k z) :
    l=r ∧ w=z := by
  have pre:=congrArg (List.takeWhile fun s : Step => s != 0) h
  have suf:=congrArg (List.dropWhile fun s : Step => s != 0) h
  have take (i : ℕ) (u : List Step) :
      (block i k u).takeWhile (fun s => s != 0)=travel (i+1) k := by
    rw [block,List.takeWhile_append_of_pos (travel_nonzero (i+1) k)]
    simp [List.takeWhile]
  have drop (i : ℕ) (u : List Step) :
      (block i k u).dropWhile (fun s => s != 0)=0::u := by
    rw [block,List.dropWhile_append_of_pos (travel_nonzero (i+1) k)]
    rfl
  simp only [take] at pre
  simp only [drop,List.cons.injEq,true_and] at suf
  have a:=congrArg (List.count (2:Step)) pre
  have d:=congrArg (List.count (1:Step)) pre
  simp at a d
  exact ⟨by omega,suf⟩

def words : ℕ → ℕ → Finset (List Step)
  | 0,k => if k=0 then {[]} else ∅
  | j+1,k => if k ≤ 2*(j+1) then (range (2*j+1)).biUnion fun l =>
      (words j l).image (block l k) else ∅

theorem mem_succ {j k : ℕ} {v : List Step} : v∈words (j+1) k ↔
    k ≤ 2*(j+1) ∧ ∃ l ≤ 2*j, ∃ w∈words j l, block l k w=v := by
  rw [words];split <;> simp_all [Nat.lt_succ_iff]

theorem index_bound {j k : ℕ} {v : List Step} (h : v∈words j k) : k ≤ 2*j := by
  cases j with
  | zero => simpa [words,ite_true] using (show k=0 by by_contra he;simpa [words,he] using h)
  | succ j => exact (mem_succ.mp h).1

theorem words_stats {j k : ℕ} {v : List Step} (h : v∈words j k) :
    v.count 0=j ∧ v.count 0+v.count 2=v.count 1+k := by
  induction j generalizing k v with
  | zero =>
    have : k=0 := by have:=index_bound h;omega
    subst k;simp [words] at h;subst v;decide
  | succ j ih =>
    obtain ⟨_,l,_,w,hw,rfl⟩:=mem_succ.mp h
    obtain ⟨hc,hh⟩:=ih hw
    simp [block,List.count_cons,hc] <;> omega

theorem length_counts (v : List Step) : v.length=v.count 0+v.count 1+v.count 2 := by
  induction v with
  | nil => rfl
  | cons a v ih => fin_cases a <;> simp [List.count_cons,ih] <;> omega

theorem terminal_length {j : ℕ} {v : List Step} (hv : v∈words j 0) :
    v.length=2*(j+v.count 2) := by
  have :=words_stats hv; have :=length_counts v;omega

theorem blocks_disjoint (j k : ℕ) : (range (2*j+1) : Set ℕ).PairwiseDisjoint
    (fun l => (words j l).image (block l k)) := by
  intro a _ b _ h
  apply disjoint_left.mpr
  intro v ha hb
  obtain ⟨w,_,rfl⟩:=mem_image.mp ha
  obtain ⟨z,_,he⟩:=mem_image.mp hb
  exact h (block_unique he).1.symm

end Conjectures.Skew
