module

public import Conjectures.MixedDigitDensity

/-! # Eldar's factorial-base digit sum has coprimality density 6/π² -/
@[expose] public section
namespace Conjectures.MixedDigit
open Filter Topology

theorem factorial_density :
    Tendsto (frequency (fun i => i+2)) atTop (𝓝 (6/Real.pi^2)) := by
  change Tendsto (frequency factorialRadix.r) _ _
  rw [frequency_eq]
  exact density _

#print axioms factorial_density
end Conjectures.MixedDigit
