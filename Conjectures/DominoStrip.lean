module

public import Conjectures.DominoProfiles
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.List.OfFn
public import Mathlib.Data.Fintype.BigOperators

/-! # Counting strips by transfer matrices

Splitting off the first column partitions the tilings by the mask at the
first interior cut. Within each part the first-column choice and the
remaining strip are independent. Iteration gives a matrix product. -/
@[expose] public section
namespace Conjectures.Domino
open Matrix
open scoped Classical BigOperators

def Good {w : ℕ} (flags : Fin w → Bool) (l r : Mask) (v : Fin w → Col) : Prop :=
  (∀ x, Vertical (flags x) (v x)) ∧ Joined l r v

theorem joined_cons {n : ℕ} (c : Col) (v : Fin n → Col) (l r : Mask) :
    Joined l r (Fin.cons (α:=fun _ => Col) c v) ↔
      side c .west=l ∧ Joined (side c .east) r v := by
  have eqs (d : Dir) : (fun i => side (Fin.cons (α:=fun _ => Col) c v i) d) =
      Fin.cons (α:=fun _ => Mask) (side c d) (fun i => side (v i) d) := by
    funext i; induction i using Fin.cases <;> rfl
  simp only [Joined,eqs,← Fin.cons_snoc_eq_snoc_cons,Fin.cons_inj,eq_comm (a:=l)]

theorem good_cons {n : ℕ} (h : Bool) (hs : Fin n → Bool) (c : Col) (v : Fin n → Col)
    (l r : Mask) : Good (Fin.cons (α:=fun _ => Bool) h hs) l r (Fin.cons (α:=fun _ => Col) c v) ↔
      Vertical h c ∧ side c .west=l ∧ Good hs (side c .east) r v := by
  simp only [Good,Fin.forall_fin_succ,Fin.cons_zero,Fin.cons_succ,joined_cons]
  tauto

theorem good_head {n : ℕ} (hs : Fin (n+1) → Bool) (v : Fin (n+1) → Col) (l r : Mask) :
    Good hs l r v ↔ Vertical (hs 0) (v 0) ∧ side (v 0) .west=l ∧
      Good (Fin.tail hs) (side (v 0) .east) r (Fin.tail v) := by
  simpa only [Fin.cons_self_tail] using good_cons (hs 0) (Fin.tail hs) (v 0) (Fin.tail v) l r

noncomputable def splitFirst {n : ℕ} (hs : Fin (n+1) → Bool) (l r : Mask) :
    {v : Fin (n+1) → Col // Good hs l r v} ≃
      Σ q : Mask, {c : Col // ColumnFits (hs 0) l q c} ×
        {v : Fin n → Col // Good (Fin.tail hs) q r v} where
  toFun f :=
    let h := (good_head hs f.1 l r).mp f.2
    ⟨_,⟨f.1 0,h.1,h.2.1,rfl⟩,⟨_,h.2.2⟩⟩
  invFun t :=
    let c := t.2.1
    let v := t.2.2
    ⟨Fin.cons (α:=fun _ => Col) c.val v.val,(good_head ..).mpr (by
      simp only [Fin.cons_zero,Fin.tail_cons]
      exact ⟨c.2.1,c.2.2.1,c.2.2.2.symm ▸ v.2⟩)⟩
  left_inv f := Subtype.ext (Fin.cons_self_tail f.1)
  right_inv := by
    rintro ⟨q,⟨c,hc⟩,⟨v,hv⟩⟩
    obtain ⟨_,_,rfl⟩:=hc
    rfl

def mat (h : Bool) : Matrix Mask Mask ℚ := fun l r => if allowed h l r then 1 else 0

theorem empty_joined (l r : Mask) (v : Fin 0 → Col) : Joined l r v ↔ l=r := by
  constructor
  · intro h; exact congrFun h 0
  · rintro rfl; funext i; fin_cases i; rfl

theorem count_empty (hs : Fin 0 → Bool) (l r : Mask) :
    (Fintype.card {v : Fin 0 → Col // Good hs l r v} : ℚ) = (1 : Matrix Mask Mask ℚ) l r := by
  classical
  rw [Matrix.one_apply]
  split_ifs with h
  · subst r
    norm_cast
    rw [Fintype.card_eq_one_iff]
    exact ⟨⟨Fin.elim0,fun i => i.elim0,(empty_joined ..).mpr rfl⟩,
      fun _ => Subtype.ext (Subsingleton.elim _ _)⟩
  · norm_cast
    rw [Fintype.card_eq_zero_iff]
    exact ⟨fun v => h ((empty_joined ..).mp v.2.2)⟩

theorem strip_count {w : ℕ} (hs : Fin w → Bool) (l r : Mask) :
    (Fintype.card {v : Fin w → Col // Good hs l r v} : ℚ) =
      ((List.ofFn hs).map mat).prod l r := by
  induction w generalizing l with
  | zero => simpa using count_empty hs l r
  | succ n ih =>
    rw [Fintype.card_congr (splitFirst hs l r),Fintype.card_sigma,Nat.cast_sum,List.ofFn_succ,
      List.map_cons,List.prod_cons,Matrix.mul_apply]
    apply Finset.sum_congr rfl
    intro q _
    rw [Fintype.card_prod,Nat.cast_mul,column_card,ih]
    simp only [mat,apply_ite Nat.cast, Nat.cast_one,Nat.cast_zero]
    rfl

noncomputable def columnEquiv (w mid : ℕ) :
    {v : Board w → Dir // Local mid v} ≃
      {c : Fin w → Col // Good (fun x => decide (x.val=mid)) 0 0 c} where
  toFun v := ⟨fun x => pack (fun y => v.1 (x,y)),by
    have ht:= (local_iff (mid:=mid) (fun x : Fin w => pack (fun y => v.1 (x,y)))).mp
      (by simpa only [row_pack,Prod.mk.eta] using v.2)
    exact ⟨ht.1,(joined_iff _).mpr ht.2⟩⟩
  invFun c := ⟨_,(local_iff c.1).mpr ⟨c.2.1,(joined_iff _).mp c.2.2⟩⟩
  left_inv v := by apply Subtype.ext; funext ⟨x,y⟩; exact row_pack _ _
  right_inv c := by apply Subtype.ext; funext x; exact pack_row _

end Conjectures.Domino
