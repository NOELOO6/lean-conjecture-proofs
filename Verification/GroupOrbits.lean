import Mathlib.Algebra.Group.TransferInstance
import Mathlib.Algebra.Group.Ext
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.BigOperators
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-!
# Counting labelled copies of a finite group
-/

namespace GroupLabels

abbrev LawIso {α : Type*} (A B : Group α) := @MulEquiv α α A.toMul B.toMul

def lawSetoid (α : Type*) : Setoid (Group α) where
  r A B := Nonempty (LawIso A B)
  iseqv := ⟨fun A => ⟨@MulEquiv.refl _ A.toMul⟩,
    fun ⟨f⟩ => ⟨f.symm⟩, fun ⟨f⟩ ⟨g⟩ => ⟨f.trans g⟩⟩

abbrev IsoClass (α : Type*) := Quotient (lawSetoid α)

private instance lawFinite (α : Type*) [Finite α] : Finite (Group α) :=
  Finite.of_injective (fun A : Group α => A.mul) (fun _ _ h => Group.ext h)

private instance isoFinite {α : Type*} [Finite α] {A B : Group α} : Finite (LawIso A B) :=
  Finite.of_injective (fun f : LawIso A B => f.toEquiv) (fun _ _ h => MulEquiv.ext (Equiv.congr_fun h))

private def transport {α : Type*} (A : Group α) (e : Equiv.Perm α) : Group α :=
  @Equiv.group _ _ e.symm A

private def transportIso {α : Type*} (A : Group α) (e : Equiv.Perm α) : LawIso A (transport A e) where
  toEquiv := e
  map_mul' x y := by
    change e (A.mul x y) = e (A.mul (e.symm (e x)) (e.symm (e y)))
    simp

private theorem forcedLaw {α : Type*} {A B : Group α} (f : LawIso A B) :
    transport A f.toEquiv = B := by
  apply Group.ext
  funext x y
  change f (A.mul (f.symm x) (f.symm y)) = B.mul x y
  rw [f.map_mul]
  simp

/-- Giving a permutation of the label set is the same as giving a target group law
and a multiplicative equivalence from a fixed source law. -/
def labellings {α : Type*} (A : Group α) : (Σ B : Group α, LawIso A B) ≃ Equiv.Perm α where
  toFun pair := pair.2.toEquiv
  invFun e := ⟨transport A e,transportIso A e⟩
  left_inv := by
    rintro ⟨B,f⟩
    apply Sigma.ext (forcedLaw f)
    have eq := forcedLaw f
    generalize h : transport A f.toEquiv = C at eq ⊢
    subst C
    exact heq_of_eq_rec_eq (by ext x; rfl)
  right_inv _ := rfl

end GroupLabels
