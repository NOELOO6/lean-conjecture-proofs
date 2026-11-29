module

public import Conjectures.ReversionIntegers

/-! # Divisibility by 2n−1 in Hanna’s ternary reversion series

Proves integrality of the rational coefficients and Hanna's exact divisibility
at every positive index.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries Classical
noncomputable section

theorem hanna259268 : (∃! p : Pair ℚ, Defines 2 p) ∧
    ∀ p : Pair ℚ, Defines 2 p → ∃ a b : ℤ⟦X⟧,
      p.1=map (Int.castRingHom ℚ) a ∧ p.2=map (Int.castRingHom ℚ) b ∧
      (∀ n : ℕ,(n:ZMod 4)≠1 → coeff n a=0) ∧
      (∀ n : ℕ,(n:ZMod 4)≠2 → coeff n b=0) ∧
      ∀ n : ℕ, 0<n → coeff (4*n-3) a=((2:ℤ)*n-1)*coeff (4*n-2) b := by
  refine ⟨unique_rational 2 (by decide),?_⟩
  intro p hp
  have h:=integer_origin (by decide : 0<2) hp
  let g := canonical ℤ 2
  refine ⟨g.1,g.2,congrArg Prod.fst h,congrArg Prod.snd h,(canonical_support 2).1,(canonical_support 2).2,?_⟩
  exact divisibility_ternary

#print axioms hanna259268
end
end Conjectures.Reversion
