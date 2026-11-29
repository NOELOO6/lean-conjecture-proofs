module

public import Mathlib.Tactic

/-! # The outer-totalistic automaton on the square lattice

The rule uses the old central bit and the number of lit axial
neighbours. Reflection symmetry and finite speed are used to pass
from finite quadrant certificates to the full infinite lattice.
-/

@[expose] public section
namespace Conjectures.OuterTotalistic
def step (code : ℕ) (c e w u d : Bool) := code.testBit
  (c.toNat+2*(e.toNat+w.toNat+u.toNat+d.toNat))

def cell (code : ℕ) : ℕ → ℤ → ℤ → Bool
  | 0,x,y => decide (x=0 ∧ y=0)
  | t+1,x,y => step code (cell code t x y) (cell code t (x+1) y)
      (cell code t (x-1) y) (cell code t x (y+1)) (cell code t x (y-1))

theorem reflect_x (code t : ℕ) (x y : ℤ) : cell code t (-x) y=cell code t x y := by
  induction t generalizing x y with
  | zero => simp [cell]
  | succ t ih =>
    simp only [cell,show -x+1= -(x-1) by omega,show -x-1= -(x+1) by omega,ih,step]
    rw [Nat.add_comm (cell code t (x-1) y).toNat]

theorem reflect_y (code t : ℕ) (x y : ℤ) : cell code t x (-y)=cell code t x y := by
  induction t generalizing x y with
  | zero => simp [cell]
  | succ t ih =>
    simp only [cell,show -y+1= -(y-1) by omega,show -y-1= -(y+1) by omega,ih,step]
    ac_rfl

theorem quadrant (code t : ℕ) (x y : ℤ) :
    cell code t x y=cell code t (x.natAbs:ℕ) (y.natAbs:ℕ) := by
  rw [Int.natCast_natAbs,Int.natCast_natAbs]
  rcases le_total 0 x with hx|hx <;> rcases le_total 0 y with hy|hy <;>
    simp [abs_of_nonneg,abs_of_nonpos,hx,hy,reflect_x,reflect_y]

theorem outside {code : ℕ} (bg : code.testBit 0=false) (t : ℕ) (x y : ℤ)
    (h : (t:ℤ)<x ∨ x< -(t:ℤ) ∨ (t:ℤ)<y ∨ y< -(t:ℤ)) : cell code t x y=false := by
  induction t generalizing x y with
  | zero => simp only [cell,decide_eq_false_iff_not];omega
  | succ t ih =>
    simp only [cell,ih x y (by omega),ih (x+1) y (by omega),ih (x-1) y (by omega),
      ih x (y+1) (by omega),ih x (y-1) (by omega)]
    exact bg

/-- Agreement on a right-hand strip propagates as the edge advances.
The shift is both spatial and temporal. -/
theorem propagate (code base period width : ℕ)
    (first : ∀ x y : ℤ,(base:ℤ)-width≤x →
      cell code (base+period) (x+period) y=cell code base x y) :
    ∀ t : ℕ,base≤t → ∀ x y : ℤ,(t:ℤ)-width≤x →
      cell code (t+period) (x+period) y=cell code t x y := by
  intro t ht
  induction t,ht using Nat.le_induction with
  | base => exact first
  | succ t ht ih =>
    intro x y hx
    rw [show t+1+period=(t+period)+1 by omega,cell,cell]
    rw [show x+period+1=(x+1)+period by omega,show x+period-1=(x-1)+period by omega,
      ih x y (by omega),ih (x+1) y (by omega),ih (x-1) y (by omega),
      ih x (y+1) (by omega),ih x (y-1) (by omega)]

end Conjectures.OuterTotalistic
