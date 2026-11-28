import Mathlib.Combinatorics.Enumerative.InclusionExclusion
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Sum

/-! # Counting multiple alignments by their empty columns

An alignment of n strings of length r and width j is an ordered choice
of r occupied positions among j for each string. Every column must be used.
Once the positions are chosen, the order of letters in each string determines
all entries of the alignment.
-/

namespace Conjectures.Alignment
open Finset
noncomputable section

abbrev Row (r j : ℕ) := {s : Finset (Fin j) // s.card=r}

def covers (r n j : ℕ) : Finset (Fin n → Row r j) :=
  univ.filter fun rows => ∀ p : Fin j, ∃ i : Fin n, p ∈ (rows i).val

def alignmentCount (r n : ℕ) : ℕ := ∑ j ∈ range (r*n+1), (covers r n j).card

private def missing (r n j : ℕ) (p : Fin j) : Finset (Fin n → Row r j) :=
  univ.filter fun rows => ∀ i, p ∉ (rows i).val

private def allowed (r j : ℕ) (t : Finset (Fin j)) : Finset (Row r j) :=
  univ.filter fun row => row.val ⊆ tᶜ

private theorem card_allowed {r j : ℕ} (t : Finset (Fin j)) :
    (allowed r j t).card = (j-t.card).choose r := by
  let e : Row r j ↪ Finset (Fin j) := ⟨Subtype.val,Subtype.val_injective⟩
  have h : (allowed r j t).map e = tᶜ.powersetCard r := by
    ext s
    simp only [mem_map,allowed,mem_filter,mem_univ,true_and,mem_powersetCard]
    constructor
    · rintro ⟨row,hrow,rfl⟩
      exact ⟨hrow,row.property⟩
    · rintro ⟨hs,hr⟩
      exact ⟨⟨s,hr⟩,hs,rfl⟩
  simpa [Finset.card_compl] using congrArg Finset.card h

private theorem mem_intersections {α β : Type*} [DecidableEq α] [DecidableEq β] [Fintype β]
    (s : Finset α) (S : α → Finset β) (b : β) : b ∈ s.inf S ↔ ∀ i∈s, b∈S i := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.inf_insert,ih]

private theorem count_avoiding {r n j : ℕ} (t : Finset (Fin j)) :
    (t.inf (missing r n j)).card = (j-t.card).choose r ^ n := by
  have h : t.inf (missing r n j) = Fintype.piFinset (fun _ : Fin n => allowed r j t) := by
    ext rows
    simp only [mem_intersections,missing,mem_filter,mem_univ,true_and,
      Fintype.mem_piFinset,allowed]
    constructor
    · intro h i p hp
      exact mem_compl.mpr fun ht => h p ht i hp
    · intro h p hp i hi
      exact mem_compl.mp (h i hi) hp
  rw [h,Fintype.card_piFinset_const,card_allowed]

/-- Inclusion-exclusion over empty columns leaves independent choices of
r-subsets of the remaining positions for all n strings. -/
theorem width_formula (r n j : ℕ) :
    ((covers r n j).card : ℤ) = ∑ u ∈ range (j+1),
      (j.choose u : ℤ)*((-1:ℤ)^u*((j-u).choose r : ℤ)^n) := by
  have h : covers r n j = (univ : Finset (Fin j)).inf (fun p => (missing r n j p)ᶜ) := by
    ext rows
    simp [covers,missing,mem_intersections]
  rw [h,inclusion_exclusion_card_inf_compl]
  simp_rw [count_avoiding,Nat.cast_pow]
  have hsum := sum_powerset_apply_card (x := (univ : Finset (Fin j)))
    (fun u => (-1:ℤ)^u*((j-u).choose r : ℤ)^n)
  simpa only [card_univ,Fintype.card_fin,nsmul_eq_mul] using hsum

theorem width_zero {r n j : ℕ} (hj : r*n<j) : (covers r n j).card=0 := by
  apply card_eq_zero.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro rows hrows
  have hcov := (mem_filter.mp hrows).2
  have hu : univ.biUnion (fun i : Fin n => (rows i).val) = univ := by
    ext p
    simp [hcov p]
  have h := card_biUnion_le (s := (univ : Finset (Fin n))) (t := fun i => (rows i).val)
  rw [hu] at h
  simp only [card_univ,Fintype.card_fin,(rows _).property,sum_const,
    smul_eq_mul] at h
  rw [Nat.mul_comm n r] at h
  omega

/-- Increasing the maximum allowed width beyond rn adds no alignments. -/
theorem count_to {r n J : ℕ} (hJ : r*n≤J) :
    ∑ j ∈ range (J+1), (covers r n j).card = alignmentCount r n := by
  symm
  apply sum_subset
  · exact range_mono (by omega)
  · intro j _ hj
    apply width_zero
    simpa using hj

end
end Conjectures.Alignment
