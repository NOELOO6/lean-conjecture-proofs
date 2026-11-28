module

public import Conjectures.RookBoard
public import Conjectures.PathMatchings
public import Mathlib.Data.Finset.Sum
public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma

/-! # Evaluating boards whose forbidden cells form two paths

The indexing of the forbidden cells is faithful. Within each component,
two cells attack each other precisely when their edge indices differ by
one. The signed factorial sum therefore factors into two path sums.
-/

@[expose] public section
namespace Conjectures.Rook.Path
open Finset
open scoped Classical
noncomputable section

abbrev Idx := ℕ ⊕ ℕ
def successor : Idx → Idx := Sum.map Nat.succ Nat.succ
def edges (a b : ℕ) : Finset Idx := (range (a-1)).disjSum (range (b-1))

theorem succ_ne (x : Idx) : successor x≠x := by cases x <;> simp [successor]

theorem sparse_sides (s : Finset Idx) :
    (∀ i∈s, successor i∉s) ↔ Sparse s.toLeft ∧ Sparse s.toRight := by
  constructor
  · intro h
    exact ⟨fun i hi => by simpa [successor] using h (.inl i) (mem_toLeft.mp hi),
      fun i hi => by simpa [successor] using h (.inr i) (mem_toRight.mp hi)⟩
  · rintro ⟨hl,hr⟩ (i|i) hi
    · simpa only [successor,Sum.map_inl,← mem_toLeft] using hl i (mem_toLeft.mpr hi)
    · simpa only [successor,Sum.map_inr,← mem_toRight] using hr i (mem_toRight.mpr hi)

def Neighbors {α : Type*} (e : Finset Idx) (r c : Idx → α) : Prop :=
  ∀ i∈e, ∀ j∈e, i≠j →
    (r i=r j ∨ c i=c j ↔ successor i=j ∨ successor j=i)

theorem compatible_iff {α : Type*} {e s : Finset Idx} {r c : Idx → α}
    (hn : Neighbors e r c) (hs : s⊆e) :
    compatible r c s ↔ Sparse s.toLeft ∧ Sparse s.toRight := by
  rw [← sparse_sides]
  constructor
  · rintro ⟨hr,hc⟩ i hi hj
    have hh := (hn i (hs hi) _ (hs hj) (succ_ne i).symm).mpr (Or.inl rfl)
    rcases hh with h|h
    · exact (succ_ne i) (hr hi hj h).symm
    · exact (succ_ne i) (hc hi hj h).symm
  · intro h
    have inj (i j : Idx) (hi : i∈s) (hj : j∈s) :
        r i=r j ∨ c i=c j → i=j := by
      intro hh
      by_contra he
      rcases (hn i (hs hi) j (hs hj) he).mp hh with e'|e'
      · exact h i hi (e' ▸ hj)
      · exact h j hj (e' ▸ hi)
    exact ⟨fun _ hi _ hj e => inj _ _ hi hj (Or.inl e),
      fun _ hi _ hj e => inj _ _ hi hj (Or.inr e)⟩

theorem matching_family {α : Type*} (a b : ℕ) {r c : Idx → α}
    (hn : Neighbors (edges a b) r c) :
    (edges a b).powerset.filter (compatible r c)=
      ((family a) ×ˢ (family b)).image (fun p => p.1.disjSum p.2) := by
  ext s
  simp only [mem_filter,mem_powerset,mem_image,mem_product]
  constructor
  · rintro ⟨hs,hc⟩
    obtain ⟨hl,hr⟩ := (compatible_iff hn hs).mp hc
    have hsub := Finset.subset_disjSum.mp hs
    refine ⟨(s.toLeft,s.toRight),⟨family_iff.mpr ⟨?_,hl⟩,family_iff.mpr ⟨?_,hr⟩⟩,
      toLeft_disjSum_toRight⟩
    · exact fun _ hi => mem_range.mp (hsub.1 hi)
    · exact fun _ hi => mem_range.mp (hsub.2 hi)
  · rintro ⟨⟨l,t⟩,⟨hl,ht⟩,rfl⟩
    obtain ⟨h₁,h₂⟩ := family_iff.mp hl
    obtain ⟨h₃,h₄⟩ := family_iff.mp ht
    have hs : l.disjSum t ⊆ edges a b := by
      apply Finset.subset_disjSum.mpr
      simpa only [toLeft_disjSum,toRight_disjSum] using
        And.intro (show l⊆range (a-1) from fun _ h => mem_range.mpr (h₁ _ h))
          (show t⊆range (b-1) from fun _ h => mem_range.mpr (h₃ _ h))
    exact ⟨hs,(compatible_iff hn hs).mpr (by simpa using And.intro h₂ h₄)⟩

def signedFact (N j : ℕ) : ℤ := (-1:ℤ)^j*(N-j).factorial

theorem board_eval {α : Type*} [Fintype α] [DecidableEq α]
    (a b : ℕ) (r c : Idx → α)
    (hi : Set.InjOn (fun i => (r i,c i)) (edges a b))
    (hn : Neighbors (edges a b) r c) :
    ((avoiding (edges a b) r c).card:ℤ)=pair a b (signedFact (Fintype.card α)) := by
  rw [inclusion _ _ _ hi,matching_family a b hn,sum_image]
  · rw [Finset.sum_product]
    simp [pair,eval,signedFact,card_disjSum]
  · intro x _ y _ h
    exact Prod.ext (Finset.disjSum_inj.mp h).1 (Finset.disjSum_inj.mp h).2

end
end Conjectures.Rook.Path
