import Conjectures.SelfSchurDimension
import Conjectures.SelfSchurShapes

/-! A standard tableau recorded by the row of its largest entry, down to the empty filling. -/
namespace Conjectures.SelfSchur
open Finset
noncomputable section

/-- In a nonempty standard filling the largest entry is in a removable corner.
The pair stores that corner and the filling after erasing its largest entry. -/
def Filling {n : ℕ} : ℕ → (Fin n → ℕ) → Type
  | 0,e => Fin (if e = Fin.val then 1 else 0)
  | d+1,e => (i : {j : Fin n // available e j}) × Filling d (lower e i.val)

noncomputable instance finiteFilling {n : ℕ} (d : ℕ) (e : Fin n → ℕ) : Fintype (Filling d e) := by
  induction d generalizing e with
  | zero => classical unfold Filling; infer_instance
  | succ d ih =>
    classical
    unfold Filling
    letI (i : {j : Fin n // available e j}) : Fintype (Filling d (lower e i.val)) := ih _
    infer_instance

lemma card_filling {n : ℕ} (d : ℕ) (e : Fin n → ℕ) : Fintype.card (Filling d e) = standard d e := by
  classical
  induction d generalizing e with
  | zero =>
    rw [← Nat.card_eq_fintype_card]
    simp [Filling,standard]
  | succ d ih =>
    unfold Filling
    rw [Fintype.card_sigma]
    simp_rw [ih]
    rw [standard, ← Finset.sum_filter]
    rw [← Finset.sum_subtype_eq_sum_filter]
    simp

end
end Conjectures.SelfSchur
