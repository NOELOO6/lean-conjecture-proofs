/-
Adjacent transpositions in a random involution

What is the limiting distribution of the number of adjacent transpositions in a uniformly
chosen involution?

Choose an involution uniformly among all involutions of n elements. David Callan
conjectured that its number of adjacent transpositions has a Poisson limit with mean one.
The formal proof gives the limit e⁻¹/r! of the probability of exactly r cycles of the
form (i,i+1), for every r ≥ 0. Fixed points are allowed.

A choice of k marked adjacent transpositions occupies k disjoint edges of a path. There
are binomial(n−k,k) such edge sets. Removing their 2k endpoints leaves an arbitrary
involution on the remaining labels. This gives every binomial moment, bounds it above by
1/k!, and yields its limit 1/k! as n grows. Binomial inversion and dominated convergence
give the full mass function.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A217876.md
-/

module

public import Conjectures.InvolutionInversion
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecialFunctions.Exponential

/-! # OEIS A217876 — a Poisson law for neighboring transpositions

For a uniform involution the number of cycles (i,i+1) converges
in distribution to Poisson(1). The exact point probabilities come
from binomial inversion. The factorial bound on all moments gives
a uniform summable majorant, so each individual probability has
the claimed limit.
-/

@[expose] public section
namespace Conjectures.Involution
open Filter Finset
open scoped Topology
noncomputable section

theorem choose_factorial_inv (r j : ℕ) :
    ((r+j).choose r:ℝ)*(1/((r+j).factorial:ℝ))=(1/(r.factorial:ℝ))*(1/(j.factorial:ℝ)) := by
  have h := Nat.choose_mul_factorial_mul_factorial (show r≤r+j by omega)
  rw [Nat.add_sub_cancel_left] at h
  have eq := congrArg (fun n : ℕ => (n:ℝ)) h
  push_cast at eq
  field_simp
  linear_combination eq

def signedTerm (r n j : ℕ) : ℝ := (-1:ℝ)^j*((r+j).choose r:ℝ)*moment n (r+j)

theorem signed_limit (r j : ℕ) : Tendsto (fun n => signedTerm r n j) atTop
    (𝓝 ((1/(r.factorial:ℝ))*((-1:ℝ)^j/(j.factorial:ℝ)))) := by
  have e : (-1:ℝ)^j*((r+j).choose r:ℝ)*(1/((r+j).factorial:ℝ))=
      (1/(r.factorial:ℝ))*((-1:ℝ)^j/(j.factorial:ℝ)) := by
    rw [mul_assoc,choose_factorial_inv]
    ring
  rw [←e]
  exact (moment_limit (r+j)).const_mul _

theorem signed_bound (r n j : ℕ) : ‖signedTerm r n j‖≤(1/(r.factorial:ℝ))*(1/(j.factorial:ℝ)) := by
  rw [signedTerm,norm_mul,norm_mul,norm_pow,norm_neg,norm_one,one_pow,one_mul,Real.norm_of_nonneg (by positivity),
    Real.norm_of_nonneg (moment_nonneg ..),←choose_factorial_inv]
  gcongr
  exact moment_bound ..

theorem poisson (r : ℕ) : Tendsto (fun n => probability n r) atTop
    (𝓝 (Real.exp (-1)/(r.factorial:ℝ))) := by
  have hs : Summable (fun j : ℕ => (1/(r.factorial:ℝ))*(1/(j.factorial:ℝ))) := by
    simpa only [one_pow] using (Real.summable_pow_div_factorial 1).mul_left (1/(r.factorial:ℝ))
  have h := tendsto_tsum_of_dominated_convergence hs (signed_limit r)
    (Filter.Eventually.of_forall fun n j => signed_bound r n j)
  have e : (∑' j : ℕ, (-1:ℝ)^j/(j.factorial:ℝ))=Real.exp (-1) := by
    rw [Real.exp_eq_exp_ℝ,NormedSpace.exp_eq_tsum_div]
  rw [tsum_mul_left,e] at h
  have he : (fun n => probability n r)=(fun n => ∑' j, signedTerm r n j) := funext fun n => prob_tsum n r
  rw [he,div_eq_inv_mul]
  simpa only [one_div] using h

theorem no_adjacent_limit : Tendsto (fun n => probability n 0) atTop (𝓝 (1/Real.exp 1)) := by
  simpa [Real.exp_neg,one_div] using poisson 0

end
end Conjectures.Involution
