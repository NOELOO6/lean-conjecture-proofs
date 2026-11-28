import Mathlib.Data.List.OfFn
import Mathlib.Data.List.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring

/-! # Counting distinct nonempty contiguous subwords

A window is determined by its last position and a first position at most
that large. Its list of letters includes both ends. Renaming letters
injectively preserves the complexity, and a word with all letters
distinct attains the total number of windows.
-/

namespace Conjectures.Subword
open Finset
variable {n : ℕ} {α β : Type*}

abbrev Window (n : ℕ) := (last : Fin n) × Fin (last.val+1)

def subword (w : Fin n → α) (p : Window n) : List α :=
  w ⟨p.2.val,by have := p.1.isLt; have := p.2.isLt; omega⟩ ::
    List.ofFn (fun j : Fin (p.1.val-p.2.val) =>
      w ⟨p.2.val+j.val+1,by have := p.1.isLt; have := p.2.isLt; have := j.isLt; omega⟩)

noncomputable def complexity (w : Fin n → α) : ℕ := by
  classical
  exact (univ.image (subword w)).card

theorem complexity_rename (w : Fin n → α) (e : α ↪ β) :
    complexity (fun i => e (w i)) = complexity w := by
  classical
  have hr : subword (fun i => e (w i))=List.map e ∘ subword w := by
    funext p
    simp [subword,Function.comp_def,List.map_ofFn]
  unfold complexity
  rw [hr,← image_image,card_image_of_injective _ (List.map_injective_iff.mpr e.injective)]

private theorem window_injective (w : Fin n → α) (hw : Function.Injective w) :
    Function.Injective (subword w) := by
  rintro ⟨b,a⟩ ⟨d,c⟩ he
  have ha := congrArg List.head? he
  simp [subword] at ha
  have hac := congrArg Fin.val (hw ha)
  change a.val=c.val at hac
  have hl : (b.val-a.val)+1 = (d.val-c.val)+1 := by
    simpa [subword] using congrArg List.length he
  have hbd : b=d := Fin.ext (by have := a.isLt; have := c.isLt; omega)
  subst d
  have ha' : a=c := Fin.ext hac
  subst c
  rfl

theorem window_card (n : ℕ) : Fintype.card (Window n)=n*(n+1)/2 := by
  change Fintype.card (Sigma _) = _
  simp only [Fintype.card_sigma,Fintype.card_fin]
  rw [Fin.sum_univ_eq_sum_range (fun i => i+1)]
  have h (m : ℕ) : 2*(∑ i ∈ range m,(i+1))=m*(m+1) := by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ,Nat.mul_add,ih];ring
  rw [← h n,Nat.mul_div_cancel_left _ (by decide : 0<2)]

theorem complexity_injective (w : Fin n → α) (hw : Function.Injective w) :
    complexity w=n*(n+1)/2 := by
  classical
  rw [complexity,card_image_of_injective _ (window_injective w hw),card_univ,window_card]

#print axioms complexity_injective
end Conjectures.Subword
