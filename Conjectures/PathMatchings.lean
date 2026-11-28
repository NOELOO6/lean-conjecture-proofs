module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Linarith

/-! # Matchings of one path and two disjoint paths

The edges selected in a linear path have nonconsecutive indices.
Deleting the last vertex gives the two terms of a Fibonacci recurrence.
-/

@[expose] public section
namespace Conjectures.Rook.Path
open Finset
noncomputable section

def Sparse (s : Finset ℕ) := ∀ i∈s, i+1∉s

def family (l : ℕ) : Finset (Finset ℕ) :=
  ((range (l-1)).powerset).filter (fun s => ∀ i∈s, i+1∉s)

theorem family_iff {l : ℕ} {s : Finset ℕ} :
    s∈family l ↔ (∀ i∈s, i<l-1) ∧ Sparse s := by
  simp only [family,mem_filter,mem_powerset,Sparse,Finset.subset_iff,mem_range]

theorem smaller {l : ℕ} {s : Finset ℕ} (hs : s∈family l) : l∉s := by
  intro h
  have := (family_iff.mp hs).1 l h
  omega

theorem last_cases (n : ℕ) : family (n+2)=family (n+1) ∪ (family n).image (insert n) := by
  ext s
  rw [mem_union,mem_image]
  constructor
  · intro hs
    obtain ⟨hb,hd⟩ := family_iff.mp hs
    by_cases h : n∈s
    · right
      refine ⟨s.erase n,family_iff.mpr ⟨?_,?_⟩,Finset.insert_erase h⟩
      · intro i hi
        obtain ⟨hne,hi⟩ := mem_erase.mp hi
        have hle := hb i hi
        have hprev : i+1≠n := by intro e; exact hd i hi (e ▸ h)
        omega
      · intro i hi he
        exact hd i (mem_of_mem_erase hi) (mem_of_mem_erase he)
    · left
      exact family_iff.mpr ⟨fun i hi => by
        have := hb i hi
        have hne : i≠n := fun e => h (e ▸ hi)
        omega,hd⟩
  · rintro (hs|⟨t,ht,rfl⟩)
    · obtain ⟨hb,hd⟩ := family_iff.mp hs
      exact family_iff.mpr ⟨fun i hi => by have := hb i hi; omega,hd⟩
    · obtain ⟨hb,hd⟩ := family_iff.mp ht
      refine family_iff.mpr ⟨?_,?_⟩
      · intro i hi
        rcases mem_insert.mp hi with rfl|hi
        · omega
        · have := hb i hi; omega
      · intro i hi hi'
        rcases mem_insert.mp hi with rfl|hi <;> rcases mem_insert.mp hi' with he|he
        · omega
        · have := hb _ he; omega
        · have := hb _ hi; omega
        · exact hd i hi he

def eval (l : ℕ) (f : ℕ → ℤ) : ℤ := ∑ s ∈ family l, f s.card
def shift (f : ℕ → ℤ) (j : ℕ) := f (j+1)

theorem eval_zero (f : ℕ → ℤ) : eval 0 f=f 0 := by simp [eval,family,Finset.filter_singleton]
theorem eval_one (f : ℕ → ℤ) : eval 1 f=f 0 := by simp [eval,family,Finset.filter_singleton]

theorem eval_rec (n : ℕ) (f : ℕ → ℤ) : eval (n+2) f=eval (n+1) f+eval n (shift f) := by
  simp only [eval,last_cases]
  rw [sum_union]
  · congr 1
    rw [sum_image]
    · apply sum_congr rfl
      intro s hs
      rw [card_insert_of_notMem (smaller hs)]
      rfl
    · intro s hs t ht e
      simpa [smaller hs,smaller ht] using congrArg (fun u : Finset ℕ => u.erase n) e
  · apply disjoint_left.mpr
    intro s hs h
    obtain ⟨t,_,rfl⟩ := mem_image.mp h
    have he := (family_iff.mp hs).1 n (mem_insert_self ..)
    omega

def pair (a b : ℕ) (f : ℕ → ℤ) : ℤ := eval a (fun i => eval b (fun j => f (i+j)))

theorem pair_swap (a b : ℕ) (f : ℕ → ℤ) : pair a b f=pair b a f := by
  unfold pair eval
  rw [sum_comm]
  simp only [Nat.add_comm]

theorem pair_left (a b : ℕ) (f : ℕ → ℤ) :
    pair (a+2) b f=pair (a+1) b f+pair a b (shift f) := by
  unfold pair
  rw [eval_rec]
  congr 1
  apply congrArg (eval a)
  funext i
  change eval b (fun j => f (i+1+j))=eval b (fun j => f (i+j+1))
  simp [Nat.add_right_comm]

theorem pair_right (a b : ℕ) (f : ℕ → ℤ) :
    pair a (b+2) f=pair a (b+1) f+pair a b (shift f) := by
  rw [pair_swap,pair_left,pair_swap (b+1),pair_swap b]

theorem pair_zero (b : ℕ) (f : ℕ → ℤ) : pair 0 b f=eval b f := by simp [pair,eval_zero]
theorem pair_one (b : ℕ) (f : ℕ → ℤ) : pair 1 b f=eval b f := by simp [pair,eval_one]

theorem cassini (a d : ℕ) (f : ℕ → ℤ) :
    pair (a+1) (a+d+1) f-pair a (a+d+2) f=
      (-1:ℤ)^(a+1)*eval d (fun j => f (j+(a+1))) := by
  induction a generalizing f with
  | zero =>
    simp [pair_one,pair_zero,eval_rec]
    rfl
  | succ a ih =>
    have h := ih (shift f)
    change pair (a+2) (a+1+d+1) f-pair (a+1) (a+1+d+2) f=_
    rw [show a+1+d+1=a+d+2 by omega,show a+1+d+2=(a+d+1)+2 by omega,
      pair_left,pair_right (a+1) (a+d+1) f]
    have hs : (fun j => shift f (j+(a+1)))=(fun j => f (j+(a+1+1))) := by
      funext j
      simp [shift,Nat.add_assoc]
    rw [hs] at h
    rw [pow_succ]
    linarith

end
end Conjectures.Rook.Path
