module

public import Conjectures.HannaProductTranslation

/-! # Hanna's product at the powers of four -/

@[expose] public section
namespace Conjectures.HannaScaled
open PowerSeries
open scoped PowerSeries

theorem powers_four : logQ (4:ℚ)=X*total 4 3 ∧ (expQ (4:ℚ))⁻¹=total 4 (-1) := by
  simpa only [show (4:ℚ)-1=3 by norm_num] using hanna_general (4:ℚ)

end Conjectures.HannaScaled
