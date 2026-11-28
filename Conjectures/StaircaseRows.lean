module

public import Conjectures.StaircasePlacements

/-! # Rotating the staircase after deleting an occupied row

Compressing the symbols above k+1 gives two rows of capacity k. Moving
the first one to the end produces the previous staircase with its last
entry bounded by k. This yields the Aitken triangle recurrence.
-/

@[expose] public section
namespace Conjectures.Superprimorial
noncomputable section

def cap (n k : ℕ) : Fin (n+1) → ℕ := Fin.lastCases k fun i => i.val

def capEquiv {n k : ℕ} (hk : k≤n) : Partial n k ≃ Placement (cap n k) := by
  let f (v : Partial n k) : Placement (cap n k) := ⟨v.1.val,by
    intro i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simpa [cap] using v.2
    · simpa [cap] using v.1.bounded j.castSucc,v.1.unique⟩
  let g (v : Placement (cap n k)) : Partial n k := by
    refine ⟨⟨v.val,?_,v.unique⟩,?_⟩
    · intro i
      refine Fin.lastCases ?_ (fun j => ?_) i
      · exact (by simpa [cap] using v.bounded (Fin.last n) : v.val (Fin.last n)≤k).trans hk
      · simpa [cap] using v.bounded j.castSucc
    · simpa [cap] using v.bounded (Fin.last n)
  exact ⟨f,g,fun _ => rfl,fun _ => rfl⟩

def reindex {ι κ : Type*} (c : ι → ℕ) (c' : κ → ℕ) (e : κ ≃ ι)
    (he : ∀ j, c (e j)=c' j) : Placement c ≃ Placement c' where
  toFun v := ⟨fun j => v.val (e j),fun j => (v.bounded _).trans_eq (he j),
    fun _ _ h h' => e.injective (v.unique _ _ h h')⟩
  invFun v := ⟨fun i => v.val (e.symm i),fun i => by simpa [← he] using v.bounded (e.symm i),
    fun _ _ h h' => e.symm.injective (v.unique _ _ h h')⟩
  left_inv v := by apply Placement.ext; funext i; simp
  right_inv v := by apply Placement.ext; funext i; simp

def rotation {n k : ℕ} (hk : k≤n) :
    Placement (fun i : Fin (n+1) => down k i.val) ≃ Placement (cap n k) := by
  let p : Fin (n+1) := ⟨k,by omega⟩
  let e := (finSuccEquiv' (Fin.last n)).trans (finSuccEquiv' p).symm
  apply reindex _ _ e
  intro i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · simp [e,p,cap,down]
  · have hj : j.castSucc < Fin.last n := Fin.castSucc_lt_last j
    change down k (e j.castSucc).val=_
    simp only [e,Equiv.trans_apply,finSuccEquiv'_below hj,finSuccEquiv'_symm_some,
      cap,Fin.lastCases_castSucc]
    by_cases h : j.castSucc < p
    · rw [Fin.succAbove_of_castSucc_lt _ _ h]
      have : j.val<k := h
      simp [down,this.le]
    · rw [Fin.succAbove_of_le_castSucc _ _ (le_of_not_gt h)]
      have : k≤j.val := le_of_not_gt h
      simp [down,show ¬j.val+1≤k by omega]

def fullEquiv (n : ℕ) : Partial n n ≃ Board n where
  toFun := Subtype.val
  invFun v := ⟨v,v.bounded (Fin.last n)⟩
  left_inv _ := rfl
  right_inv _ := rfl

def avoidZeroEquiv (n : ℕ) : Avoid n 0 ≃ Board n where
  toFun := Subtype.val
  invFun v := ⟨v,fun h => (h rfl).elim⟩
  left_inv _ := rfl
  right_inv _ := rfl

def partialSplit (n k : ℕ) : Partial n (k+1) ≃ Partial n k ⊕ Exact n (k+1) where
  toFun v := if h : v.1.val (Fin.last n)≤k then .inl ⟨v.1,h⟩ else
    .inr ⟨v.1,by have := v.2; omega⟩
  invFun s := s.elim (fun v => ⟨v.1,v.2.trans (by omega)⟩) (fun v => ⟨v.1,v.2.le⟩)
  left_inv v := by by_cases h : v.1.val (Fin.last n)≤k <;> simp [h]
  right_inv s := by
    rcases s with v|v
    · simp [v.2]
    · simp [v.2]

def zeroPartial (n : ℕ) : Partial n 0 ≃ Exact n 0 where
  toFun v := ⟨v.1,Nat.eq_zero_of_le_zero v.2⟩
  invFun v := ⟨v.1,v.2.le⟩
  left_inv _ := rfl
  right_inv _ := rfl

def row (n k : ℕ) := Nat.card (Exact n k)
def total (n k : ℕ) := Nat.card (Partial n k)

theorem row_zero (n : ℕ) : row (n+1) 0=total n n :=
  Nat.card_congr (((removeEquiv (Nat.zero_le _)).trans (avoidZeroEquiv n)).trans (fullEquiv n).symm)

theorem row_succ {n k : ℕ} (hk : k≤n) : row (n+1) (k+1)=total n k :=
  Nat.card_congr ((((removeEquiv (Nat.succ_le_succ hk)).trans (gapEquiv n k)).trans
    (rotation hk)).trans (capEquiv hk).symm)

theorem total_zero (n : ℕ) : total n 0=row n 0 := Nat.card_congr (zeroPartial n)

theorem total_succ (n k : ℕ) : total n (k+1)=total n k+row n (k+1) := by
  rw [total,Nat.card_congr (partialSplit n k),Nat.card_sum]
  rfl

theorem total_origin : total 0 0=1 := by
  apply Nat.card_eq_one_iff_exists.mpr
  let z : Board 0 := ⟨fun _ => 0,fun _ => Nat.zero_le _,fun _ _ h => (h rfl).elim⟩
  refine ⟨⟨z,by exact le_rfl⟩,?_⟩
  intro v
  apply Subtype.ext
  apply Placement.ext
  funext i
  have := v.1.bounded i
  have hi : i.val=0 := by omega
  change v.1.val i=0
  omega

end
end Conjectures.Superprimorial
