module

public import Mathlib.Tactic

/-! # Lattice coordinates for the XXOXX tiling

The eight bounding rays split the period lattice into half-open sectors.
Two sectors have determinant three and each has three fundamental
representatives. Every nonzero lattice point therefore has a unique
description by one of twelve representatives and two nonnegative
translation counts.
-/

@[expose] public section
namespace Conjectures.XXOXX

abbrev Point := ℤ × ℤ
inductive Ray where
  | east | eastNorth | northEast | north | west | westSouth | southWest | south
  deriving DecidableEq, Repr

def Ray.vec : Ray → Point
  | .east => (1,0)
  | .eastNorth => (4,1)
  | .northEast => (1,1)
  | .north => (0,1)
  | .west => (-1,0)
  | .westSouth => (-4,-1)
  | .southWest => (-1,-1)
  | .south => (0,-1)

def Ray.cost : Ray → ℕ
  | .east => 1
  | .eastNorth => 4
  | .northEast => 2
  | .north => 2
  | .west => 1
  | .westSouth => 4
  | .southWest => 2
  | .south => 2

inductive Face where
  | east | rise2 | rise3 | rise4 | northEast | north | west | fall4 | fall3 | fall2 | southWest | south
  deriving DecidableEq, Repr

def Face.base : Face → Point
  | .east => (1,0)
  | .rise2 => (2,1)
  | .rise3 => (3,1)
  | .rise4 => (4,1)
  | .northEast => (1,1)
  | .north => (0,1)
  | .west => (-1,0)
  | .fall4 => (-4,-1)
  | .fall3 => (-3,-1)
  | .fall2 => (-2,-1)
  | .southWest => (-1,-1)
  | .south => (0,-1)

def Face.first : Face → Ray
  | .east => .east
  | .rise2 => .eastNorth
  | .rise3 => .eastNorth
  | .rise4 => .eastNorth
  | .northEast => .northEast
  | .north => .north
  | .west => .west
  | .fall4 => .westSouth
  | .fall3 => .westSouth
  | .fall2 => .westSouth
  | .southWest => .southWest
  | .south => .south

def Face.second : Face → Ray
  | .east => .eastNorth
  | .rise2 => .northEast
  | .rise3 => .northEast
  | .rise4 => .northEast
  | .northEast => .north
  | .north => .west
  | .west => .westSouth
  | .fall4 => .southWest
  | .fall3 => .southWest
  | .fall2 => .southWest
  | .southWest => .south
  | .south => .east

inductive Coord where
  | center
  | face (f : Face) (i j : ℕ)
  deriving DecidableEq, Repr

def advance (z : Point) (r : Ray) (i : ℕ) : Point :=
  (z.1 + r.vec.1*i, z.2 + r.vec.2*i)

def point : Coord → Point
  | .center => (0,0)
  | .face f i j => advance (advance f.base f.first i) f.second j

def decode (z : Point) : Coord :=
  let x := z.1
  let y := z.2
  if 0 ≤ y ∧ 4*y < x then .face .east (x-4*y-1).toNat y.toNat
  else if y < x ∧ x ≤ 4*y then
    .face (if (x-y)%3=1 then .rise2 else if (x-y)%3=2 then .rise3 else .rise4)
      ((x-y-1)/3).toNat ((4*y-x)/3).toNat
  else if 0 < x ∧ x ≤ y then .face .northEast (x-1).toNat (y-x).toNat
  else if x ≤ 0 ∧ 0 < y then .face .north (y-1).toNat (-x).toNat
  else if y ≤ 0 ∧ x < 4*y then .face .west (4*y-x-1).toNat (-y).toNat
  else if x < y ∧ 4*y ≤ x then
    .face (if (y-x)%3=1 then .fall2 else if (y-x)%3=2 then .fall3 else .fall4)
      ((y-x-1)/3).toNat ((x-4*y)/3).toNat
  else if x < 0 ∧ y ≤ x then .face .southWest (-x-1).toNat (x-y).toNat
  else if 0 ≤ x ∧ y < 0 then .face .south (-y-1).toNat x.toNat
  else .center

theorem point_decode (z : Point) : point (decode z)=z := by
  obtain ⟨x,y⟩ := z
  unfold decode
  dsimp only
  split_ifs <;> apply Prod.ext <;> simp only [point,advance,Face.base,Face.first,Face.second,Ray.vec] <;> omega

theorem decode_point (w : Coord) : decode (point w)=w := by
  cases w with
  | center => decide
  | face f i j =>
    cases f <;> simp (disch := omega) only [if_pos,if_neg,point,advance,Face.base,Face.first,Face.second,Ray.vec,decode,
      zero_mul,one_mul,neg_one_mul,zero_add,add_zero] <;>
      congr 1 <;> omega

def coordEquiv : Coord ≃ Point :=
  ⟨point,decode,decode_point,point_decode⟩

end Conjectures.XXOXX
