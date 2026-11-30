import Conjectures.SymplecticWalkCells
import Mathlib.Algebra.BigOperators.Field

/-! The two Weyl dimensions as a tableau count and an odd Vandermonde quotient. -/
namespace Conjectures.SymplecticWalk
open Finset
noncomputable section

abbrev Shape (n k : ℕ) := Fin n → Fin (k+1)

def height {n k : ℕ} (p : Path n k) : Shape n k := fun i =>
  ⟨(columns p i).card, by have h := Finset.card_le_univ (columns p i); simpa using Nat.lt_succ_of_le h⟩

def rectangle (n k : ℕ) : Finset (Shape n k) := by
  classical
  exact univ.filter Monotone

lemma height_full {n k : ℕ} (p : Path n k) (i : Fin n) :
    (height p i).val = countAt p k i := by
  rw [column_count]
  change (columns p i).card = _
  rw [Finset.filter_eq_self.mpr (fun j _ => j.isLt)]

lemma height_mem {n k : ℕ} {p : Path n k} (hp : orderedCells p) : height p ∈ rectangle n k := by
  classical
  apply mem_filter.mpr
  refine ⟨mem_univ _,?_⟩
  intro i j hij
  change (height p i).val ≤ (height p j).val
  rw [height_full,height_full]
  exact (entries_iff p).mp hp k (le_refl _) hij

/-- The transpose shape has one column of height λᵢ for each row of λ, indexed
from right to left. Its GL(k) dimension counts ordinary semistandard tableaux. -/
def glTranspose {n k : ℕ} (lam : Shape n k) : ℕ := by
  classical
  exact (univ.filter (fun p : Path n k => orderedCells p ∧ height p=lam)).card

def base (n : ℕ) : ℚ := oddDet (fun i => (start n i:ℚ))

def numerator {n k : ℕ} (lam : Shape n k) : ℚ :=
  oddDet (fun i => (start n i + (lam i).val : ℕ))

/-- Type-C Weyl dimension formula, with uᵢ=i+1+λᵢ in increasing order. -/
def spDimension {n k : ℕ} (lam : Shape n k) : ℚ := numerator lam / base n

lemma numerator_end {n k : ℕ} (p : Path n k) :
    numerator (height p) = oddDet (fun i => (endpoint k (start n) p i : ℚ)) := by
  unfold numerator
  congr 1
  funext i
  rw [height_full,endpoint_eq]

lemma sum_by_tableaux (n k : ℕ) :
    (∑ lam ∈ rectangle n k, (glTranspose lam : ℚ) * spDimension lam) =
    walkSum k (start n) / base n := by
  classical
  unfold glTranspose
  simp only [Finset.card_filter,Nat.cast_sum,Nat.cast_ite,Nat.cast_one,Nat.cast_zero,Finset.sum_mul]
  rw [Finset.sum_comm]
  unfold walkSum
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro p _
  by_cases h : orderedCells p
  · have hl := (tableau_legal p).mp ((entries_iff p).mp h)
    rw [if_pos hl]
    rw [Finset.sum_eq_single (height p)]
    · simp [h,spDimension,numerator_end]
    · intro a _ ha
      simp [Ne.symm ha]
    · exact fun hbad => (hbad (height_mem h)).elim
  · have hl : ¬ legal k (start n) p := fun e => h ((entries_iff p).mpr ((tableau_legal p).mpr e))
    simp [h,hl]

end
end Conjectures.SymplecticWalk
