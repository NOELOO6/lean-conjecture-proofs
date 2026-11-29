module

public import Mathlib.Data.Int.Basic

/-! # Arithmetic of finite integer coefficient lists

Entries are in ascending degree. Trailing zeros represent the same
polynomial. These operations are shared by the rational polynomial
certificates and by the XXOXX generating-series computation.
-/

@[expose] public section
namespace Conjectures.IntegerPolynomial
abbrev Coeffs := List ℤ

def add : Coeffs → Coeffs → Coeffs
  | [],b => b
  | a,[] => a
  | a::as,b::bs => (a+b)::add as bs

def scale (c : ℤ) (a : Coeffs) : Coeffs := a.map (c*·)

def mul : Coeffs → Coeffs → Coeffs
  | [],_ => []
  | a::as,b => add (scale a b) (0::mul as b)

def equal : Coeffs → Coeffs → Bool
  | [],bs => bs.all (· == 0)
  | as,[] => as.all (· == 0)
  | a::as,b::bs => (a==b) && equal as bs

end Conjectures.IntegerPolynomial
