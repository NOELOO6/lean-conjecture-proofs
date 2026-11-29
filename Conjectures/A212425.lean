module

public import Conjectures.HannaSelfComposition

/-! # The (2n−1)-divisibility of A212425 -/

@[expose] public section
namespace Conjectures.SelfComposition
open PowerSeries Reversion

theorem cubic : (∃! a : PS ℚ,Defines 3 a) ∧
    ∀ a : PS ℚ,Defines 3 a → ∀ j : ℕ,∃ z : ℤ, coeff (8*j+3) a=((2*j+1:ℕ):ℚ)*z := by
  refine ⟨(all_powers (by decide : 2≤3)).1,?_⟩
  intro a ha j
  obtain ⟨s,hs,_,h⟩:=(all_powers (by decide : 2≤3)).2 a ha
  obtain ⟨z,hz⟩:=h j
  refine ⟨z,?_⟩
  rw [← hs,coeff_map]
  norm_num [degree,divisor] at hz
  simp only [Int.coe_castRingHom]
  exact_mod_cast hz

end Conjectures.SelfComposition
