module

public import Conjectures.WythoffDensity

/-! Kimberling's conjecture for the complementary nonprimitive rows. -/

@[expose] public section
namespace Conjectures.Wythoff
open Filter Topology

theorem nonprimitive_prediction :
    Tendsto (fun N : ℕ => (nonprimitiveCount N:ℝ)/N) atTop (𝓝 (1-6/Real.pi^2)) ∧
    (0.3915:ℝ)<1-6/Real.pi^2 ∧ 1-6/Real.pi^2<(0.3925:ℝ) := by
  obtain ⟨a,b⟩:=numerical_density
  exact ⟨nonprimitive_density,by linarith,by linarith⟩

#print axioms nonprimitive_prediction
end Conjectures.Wythoff
