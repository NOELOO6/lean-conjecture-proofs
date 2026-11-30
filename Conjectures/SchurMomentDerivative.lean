import Conjectures.SchurMomentCharacter

/-! Evaluation of the actual second Euler derivative at the unit point. -/
namespace Conjectures.SchurMoment
open Finset Filter
open scoped Topology
noncomputable section

def euler (f : ℝ → ℝ) (x : ℝ) := x * deriv f x

theorem evaluate_derivative (r : ℕ) (p : Fin (r+2) → ℕ) (hp : Antitone p) :
    euler (euler (fun t : ℝ => character t t⁻¹ r p)) 1 / 2 = (evaluation r p : ℝ) := by
  let f := fun t : ℝ => character t t⁻¹ r p
  have first (x : ℝ) (hx : x≠0) : euler f x = branching (fun z => (z:ℝ)*x^z) r p := by
    have near : f =ᶠ[𝓝 x] (fun t => branching (fun z => t^z) r p) := by
      filter_upwards [isOpen_ne.mem_nhds hx] with t ht
      exact character_powers r p hp t ht
    have hd := branch_deriv r p (fun z t => t^z) (fun z => (z:ℝ)*x^(z-1)) x
      (fun z => hasDerivAt_zpow z x (Or.inl hx))
    rw [euler,near.deriv_eq,hd.deriv,branch_scale]
    congr 1
    funext z
    have hh : x^(z-1)*x = x^z := by rw [← zpow_add_one₀ hx]; simp
    linear_combination (z:ℝ)*hh
  have near : euler f =ᶠ[𝓝 1] (fun t => branching (fun z => (z:ℝ)*t^z) r p) := by
    filter_upwards [isOpen_ne.mem_nhds (one_ne_zero : (1:ℝ)≠0)] with t ht
    exact first t ht
  have hd := branch_deriv r p (fun z t => (z:ℝ)*t^z) (fun z => (z:ℝ)^2) 1 (fun z => by
    simpa [pow_two] using (hasDerivAt_zpow z (1:ℝ) (Or.inl one_ne_zero)).const_mul (z:ℝ))
  change (1 * deriv (euler f) 1)/2 = _
  rw [near.deriv_eq,hd.deriv,one_mul]
  have hq := congrArg (fun q : ℚ => (q:ℝ)) (second_moment r p)
  rw [branch_cast] at hq
  push_cast at hq
  linarith

end
end Conjectures.SchurMoment
