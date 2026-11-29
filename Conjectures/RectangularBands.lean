module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.NumberTheory.Divisors
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Data.Fintype.EquivFin

/-! # Anticommutative semigroups and rectangular bands

An associative operation in which different elements never commute is
a rectangular band. Choosing a basepoint gives its two coordinates.
-/

@[expose] public section
namespace Conjectures.RectangularBands
noncomputable section

abbrev Op (X : Type) := X → X → X

structure Good {X : Type} (f : Op X) : Prop where
  assoc : ∀ x y z, f (f x y) z = f x (f y z)
  anti : ∀ x y, f x y = f y x → x = y
  noncomm : ¬ ∀ x y, f x y = f y x
  nonantiassoc : ¬ ∀ x y z, f (f x y) z ≠ f x (f y z)

def Isomorphic {X Y : Type} (f : Op X) (g : Op Y) : Prop :=
  ∃ e : X ≃ Y, ∀ x y, e (f x y) = g (e x) (e y)

def isoSetoid (n : ℕ) : Setoid {f : Op (Fin n) // Good f} where
  r f g := Isomorphic f.1 g.1
  iseqv := {
    refl := fun _ => ⟨Equiv.refl _, fun _ _ => rfl⟩
    symm := by
      rintro _ _ ⟨e,h⟩
      exact ⟨e.symm, fun x y => e.injective (by simp [h])⟩
    trans := by
      rintro _ _ _ ⟨e,h⟩ ⟨d,k⟩
      exact ⟨e.trans d, fun x y => by simp [h,k]⟩ }

def Classes (n : ℕ) := Quotient (isoSetoid n)

-- The classification starts here.
variable {X Y : Type} {f : Op X} {g : Op Y}

theorem idem (h : Good f) (x : X) : f x x = x :=
  h.anti _ _ (h.assoc x x x)

theorem sandwich (h : Good f) (x y : X) : f (f x y) x = x := by
  apply h.anti
  calc
    f (f (f x y) x) x = f (f x y) (f x x) := h.assoc .. 
    _ = f (f x y) x := by rw [idem h]
    _ = f (f x (f x y)) x := by rw [← h.assoc x x y,idem h]
    _ = f x (f (f x y) x) := h.assoc ..

theorem outer (h : Good f) (x y z : X) : f (f x y) z = f x z := by
  calc
    f (f x y) z = f (f (f (f x z) x) y) z := by rw [sandwich h]
    _ = f x (f (f z (f x y)) z) := by simp only [h.assoc]
    _ = f x z := by rw [sandwich h]

theorem inner (h : Good f) (x y z : X) : f x (f y z) = f x z :=
  (h.assoc ..).symm.trans (outer h ..)

def Row (f : Op X) (o : X) := {x : X // f x o = x}
def Col (f : Op X) (o : X) := {x : X // f o x = x}

def coords (h : Good f) (o : X) : X ≃ Row f o × Col f o where
  toFun x := (⟨f x o, outer h ..⟩, ⟨f o x, inner h ..⟩)
  invFun p := f p.1.1 p.2.1
  left_inv x := by dsimp; rw [outer h,inner h,idem h]
  right_inv p := by
    apply Prod.ext <;> apply Subtype.ext
    · exact (outer h ..).trans p.1.2
    · exact (inner h ..).trans p.2.2

theorem coords_op (h : Good f) (o x y : X) :
    coords h o (f x y) = ((coords h o x).1, (coords h o y).2) := by
  apply Prod.ext <;> apply Subtype.ext
  · exact outer h ..
  · exact inner h ..

def rowChange (h : Good f) (o p : X) : Row f o ≃ Row f p where
  toFun x := ⟨f x.1 p,outer h ..⟩
  invFun x := ⟨f x.1 o,outer h ..⟩
  left_inv x := Subtype.ext ((outer h ..).trans x.2)
  right_inv x := Subtype.ext ((outer h ..).trans x.2)

def rowMap (e : X ≃ Y) (m : ∀ x y, e (f x y) = g (e x) (e y)) (o : X) :
    Row f o ≃ Row g (e o) where
  toFun x := ⟨e x.1,(m ..).symm.trans (congrArg e x.2)⟩
  invFun y := ⟨e.symm y.1,e.injective (by simpa [m] using y.2)⟩
  left_inv x := Subtype.ext (e.symm_apply_apply _)
  right_inv y := Subtype.ext (e.apply_symm_apply _)

theorem row_card_iso (hg : Good g) (o : X) (p : Y) (hi : Isomorphic f g) :
    Nat.card (Row f o) = Nat.card (Row g p) := by
  obtain ⟨e,m⟩ := hi
  exact Nat.card_congr ((rowMap e m o).trans (rowChange hg (e o) p))

end
end Conjectures.RectangularBands
