import Conjectures.SymplecticWalkTableaux

/-! Ordinary row-weak, column-strict tableau entries, read in increasing order down each column. -/
namespace Conjectures.SymplecticWalk
open Finset
noncomputable section

lemma rank_lt {k : ℕ} (s : Finset (Fin k)) (r : Fin s.card) (t : ℕ) :
    (s.orderEmbOfFin rfl r).val < t ↔ r.val < (s.filter fun a => a.val<t).card := by
  classical
  let S := univ.filter (fun i : Fin s.card => (s.orderEmbOfFin rfl i).val < t)
  have hcard : S.card = (s.filter fun a => a.val<t).card := by
    apply Finset.card_bij (fun i _ => s.orderEmbOfFin rfl i)
    · intro i hi
      exact mem_filter.mpr ⟨s.orderEmbOfFin_mem rfl i,(mem_filter.mp hi).2⟩
    · intro i _ j _ e
      exact (s.orderEmbOfFin rfl).injective e
    · intro a ha
      let a' : s := ⟨a,(mem_filter.mp ha).1⟩
      let i := (s.orderIsoOfFin rfl).symm a'
      have eq : s.orderEmbOfFin rfl i = a := congrArg Subtype.val ((s.orderIsoOfFin rfl).apply_symm_apply a')
      exact ⟨i,mem_filter.mpr ⟨mem_univ _,by rw [eq]; exact (mem_filter.mp ha).2⟩,eq⟩
  rw [← hcard]
  constructor
  · intro h
    have sub : Iic r ⊆ S := by
      intro i hi
      apply mem_filter.mpr
      exact ⟨mem_univ _,lt_of_le_of_lt ((s.orderEmbOfFin rfl).monotone (mem_Iic.mp hi)) h⟩
    have hc := card_le_card sub
    rw [Fin.card_Iic] at hc
    omega
  · intro h
    by_contra hh
    have sub : S ⊆ Iio r := by
      intro i hi
      apply mem_Iio.mpr
      by_contra hn
      have hle := (s.orderEmbOfFin rfl).monotone (le_of_not_gt hn)
      exact hh (lt_of_le_of_lt hle (mem_filter.mp hi).2)
    have hc := card_le_card sub
    rw [Fin.card_Iio] at hc
    omega

/-- Columns run right to left. Within each column its entries are the strictly
increasing enumeration of a set. In every row a cell to the left is at most
the cell to its right, and every cell has all of its left neighbors. -/
def orderedCells {n k : ℕ} (p : Path n k) : Prop :=
  ∀ i j : Fin n, i ≤ j → ∀ r : Fin (columns p i).card,
    ∃ h : r.val < (columns p j).card,
      (columns p j).orderEmbOfFin rfl ⟨r.val,h⟩ ≤ (columns p i).orderEmbOfFin rfl r

lemma entries_iff {n k : ℕ} (p : Path n k) : orderedCells p ↔ tableau p := by
  classical
  constructor
  · intro ord t ht i j hij
    rw [column_count,column_count]
    let s := columns p i
    let u := columns p j
    let a := (s.filter (fun z => z.val<t)).card
    change a ≤ (u.filter _).card
    by_cases ha : a=0
    · simp [ha]
    have le : a ≤ s.card := card_le_card (filter_subset _ _)
    let r : Fin s.card := ⟨a-1,by omega⟩
    have hsmall : (s.orderEmbOfFin rfl r).val < t := (rank_lt s r t).mpr (by change a-1 < a; omega)
    obtain ⟨hr,hord⟩ := ord i j hij r
    have hu : ((u.orderEmbOfFin rfl) ⟨r.val,hr⟩).val < t := lt_of_le_of_lt hord hsmall
    have bound := (rank_lt u ⟨r.val,hr⟩ t).mp hu
    change a-1 < (u.filter _).card at bound
    omega
  · intro tab i j hij r
    let s := columns p i
    let u := columns p j
    let t := (s.orderEmbOfFin rfl r).val+1
    have ht : t ≤ k := by have := (s.orderEmbOfFin rfl r).isLt; dsimp [t]; omega
    have hs := (rank_lt s r t).mp (by exact Nat.lt_succ_self _)
    have hm := tab t ht hij
    rw [column_count,column_count] at hm
    have hu : r.val < (u.filter fun z => z.val<t).card := lt_of_lt_of_le hs hm
    have hr : r.val < u.card := lt_of_lt_of_le hu (card_le_card (filter_subset _ _))
    refine ⟨hr,?_⟩
    have hsmall := (rank_lt u ⟨r.val,hr⟩ t).mpr hu
    exact Nat.lt_succ_iff.mp hsmall

end
end Conjectures.SymplecticWalk
