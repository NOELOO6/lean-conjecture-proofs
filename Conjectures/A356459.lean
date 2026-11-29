/-
Kotesovec’s factorial divisor-sum constant

What constant remains after dividing the sequence by the factorial and the square of the
index?

For A356459, divide the sequence by n! n². The result tends to the sum over k ≥ 1 of
1/(2k²k!). Lean proves that the constant lies between 0.5732 and 0.5733, as conjectured
by Václav Kotešovec.

Writing each multiple as kd turns its divisor contribution into the sum of the first
floor(n/k) positive integers. Dominated convergence gives the infinite series. Eight
exact terms and a geometric bound on the remaining factorial tail certify the decimal
interval.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A356459.md
-/

module

public import Conjectures.FactorialWeightedLimit
public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

/-! # A356459. The factorial divisor-sum constant -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Filter Topology Finset

theorem weighted_interval : (0.5732:ℝ) ≤ ∑' i,weightedLimit i ∧
    (∑' i,weightedLimit i) < (0.5733:ℝ) := by
  have lo := weighted_summable.sum_le_tsum (range 8) (fun i _ => weighted_nonneg i)
  have rest := tail_geometric weightedLimit weighted_nonneg weight_le_fact 8
  have eq := weighted_summable.sum_add_tsum_nat_add 8
  have a : (0.5732:ℝ) ≤ ∑ i∈range 8,weightedLimit i := by
    norm_num [sum_range_succ,weightedLimit,Nat.factorial]
  have b : (∑ i∈range 8,weightedLimit i)+2*((8+1).factorial:ℝ)⁻¹ < (0.5733:ℝ) := by
    norm_num [sum_range_succ,weightedLimit,Nat.factorial]
  exact ⟨a.trans lo,by linarith⟩

theorem weighted_prediction : ∃ c : ℝ, 0.5732 ≤ c ∧ c < 0.5733 ∧
    Asymptotics.IsEquivalent Filter.atTop (fun n : ℕ => (weightedSum n : ℝ))
      (fun n : ℕ => c * (n.factorial : ℝ) * (n : ℝ) ^ 2) := by
  let c:=∑' i,weightedLimit i
  obtain ⟨a,b⟩:=weighted_interval
  refine ⟨c,a,b,Asymptotics.isEquivalent_of_tendsto_one ?_⟩
  have pos : c≠0 := by dsimp [c];linarith
  have lim := weighted_asymptotic.div_const c
  have eq : (fun n : ℕ => (weightedSum n:ℝ)) / (fun n : ℕ => c*(n.factorial:ℝ)*(n:ℝ)^2) =
      fun n : ℕ => (weightedSum n:ℝ)/((n.factorial:ℝ)*(n:ℝ)^2)/c := by
    funext n
    simp only [Pi.div_apply,div_div]
    ring_nf
  rw [eq]
  simpa only [show (∑' i,weightedLimit i)=c by rfl,div_self pos] using lim

end Conjectures.FactorialAverages
