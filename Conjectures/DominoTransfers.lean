module

public import Conjectures.DominoStrip

/-! # Sparse transfer tables for the five rows

Bit zero denotes the bottom row. Each list contains the possible outgoing
masks for one incoming mask. The two finite certificates compare every
entry with the upward reconstruction of the actual column. -/
@[expose] public section
namespace Conjectures.Domino
open Matrix

def ordinary (p : Mask) : List Mask :=
  match p.val with
  | 0 => [1, 4, 7, 16, 19, 25, 28, 31]
  | 1 => [0, 6, 18, 24, 30]
  | 2 => [5, 17, 29]
  | 3 => [4, 16, 28]
  | 4 => [0, 3, 24, 27]
  | 5 => [2, 26]
  | 6 => [1, 25]
  | 7 => [0, 24]
  | 8 => [17, 20, 23]
  | 9 => [16, 22]
  | 10 => [21]
  | 11 => [20]
  | 12 => [16, 19]
  | 13 => [18]
  | 14 => [17]
  | 15 => [16]
  | 16 => [0, 3, 9, 12, 15]
  | 17 => [2, 8, 14]
  | 18 => [1, 13]
  | 19 => [0, 12]
  | 20 => [8, 11]
  | 21 => [10]
  | 22 => [9]
  | 23 => [8]
  | 24 => [1, 4, 7]
  | 25 => [0, 6]
  | 26 => [5]
  | 27 => [4]
  | 28 => [0, 3]
  | 29 => [2]
  | 30 => [1]
  | 31 => [0]
  | _ => []

def punctured (p : Mask) : List Mask :=
  match p.val with
  | 0 => [0, 3, 24, 27]
  | 1 => [2, 26]
  | 2 => [1, 25]
  | 3 => [0, 24]
  | 8 => [16, 19]
  | 9 => [18]
  | 10 => [17]
  | 11 => [16]
  | 16 => [8, 11]
  | 17 => [10]
  | 18 => [9]
  | 19 => [8]
  | 24 => [0, 3]
  | 25 => [2]
  | 26 => [1]
  | 27 => [0]
  | _ => []

def neighbors (h : Bool) (p : Mask) := if h then punctured p else ordinary p

theorem neighbors_spec (h : Bool) (p : Mask) : ∀ q : Mask,
    allowed h p q=true ↔ q ∈ neighbors h p := by
  simp only [legal_iff]
  cases h <;> fin_cases p <;> decide

theorem neighbors_nodup (h : Bool) (p : Mask) : (neighbors h p).Nodup := by
  cases h <;> fin_cases p <;> decide

theorem neighbors_symmetric (h : Bool) (p : Mask) : ∀ q : Mask,
    q ∈ neighbors h p ↔ p ∈ neighbors h q := by
  cases h <;> fin_cases p <;> decide

theorem mat_transpose (h : Bool) : (mat h)ᵀ=mat h := by
  ext p q
  simp only [Matrix.transpose_apply,mat]
  exact if_congr ((neighbors_spec h q p).trans
    ((neighbors_symmetric h q p).trans (neighbors_spec h p q).symm)) rfl rfl

theorem sparse_mulVec (h : Bool) (u : Mask → ℚ) (p : Mask) :
    (mat h *ᵥ u) p=((neighbors h p).map u).sum := by
  classical
  rw [← List.sum_toFinset u (neighbors_nodup h p)]
  have hs : (neighbors h p).toFinset=Finset.univ.filter (fun q => allowed h p q=true) := by
    ext q; simp [neighbors_spec]
  rw [hs,Finset.sum_filter]
  unfold Matrix.mulVec dotProduct
  apply Finset.sum_congr rfl
  intro q _
  by_cases hh : allowed h p q=true <;> simp [mat,hh]

end Conjectures.Domino
