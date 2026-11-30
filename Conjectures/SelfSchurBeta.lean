import Mathlib
import Conjectures.RectangularCauchyBinet

/-! Reflection of the beta set encodes transposition in a square. -/
namespace Conjectures.SelfSchur
open Finset
open Conjectures.StirlingMinors
noncomputable section

abbrev Slot (n : ℕ) := Fin (n+n)
abbrev Diagram (n : ℕ) := Selection (n+n) n

def color {n : ℕ} (r : Slot n) : Fin n := Fin.addCases id Fin.rev r

def low {n : ℕ} (i : Fin n) : Slot n := Fin.castAdd n i
def high {n : ℕ} (i : Fin n) : Slot n := Fin.natAdd n i.rev

lemma color_low {n : ℕ} (i : Fin n) : color (low i) = i := by simp [color,low]
lemma color_high {n : ℕ} (i : Fin n) : color (high i) = i := by unfold color high; rw [Fin.addCases_right,Fin.rev_rev]

def mask {n : ℕ} (s : Diagram n) : Fin n →₀ ℕ :=
  ∑ r ∈ s.val, Finsupp.single (color r) 1

def ones (n : ℕ) : Fin n →₀ ℕ := ∑ j : Fin n, Finsupp.single j 1

def selfConjugate {n : ℕ} (s : Diagram n) : Prop :=
  ∀ i : Fin n, low i ∈ s.val ↔ high i ∉ s.val

noncomputable instance {n : ℕ} (s : Diagram n) : Decidable (selfConjugate s) := Classical.propDecidable _

lemma mask_apply {n : ℕ} (s : Diagram n) (i : Fin n) :
    mask s i = (if low i ∈ s.val then 1 else 0) + (if high i ∈ s.val then 1 else 0) := by
  classical
  have split (f : Slot n → ℕ) :
      (∑ r ∈ s.val, f r) = ∑ r : Slot n, if r ∈ s.val then f r else 0 := by
    rw [← Finset.sum_filter]
    simp
  rw [mask,Finsupp.finsetSum_apply,split,Fin.sum_univ_add]
  simp_rw [show ∀ a : Fin n, color (Fin.castAdd n a) = a from color_low]
  have hc (a : Fin n) : color (Fin.natAdd n a) = a.rev := by unfold color; rw [Fin.addCases_right]
  simp_rw [hc]
  rw [← Equiv.sum_comp (Fin.revPerm (n:=n)) (fun a : Fin n =>
      if Fin.natAdd n a ∈ s.val then (Finsupp.single a.rev 1 : Fin n →₀ ℕ) i else 0)]
  simp only [Fin.revPerm_apply,Fin.rev_rev]
  congr 1
  · rw [Finset.sum_eq_single i]
    · by_cases hh : Fin.castAdd n i ∈ s.val <;> simp [low,hh]
    · intro a _ ha
      simp [ha]
    · simp
  · rw [Finset.sum_eq_single i]
    · by_cases hh : high i ∈ s.val <;> simp_all [high]
    · intro a _ ha
      simp [ha]
    · simp

lemma ones_apply (n : ℕ) (i : Fin n) : ones n i = 1 := by simp [ones,Finsupp.finsetSum_apply,Finsupp.single_apply]

lemma mask_iff {n : ℕ} (s : Diagram n) : mask s = ones n ↔ selfConjugate s := by
  classical
  constructor
  · intro h i
    have hh := congrArg (fun v : Fin n →₀ ℕ => v i) h
    simp only [mask_apply,ones_apply] at hh
    by_cases a : low i ∈ s.val <;> by_cases b : high i ∈ s.val <;> simp_all
  · intro h
    ext i
    have hi := h i
    rw [mask_apply,ones_apply]
    by_cases a : low i ∈ s.val <;> by_cases b : high i ∈ s.val <;> simp_all

end
end Conjectures.SelfSchur
