module

public import Conjectures.DominoStrip
public import Mathlib.Data.Fintype.EquivFin

/-! # The centered board as a matrix product

The left and right halves each contain the same number of ordinary columns.
The intervening column has its middle row occupied by the unique hole. -/
@[expose] public section
namespace Conjectures.Domino
open Matrix
open scoped Classical BigOperators

abbrev Cell (n m : ℕ) := Fin (2 * n + 1) × Fin (2 * m + 1)

/-- The central cell `(n, m)` of the board. -/
def center (n m : ℕ) : Cell n m :=
  (⟨n, by omega⟩, ⟨m, by omega⟩)

/-- Two cells are orthogonally adjacent (share an edge). -/
def Adj {n m : ℕ} (p q : Cell n m) : Prop :=
  (p.1 = q.1 ∧ ((p.2 : ℕ) + 1 = q.2 ∨ (q.2 : ℕ) + 1 = p.2)) ∨
    (p.2 = q.2 ∧ ((p.1 : ℕ) + 1 = q.1 ∨ (q.1 : ℕ) + 1 = p.1))

/-- `T n m`: the number of domino tilings of the `(2n+1) X (2m+1)` board with the central square free,
counted via partner maps. -/
noncomputable def T (n m : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun f : Cell n m → Cell n m =>
    f (center n m) = center n m ∧
      ∀ c, c ≠ center n m → Adj c (f c) ∧ f (f c) = c)).card


theorem matching_card (m : ℕ) :
    T m 2 = Fintype.card {f : Board (2*m+1) → Board (2*m+1) // Tiling m f} := by
  classical
  unfold T
  rw [Fintype.card_of_subtype]
  intro f
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  have center_iff (p : Cell m 2) : IsHole m p ↔ p=center m 2 := by
    simp [IsHole,center,Prod.ext_iff,Fin.ext_iff]
  constructor
  · rintro ⟨hc,hn⟩ p
    constructor
    · intro hp; rwa [(center_iff p).mp hp]
    · intro hp; exact hn p (fun he => hp ((center_iff p).mpr he))
  · intro hf
    refine ⟨(hf (center m 2)).1 ((center_iff _).mpr rfl),fun p hp => ?_⟩
    exact (hf p).2 (fun hh => hp ((center_iff p).mp hh))

theorem flag_list (m : ℕ) :
    (List.ofFn fun x : Fin (2*m+1) => decide (x.val=m)) =
      List.replicate m false ++ [true] ++ List.replicate m false := by
  apply List.ext_getElem
  · simp; omega
  · intro i hi hj
    simp only [List.getElem_ofFn]
    by_cases hl : i < m
    · rw [List.getElem_append_left (by simp; omega),List.getElem_append_left (by simpa using hl)]
      simp [show i≠m by omega]
    by_cases he : i=m
    · subst i; rw [List.getElem_append_left (by simp)]
      rw [List.getElem_append_right (by simp)]
      simp
    · rw [List.getElem_append_right (by simp; omega)]
      simp [he]

def blocks (m : ℕ) : Matrix Mask Mask ℚ := mat false ^ m * mat true * mat false ^ m

theorem board_count (m : ℕ) : (T m 2 : ℚ) = blocks m 0 0 := by
  rw [matching_card,Fintype.card_congr (tilingEquiv _ _),Fintype.card_congr (columnEquiv _ _),
    strip_count,flag_list]
  simp [blocks,List.prod_append,mul_assoc]

end Conjectures.Domino
