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
