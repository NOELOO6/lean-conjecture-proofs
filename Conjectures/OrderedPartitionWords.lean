module

public import Mathlib.Data.List.Pairwise
public import Mathlib.Data.Finset.Basic

/-! # The block-label words of Wiseman's ordered partitions

Write down the block labels of the elements in decreasing order.
For a pair of positions, the label of the smaller element is at most
one greater than the label of the larger. In a prefix built in increasing
element order, the only smaller label that may still be missing is the
one immediately below the maximum.
-/

@[expose] public section
namespace Conjectures.OrderedPartition
noncomputable section

def high : List ℕ → ℕ
  | [] => 0
  | x::w => max x (high w)

theorem le_high {w : List ℕ} {x : ℕ} (hx : x∈w) : x≤high w := by
  induction w with
  | nil => simp at hx
  | cons a w ih =>
    rcases List.mem_cons.mp hx with rfl|h
    · exact le_max_left _ _
    · exact (ih h).trans (le_max_right ..)

theorem high_mem {w : List ℕ} (hw : w≠[]) : high w∈w := by
  induction w with
  | nil => contradiction
  | cons a w ih =>
    by_cases h : high w≤a
    · simp [high,max_eq_left h]
    · have hn : w≠[] := by rintro rfl; simp [high] at h
      exact List.mem_cons_of_mem _ (by simpa [high,max_eq_right (le_of_not_ge h)] using ih hn)

def ordered (w : List ℕ) := w.Pairwise (fun b a => a≤b+1)
def full (w : List ℕ) := ∀ j≤high w, j∈w
def admissible (w : List ℕ) := ordered w ∧ ∀ j, j+1<high w → j∈w

theorem ordered_cons {x : ℕ} {w : List ℕ} : ordered (x::w) ↔ ordered w ∧ high w≤x+1 := by
  rw [ordered,List.pairwise_cons]
  constructor
  · rintro ⟨h,hw⟩
    by_cases hn : w=[]
    · simp [hn,high,ordered]
    · exact ⟨hw,h _ (high_mem hn)⟩
  · rintro ⟨hw,h⟩
    exact ⟨fun j hj => (le_high hj).trans h,hw⟩

theorem full_iff {w : List ℕ} (hw : w≠[]) (ha : admissible w) :
    full w ↔ high w=0 ∨ high w-1∈w := by
  constructor
  · intro h
    exact Or.inr (h _ (by omega))
  · intro h j hj
    by_cases he : j=high w
    · exact he ▸ high_mem hw
    · rcases h with h|h
      · omega
      · by_cases e : j=high w-1
        · exact e ▸ h
        · exact ha.2 j (by omega)

theorem admissible_cons {w : List ℕ} (hw : w≠[]) (x : ℕ) :
    admissible (x::w) ↔ admissible w ∧ high w≤x+1 ∧ x≤high w+2 ∧ (high w<x → full w) := by
  constructor
  · rintro ⟨ho,hfill⟩
    obtain ⟨ho,hlo⟩ := ordered_cons.mp ho
    have ha : admissible w := by
      refine ⟨ho,fun j hj => ?_⟩
      have e := hfill j (lt_of_lt_of_le hj (le_max_right x (high w)))
      exact (List.mem_cons.mp e).resolve_left (by omega)
    have hi : x≤high w+2 := by
      by_contra! h
      have e := hfill (high w+1) (lt_of_lt_of_le (by omega) (le_max_left x (high w)))
      rcases List.mem_cons.mp e with h'|h'
      · omega
      · have := le_high h'; omega
    refine ⟨ha,hlo,hi,fun hx j hj => ?_⟩
    by_cases e : j=high w
    · exact e ▸ high_mem hw
    · have e' := hfill j (lt_of_lt_of_le (by omega) (le_max_left x (high w)))
      exact (List.mem_cons.mp e').resolve_left (by omega)
  · rintro ⟨ha,hlo,hi,hfull⟩
    refine ⟨ordered_cons.mpr ⟨ha.1,hlo⟩,fun j hj => ?_⟩
    change j+1<max x (high w) at hj
    by_cases h : high w<x
    · rw [max_eq_left h.le] at hj
      exact List.mem_cons_of_mem _ (hfull h j (by omega))
    · rw [max_eq_right (le_of_not_gt h)] at hj
      exact List.mem_cons_of_mem _ (ha.2 j hj)

end
end Conjectures.OrderedPartition
