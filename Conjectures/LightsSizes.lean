import Conjectures.LightsNullity
import Conjectures.LightsTable

namespace LightsSizes
open LightsCyclic LightsRank LightsOut Polynomial
open scoped Polynomial

theorem path_eq_fib : ∀ n, pathPoly n=fibP (n+1) :=
  Nat.twoStepInduction (by simp [pathPoly,fibP]) (by simp [pathPoly,fibP,fibEval])
    (fun n a b => by
      rw [pathPoly,b,a]
      rfl)

theorem small_nullities (n : ℕ) :
  (Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker = 2 → ∃ k, Odd k ∧ n+1=6*k) ∧
  (Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker = 4 → ∃ k, Odd k ∧ n+1=5*k) ∧
  (Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker = 6 → ∃ k, Odd k ∧ n+1=12*k) ∧
  (Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker = 8 → (∃ k, Odd k ∧ n+1=10*k ∧ ¬17 ∣ n+1) ∨
    (∃ k, Odd k ∧ n+1=17*k ∧ ¬10 ∣ n+1)) ∧
  (Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker = 10 → ∃ k, Odd k ∧ n+1=30*k) := by
  have eq : Module.finrank (ZMod 2) (LightsGrid.toggleMatrix n).toLin'.ker =
      (common (n+1)).natDegree := by
    rw [LightsNullity.nullity_eq_gcd]
    simp only [LightsNullity.shifted,path_eq_fib,common,translate]
  rw [eq]
  exact LightsTable.five_cases (n+1)

#print axioms small_nullities
end LightsSizes
