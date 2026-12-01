module
public import Mathlib.Data.Nat.Prime.Basic
@[expose] public section
namespace FiroozCapsule

def residue : ℕ → ℕ
  | 0 => 1 | 1 => 7 | 2 => 11 | 3 => 13 | 4 => 17 | 5 => 19 | 6 => 23 | _ => 29
def wheel (i : ℕ) := 30*(i/8)+residue (i%8)

/-- The only public obligation retained by a factor packet. -/
def Covers (start width bits : ℕ) :=
  ∀ i<width,(30*start+wheel i).Prime → bits.testBit i=true

end FiroozCapsule
