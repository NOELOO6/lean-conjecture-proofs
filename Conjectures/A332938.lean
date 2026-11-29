module

public import Conjectures.WythoffDensity

/-! Kimberling's primitive-row conjectures, with the exact density. -/

@[expose] public section
namespace Conjectures.Wythoff
open Filter Topology

theorem primitive_predictions :
    (∃ n : ℕ, 1≤n ∧ ∀ j : ℕ, n≤j → j<n+5 → primitive j) ∧
    (∀ n : ℕ, 1≤n → ∃ j : ℕ, n≤j ∧ j<n+6 ∧ ¬primitive j) ∧
    Tendsto (fun N : ℕ => (primitiveCount N:ℝ)/N) atTop (𝓝 (6/Real.pi^2)) ∧
    (0.6075:ℝ)<6/Real.pi^2 ∧ 6/Real.pi^2<(0.6085:ℝ) :=
  ⟨⟨36,by decide,fun j hj h => five_primitive j hj (by omega)⟩,
   six_contains_nonprimitive,primitive_density,numerical_density⟩

#print axioms primitive_predictions
end Conjectures.Wythoff
