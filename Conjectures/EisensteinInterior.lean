module

public import Mathlib.Tactic

/-! # Counting points with three positive cyclic gaps

For a strict interior point 0<a<b<n, the gaps are a,b−a,n−b.
Give ties for the largest gap to the first of the three positions.
Each resulting class is parametrized by one integer in an interval.
-/

@[expose] public section
namespace Conjectures.Eisenstein
open Finset

def inside (n h : ℕ) : Finset (ℕ×ℕ) :=
  ((range n) ×ˢ (range n)).filter fun (a,b) => 0<a ∧ a<b ∧ max a (max (b-a) (n-b))=h

def window (k a b : ℕ) := Icc (max 1 (k-b)) (min a (k-1))

private theorem in_window {k a b t : ℕ} (hk : 0<k) :
    t∈window k a b ↔ 0<t ∧ t<k ∧ t≤a ∧ k-t≤b := by
  simp only [window,mem_Icc]
  omega

def gapIndex (h : ℕ) (p : ℕ×ℕ) := if p.1=h then 0 else if p.2-p.1=h then 1 else 2
def piece (k h j : ℕ) := (inside (k+h) h).filter fun p => gapIndex h p=j

private theorem max_gaps (a b c h : ℕ) :
    max a (max b c)=h ↔ a≤h ∧ b≤h ∧ c≤h ∧ (a=h ∨ b=h ∨ c=h) := by
  rcases le_total b c with e|e
  · rw [max_eq_right e]
    rcases le_total a c with f|f
    · rw [max_eq_right f]; omega
    · rw [max_eq_left f]; omega
  · rw [max_eq_left e]
    rcases le_total a b with f|f
    · rw [max_eq_right f]; omega
    · rw [max_eq_left f]; omega

private theorem mem_zero (k h a b : ℕ) :
    (a,b)∈piece k h 0 ↔ 0<a ∧ a<b ∧ b<k+h ∧ a=h ∧ b-a≤h ∧ k+h-b≤h := by
  simp only [piece,inside,mem_filter,mem_product,mem_range,gapIndex,max_gaps]
  split_ifs <;> simp_all <;> omega

private theorem mem_one (k h a b : ℕ) :
    (a,b)∈piece k h 1 ↔ 0<a ∧ a<b ∧ b<k+h ∧ a<h ∧ b-a=h ∧ k+h-b≤h := by
  simp only [piece,inside,mem_filter,mem_product,mem_range,gapIndex,max_gaps]
  split_ifs <;> simp_all <;> omega

private theorem mem_two (k h a b : ℕ) :
    (a,b)∈piece k h 2 ↔ 0<a ∧ a<b ∧ b<k+h ∧ a<h ∧ b-a<h ∧ k+h-b=h := by
  simp only [piece,inside,mem_filter,mem_product,mem_range,gapIndex,max_gaps]
  split_ifs <;> simp_all <;> omega

theorem inside_card {k h : ℕ} (hk : 0<k) (hh : 0<h) :
    (inside (k+h) h).card=(window k h h).card+(window k (h-1) h).card+
      (window k (h-1) (h-1)).card := by
  have c₀ : (piece k h 0).card=(window k h h).card := by
    apply card_nbij' (fun p => p.2-p.1) (fun t => (h,h+t))
    · rintro ⟨a,b⟩ hp
      apply (in_window hk).mpr
      obtain ⟨_,_,_,_,_,_⟩ := (mem_zero ..).mp hp
      dsimp; omega
    · intro t ht
      obtain ⟨_,_,_,_⟩ := (in_window hk).mp ht
      apply (mem_zero ..).mpr
      omega
    · rintro ⟨a,b⟩ hp
      obtain ⟨_,_,_,_,_,_⟩ := (mem_zero ..).mp hp
      apply Prod.ext <;> dsimp <;> omega
    · intro t _; dsimp; omega
  have c₁ : (piece k h 1).card=(window k (h-1) h).card := by
    apply card_nbij' Prod.fst (fun t => (t,t+h))
    · rintro ⟨a,b⟩ hp
      apply (in_window hk).mpr
      obtain ⟨_,_,_,_,_,_⟩ := (mem_one ..).mp hp
      dsimp; omega
    · intro t ht
      obtain ⟨_,_,_,_⟩ := (in_window hk).mp ht
      apply (mem_one ..).mpr
      omega
    · rintro ⟨a,b⟩ hp
      obtain ⟨_,_,_,_,_,_⟩ := (mem_one ..).mp hp
      apply Prod.ext <;> dsimp <;> omega
    · intro t _; rfl
  have c₂ : (piece k h 2).card=(window k (h-1) (h-1)).card := by
    apply card_nbij' Prod.fst (fun t => (t,k))
    · rintro ⟨a,b⟩ hp
      apply (in_window hk).mpr
      obtain ⟨_,_,_,_,_,_⟩ := (mem_two ..).mp hp
      dsimp; omega
    · intro t ht
      obtain ⟨_,_,_,_⟩ := (in_window hk).mp ht
      apply (mem_two ..).mpr
      omega
    · rintro ⟨a,b⟩ hp
      obtain ⟨_,_,_,_,_,_⟩ := (mem_two ..).mp hp
      apply Prod.ext <;> dsimp <;> omega
    · intro t _; rfl
  have eq := card_eq_sum_card_fiberwise (s:=inside (k+h) h) (t:=range 3) (f:=gapIndex h)
    (fun p _ => by simp only [mem_range,gapIndex]; split_ifs <;> decide)
  simp only [sum_range_succ,sum_range_zero,zero_add] at eq
  exact eq.trans (congrArg₂ (·+·) (congrArg₂ (·+·) c₀ c₁) c₂)

end Conjectures.Eisenstein
