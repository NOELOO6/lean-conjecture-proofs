/-
Divisibility in Hanna’s self-composition equation

Which indexed coefficients of the recursively composed power series must be divisible by
the specified linear factor?

Hanna’s two entries use A(x) = (x+A(A(x)))ᵇ with b = 2 and b = 3. For every b ≥ 2, the
coefficient in degree (b²−1)j+b is divisible by (b−1)j+1. Lean constructs the unique
normalized rational solution, proves it has integral coefficients and the stated support,
and proves the divisibility for every j ≥ 0.

Write B = x+A(A). The proof constructs an integral series H satisfying H = Bᵇ⁺¹ −
(b+1)A·A(A) + H(A). Differentiating shows H′ = (b+1)A. At the selected degree the
corresponding coefficient of H gives the integer quotient. Abbondandolo and Majer
previously established the fixed-point and support properties in their study of Cayley
trees.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A212392.md
-/

module

public import Conjectures.HannaSelfComposition

/-! # Every index divides the corresponding coefficient of A212392 -/

@[expose] public section
namespace Conjectures.SelfComposition
open PowerSeries Reversion

theorem quadratic : (∃! a : PS ℚ,Defines 2 a) ∧
    ∀ a : PS ℚ,Defines 2 a → ∀ j : ℕ,∃ z : ℤ, coeff (3*j+2) a=((j+1:ℕ):ℚ)*z := by
  refine ⟨(all_powers (by decide : 2≤2)).1,?_⟩
  intro a ha j
  obtain ⟨s,hs,_,h⟩:=(all_powers (by decide : 2≤2)).2 a ha
  obtain ⟨z,hz⟩:=h j
  refine ⟨z,?_⟩
  rw [← hs,coeff_map]
  norm_num [degree,divisor] at hz
  simp only [Int.coe_castRingHom]
  exact_mod_cast hz

end Conjectures.SelfComposition
