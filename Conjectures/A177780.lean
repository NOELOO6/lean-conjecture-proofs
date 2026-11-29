module

public import Conjectures.HannaProductTranslation

/-! # Hanna's product at the powers of three

The general scalar result also applies to a formal parameter by taking
the field of rational functions as the coefficient field.
-/

@[expose] public section
namespace Conjectures.HannaScaled
open PowerSeries
open scoped PowerSeries

theorem powers_three : logQ (3:ℚ)=X*total 3 2 ∧ (expQ (3:ℚ))⁻¹=total 3 (-1) := by
  simpa only [show (3:ℚ)-1=2 by norm_num] using hanna_general (3:ℚ)

end Conjectures.HannaScaled
