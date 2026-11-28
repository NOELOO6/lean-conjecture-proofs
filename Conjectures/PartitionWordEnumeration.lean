module

public import Conjectures.PartitionWordTransitions
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Finset.Card

/-! # Enumeration of the complete block-label words -/

@[expose] public section
namespace Conjectures.OrderedPartition
open Finset Status
noncomputable section

def children (w : List ℕ) := (letters w).image (fun x => x::w)

def layer : ℕ → Finset (List ℕ)
  | 0 => {[0],[1]}
  | n+1 => (layer n).biUnion children

theorem singleton_admissible (x : ℕ) : admissible [x] ↔ x=0 ∨ x=1 := by
  simp only [admissible,ordered,List.pairwise_singleton,true_and,high,max_zero,
    List.mem_singleton]
  constructor
  · intro h
    by_contra! e
    have := h 0 (by omega)
    omega
  · rintro (rfl|rfl) j hj <;> omega

theorem layer_iff (n : ℕ) (w : List ℕ) : w∈layer n ↔ w.length=n+1 ∧ admissible w := by
  induction n generalizing w with
  | zero =>
    cases w with
    | nil => simp [layer]
    | cons x w =>
      cases w with
      | nil => simp [layer,singleton_admissible]
      | cons y w => simp [layer]
  | succ n ih =>
    cases w with
    | nil => simp [layer,children]
    | cons x w =>
      have mem : x::w∈layer (n+1) ↔ w∈layer n ∧ x∈letters w := by
        simp [layer,children]
      rw [mem,ih]
      constructor
      · rintro ⟨⟨hl,ha⟩,hx⟩
        have hw : w≠[] := by rintro rfl; simp at hl
        exact ⟨by simp [hl],(legal hw ha x).mp hx⟩
      · rintro ⟨hl,ha⟩
        have hl' : w.length=n+1 := by simpa using hl
        have hw : w≠[] := by rintro rfl; simp at hl'
        have h := ((admissible_cons hw x).mp ha).1
        exact ⟨⟨hl',h⟩,(legal hw h x).mpr ha⟩

def weighted (n a b c : ℕ) := ∑ w ∈ layer n, weight a b c (status w)

theorem weighted_succ (n a b c : ℕ) :
    weighted (n+1) a b c = weighted n (a+b+c) (3*b+c) (b+c) := by
  unfold weighted
  rw [layer,Finset.sum_biUnion]
  · apply Finset.sum_congr rfl
    intro w hw
    have hl := ((layer_iff _ _).mp hw).1
    have hn : w≠[] := by rintro rfl; simp at hl
    rw [children,Finset.sum_image (fun _ _ _ _ h => (List.cons.inj h).1)]
    exact weight_step w hn a b c
  · intro u _ v _ h
    apply Finset.disjoint_left.mpr
    intro w hu hv
    obtain ⟨x,_,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨y,_,hy⟩ := Finset.mem_image.mp hv
    exact h (List.cons.inj hy).2.symm

def counts : ℕ → ℕ × ℕ
  | 0 => (0,1)
  | n+1 => (1+3*(counts n).1+(counts n).2,1+(counts n).1+(counts n).2)

theorem weighted_eq (n a b c : ℕ) : weighted n a b c=a+b*(counts n).1+c*(counts n).2 := by
  induction n generalizing a b c with
  | zero => simp [weighted,layer,status,high,weight,counts]
  | succ n ih => rw [weighted_succ,ih]; simp only [counts]; ring

def sequence : ℕ → ℕ
  | 0 => 1
  | 1 => 3
  | n+2 => 4*sequence (n+1)-2*sequence n

theorem complete_count (n : ℕ) : weighted n 1 1 0=sequence n := by
  simp only [weighted_eq,one_mul,zero_mul,add_zero]
  induction n using Nat.twoStepInduction with
  | zero => rfl
  | one => rfl
  | more n ih₀ ih₁ =>
    rw [sequence,← ih₀,← ih₁]
    simp only [counts]
    omega

end
end Conjectures.OrderedPartition
