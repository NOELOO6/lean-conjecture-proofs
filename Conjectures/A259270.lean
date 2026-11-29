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
