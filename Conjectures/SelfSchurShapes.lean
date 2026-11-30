import Conjectures.SelfSchurBeta

/-! In a square, transposing a diagram reverses its boundary and exchanges its steps. -/
namespace Conjectures.SelfSchur
open Finset Conjectures.StirlingMinors
noncomputable section

def transpose {n : ℕ} (s : Diagram n) : Diagram n :=
  ⟨s.valᶜ.map Fin.revPerm.toEmbedding, by simp [Finset.card_compl,s.property]⟩

lemma mem_transpose {n : ℕ} (s : Diagram n) (r : Slot n) :
    r ∈ (transpose s).val ↔ r.rev ∉ s.val := by
  simp [transpose,Finset.mem_map_equiv,Fin.revPerm_symm]

def boundaryCell {n : ℕ} (s : Diagram n) (r c : Slot n) : Prop :=
  r ∈ s.val ∧ c ∉ s.val ∧ c < r

theorem transpose_cells {n : ℕ} (s : Diagram n) (r c : Slot n) :
    boundaryCell (transpose s) c.rev r.rev ↔ boundaryCell s r c := by
  simp [boundaryCell,mem_transpose,Fin.rev_lt_rev,and_left_comm]

lemma rev_low {n : ℕ} (i : Fin n) : (low i).rev = high i := by
  apply Fin.ext
  simp [low,high,Fin.val_rev]
  omega

lemma rev_high {n : ℕ} (i : Fin n) : (high i).rev = low i := by rw [← rev_low,Fin.rev_rev]

theorem fixed_iff {n : ℕ} (s : Diagram n) : transpose s = s ↔ selfConjugate s := by
  constructor
  · intro h i
    have hh := mem_transpose s (low i)
    rwa [h,rev_low] at hh
  · intro h
    apply Subtype.ext
    ext r
    rw [mem_transpose]
    refine Fin.addCases (fun i => ?_) (fun i => ?_) r
    · change (low i).rev ∉ s.val ↔ low i ∈ s.val
      rw [rev_low]
      exact (h i).symm
    · have hv : Fin.natAdd n i = high i.rev := by simp [high]
      rw [hv,rev_high]
      exact not_iff_comm.mp (h i.rev).symm

end
end Conjectures.SelfSchur
