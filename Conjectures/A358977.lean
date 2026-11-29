module

public import Conjectures.MixedDigitDensity

/-! # Eldar's primorial-base digit sum has coprimality density 6/π² -/
@[expose] public section
namespace Conjectures.MixedDigit
open Filter Topology

theorem primorial_density :
    Tendsto (frequency (Nat.nth Nat.Prime)) atTop (𝓝 (6/Real.pi^2)) := by
  change Tendsto (frequency primorialRadix.r) _ _
  rw [frequency_eq]
  exact density _

#print axioms primorial_density
end Conjectures.MixedDigit
