module

public import Conjectures.RectangularBands

/-! # The two coordinate sizes classify finite rectangular bands -/

@[expose] public section
namespace Conjectures.RectangularBands
noncomputable section
variable {X Y L R : Type} {f : Op X} {g : Op Y}

theorem row_mul_col (h : Good f) (o : X) :
    Nat.card (Row f o) * Nat.card (Col f o) = Nat.card X :=
  (Nat.card_prod ..).symm.trans (Nat.card_congr (coords h o)).symm

def equivOfPositiveCards {A B : Type} (ha : 0 < Nat.card A)
    (eq : Nat.card A = Nat.card B) : A ≃ B :=
  (Nat.equivFinOfCardPos ha.ne').trans ((finCongr eq).trans
    (Nat.equivFinOfCardPos (eq ▸ ha).ne').symm)

theorem iso_of_row_card (hf : Good f) (hg : Good g) (o : X) (p : Y)
    (hx : 0 < Nat.card X) (hc : Nat.card X = Nat.card Y)
    (hr : Nat.card (Row f o) = Nat.card (Row g p)) : Isomorphic f g := by
  have hp := row_mul_col hf o
  have hq := row_mul_col hg p
  have lr : 0 < Nat.card (Row f o) := by by_contra! h; simp [Nat.eq_zero_of_le_zero h] at hp; omega
  have lc : 0 < Nat.card (Col f o) := by by_contra! h; simp [Nat.eq_zero_of_le_zero h] at hp; omega
  have eqc : Nat.card (Col f o) = Nat.card (Col g p) := by
    apply Nat.mul_left_cancel lr
    calc
      _ = Nat.card X := hp
      _ = Nat.card Y := hc
      _ = _ := by rw [hr]; exact hq.symm
  let d := (equivOfPositiveCards lr hr).prodCongr (equivOfPositiveCards lc eqc)
  let e := (coords hf o).trans (d.trans (coords hg p).symm)
  refine ⟨e,fun x y => (coords hg p).injective ?_⟩
  simp [e,d,coords_op,Equiv.prodCongr_apply]

def grid (L R : Type) : Op (L × R) := fun x y => (x.1,y.2)

def transportGrid (e : X ≃ L × R) : Op X :=
  fun x y => e.symm (grid L R (e x) (e y))

theorem transport_mul (e : X ≃ L × R) (x y : X) :
    e (transportGrid e x y) = grid L R (e x) (e y) := e.apply_symm_apply _

theorem good_transport (e : X ≃ L × R) (hne : ∃ x y : X, x ≠ y) :
    Good (transportGrid e) := by
  have ha : ∀ x y z, transportGrid e (transportGrid e x y) z =
      transportGrid e x (transportGrid e y z) := by
    intro x y z
    apply e.injective
    simp only [transport_mul,grid]
  have hb : ∀ x y, transportGrid e x y = transportGrid e y x → x = y := by
    intro x y h
    have v := congrArg e h
    simp only [transport_mul,grid,Prod.mk.injEq] at v
    exact e.injective (Prod.ext v.1 v.2.symm)
  obtain ⟨a,b,ne⟩ := hne
  exact ⟨ha,hb,fun comm => ne (hb a b (comm a b)),
    fun antiassoc => antiassoc a a a (ha a a a)⟩

def gridRow (o : L × R) : Row (grid L R) o ≃ L where
  toFun x := x.1.1
  invFun l := ⟨(l,o.2),rfl⟩
  left_inv x := Subtype.ext x.2
  right_inv _ := rfl

theorem transport_row_card (e : X ≃ L × R) (o : X) :
    Nat.card (Row (transportGrid e) o) = Nat.card L :=
  Nat.card_congr ((rowMap e (transport_mul e) o).trans (gridRow (e o)))

end
end Conjectures.RectangularBands
