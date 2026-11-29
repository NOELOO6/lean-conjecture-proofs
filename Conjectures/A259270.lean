/-
Hanna’s coupled reversion series

What divisibility and parity laws relate the coefficients of Hanna’s two coupled series?

Paul D. Hanna defined a rational series A as the compositional inverse of x − pAB^(p−1),
where B has zero constant term and B′ = 2A. The three 2015 conjectures concern p = 2 and
p = 3. The proof constructs the unique rational solution from a pair of integral series.
For p = 2, the coefficient of A at degree 2n−1 is n times the coefficient of B at degree
2n. For p = 3, the multiplier at degree 4n−3 is 2n−1. In the binary case the quotient is
odd exactly when n is a power of two.

The construction uses the identity B = x² − (A−x)² + B(A)^p. It gives successive
coefficients using integer arithmetic. Differentiation recovers the defining derivative
equation. Modulo p the equations reduce to A = x and B = x² + B^p, which determines every
residue.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A259268.md
-/

module

public import Conjectures.ReversionIntegers

/-! # Divisibility by n in Hanna’s binary reversion series

Proves integrality of the rational coefficients and Hanna's exact divisibility
at every positive index.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries Classical
noncomputable section

theorem hanna259270 : (∃! p : Pair ℚ, Defines 1 p) ∧
    ∀ p : Pair ℚ, Defines 1 p → ∃ a b : ℤ⟦X⟧,
      p.1=map (Int.castRingHom ℚ) a ∧ p.2=map (Int.castRingHom ℚ) b ∧
      (∀ n : ℕ,(n:ZMod 2)≠1 → coeff n a=0) ∧
      (∀ n : ℕ,(n:ZMod 2)≠2 → coeff n b=0) ∧
      ∀ n : ℕ, 0<n → coeff (2*n-1) a=(n:ℤ)*coeff (2*n) b := by
  refine ⟨unique_rational 1 (by decide),?_⟩
  intro p hp
  have h:=integer_origin (by decide : 0<1) hp
  let g := canonical ℤ 1
  refine ⟨g.1,g.2,congrArg Prod.fst h,congrArg Prod.snd h,(canonical_support 1).1,(canonical_support 1).2,?_⟩
  exact divisibility_binary

#print axioms hanna259270
end
end Conjectures.Reversion
