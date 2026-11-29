/-
The normalization factor in Kotesovec’s product

Which constant remains in Kotěšovec’s product once the exponential growth factor has been
removed?

Let g(x) = xˣ + (1−x)ˣ and let A be the limit of the product of g(k/n)^(1/n) for k from 1
to n. Kotesovec conjectured in 2023 that dividing the product of g(k/n) by Aⁿ gives a
sequence tending to 1/√2. The theorem proves the existence of A and both product limits.

For f = log g, subtracting n times the integral from the right Riemann sum leaves a limit
of (f(1)−f(0))/2 = −log(2)/2. On each endpoint interval, monotonicity of the two terms
bounds the trapezoid error by the mesh width times their total variation. The continuous
derivative controls the interior intervals. Exponentiating gives the factor 1/√2.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A366271.md
-/

module
public import Conjectures.A366271Variation

public section

/-! # Kotesovec's normalized product limit, OEIS A366271

The normalization A is identified by the original geometric-mean product.
The half-endpoint correction to the logarithm yields the factor 1/√2.
-/

namespace A366271
open Set Filter Finset Conjectures.Trapezoid
open scoped Topology
noncomputable section

@[expose] def term (x : ℝ) := x^x+(1-x)^x
@[expose] def constant : ℝ := Real.exp (∫ x in (0:ℝ)..1, f x)

private theorem exp_f {x : ℝ} (hx : x∈Set.Icc 0 1) : Real.exp (f x)=term x := by
  have hp : 0<a x+b x := by linarith [one_le_sum hx]
  rw [f,Real.exp_log hp,a_eq hx.1]
  rfl

private theorem logMean_limit :
    Tendsto (fun n : ℕ => rightSum f n/(n:ℝ)) atTop (𝓝 (∫ x in (0:ℝ)..1,f x)) := by
  let I := ∫ x in (0:ℝ)..1,f x
  have ht := log_sum_limit.mul (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ))
  have ht' : Tendsto (fun n : ℕ => (rightSum f n-(n:ℝ)*I)*(1/(n:ℝ))+I) atTop (𝓝 I) := by
    simpa only [mul_zero,zero_add] using ht.add (tendsto_const_nhds (x := I))
  apply ht'.congr'
  filter_upwards [eventually_gt_atTop 0] with n hn
  field_simp [show (n:ℝ)≠0 by positivity]
  ring

private theorem endpoints : Real.exp ((f 1-f 0)/2)=1/Real.sqrt 2 := by
  have h0 : f 0=Real.log 2 := by norm_num [f,a,b]
  have h1 : f 1=0 := by norm_num [f,a,b]
  rw [h0,h1,zero_sub,neg_div,Real.exp_neg,one_div,Real.sqrt_eq_rpow,
    Real.rpow_def_of_pos (by norm_num : (0:ℝ)<2)]
  congr 2
  ring

/-- Both the original defining product and the correction to its nth power. -/
theorem products : ∃ A : ℝ, 0<A ∧
    Tendsto (fun n : ℕ => ∏ i ∈ range n, (term (grid n (i+1)))^(1/(n:ℝ)))
      atTop (𝓝 A) ∧
    Tendsto (fun n : ℕ => (1/A^n)*∏ i ∈ range n, term (grid n (i+1)))
      atTop (𝓝 (1/Real.sqrt 2)) := by
  refine ⟨constant,Real.exp_pos _,?_,?_⟩
  · apply (Real.continuous_exp.continuousAt.tendsto.comp logMean_limit).congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    change Real.exp (rightSum f n/(n:ℝ)) = _
    rw [rightSum,Finset.sum_div,Real.exp_sum]
    apply Finset.prod_congr rfl
    intro i hi
    have hi' := Finset.mem_range.mp hi
    have hx := cell_subset hn hi' (Set.right_mem_Icc.mpr (grid_le (Nat.le_succ i)))
    rw [← exp_f hx, ← Real.exp_mul]
    congr 1
    ring
  · rw [← endpoints]
    apply (Real.continuous_exp.continuousAt.tendsto.comp log_sum_limit).congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    change Real.exp (rightSum f n-(n:ℝ)*(∫ x in (0:ℝ)..1,f x)) = _
    rw [Real.exp_sub,Real.exp_nat_mul,rightSum,Real.exp_sum]
    change _ / constant^n = _
    rw [div_eq_inv_mul,one_div]
    congr 1
    apply Finset.prod_congr rfl
    intro i hi
    exact exp_f (cell_subset hn (mem_range.mp hi) (Set.right_mem_Icc.mpr (grid_le (Nat.le_succ i))))

#print axioms products
end
end A366271
