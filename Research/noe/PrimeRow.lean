import Mathlib.NumberTheory.PrimeCounting
namespace NoeDyadic.FiniteCheck
structure Px where
  x : ℕ
  p : ℕ
  deriving DecidableEq

def Px.sound (r : Px) := r.p = r.x.primeCounting
end NoeDyadic.FiniteCheck
