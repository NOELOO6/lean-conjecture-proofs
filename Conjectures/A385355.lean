/-
Stable nullity of uniform binary matrices

What is the limiting probability that the stable kernel of a uniformly chosen binary
matrix has a prescribed dimension?

Geoffrey Critzer asked for the limiting probability that the kernel of the nth power of a
uniform n-by-n binary matrix has dimension k. Write C(n) for the product of 1−2⁻ʲ over j
from 1 through n. For every n ≥ k the probability is exactly C(n)/(2ᵏ C(k)). Passing to
the limit puts the coefficient outside the infinite product. At k = 4 the literal product
in the OEIS comment is at least 251/315, while the correct limit is at most 64/315.

The proof splits each vector space into the stable kernel and image, counts bases adapted
to that decomposition, and sums over all possible kernel dimensions. Subtracting
consecutive identities determines each nilpotent-block weight.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A385355.md
-/

module

public import Conjectures.BinaryMatrixNullityLaw
public import Mathlib.Analysis.SpecialFunctions.Log.Summable
public import Mathlib.Analysis.SpecificLimits.Normed

/-! # A385355. Limiting stable nullity of a uniform binary matrix

The finite formula puts the k-dependent coefficient outside the product.
At k=4, the literal product proposed in OEIS exceeds the true limit.
-/
@[expose] public section
namespace Conjectures.BinaryNullity
open Finset Filter
open scoped Topology
noncomputable section

def productLimit (c : ℝ) : ℝ := ∏' j : ℕ, (1-c/(2:ℝ)^(j+1))

theorem product_tendsto (c : ℝ) :
    Tendsto (fun n => ∏ j∈range n,(1-c/(2:ℝ)^(j+1))) atTop (𝓝 (productLimit c)) := by
  have h : Summable (fun j : ℕ => (-c/2)*(1/2:ℝ)^j) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  have e (j : ℕ) : 1+(-c/2)*(1/2:ℝ)^j=1-c/2^(j+1) := by
    rw [div_pow,pow_succ,one_pow];field_simp;ring
  have prod := Real.multipliable_one_add_of_summable h
  simp_rw [e] at prod
  exact prod.hasProd.tendsto_prod_nat

theorem mass_tendsto : Tendsto mass atTop (𝓝 (productLimit 1)) := by
  simpa only [funext mass_product,factor] using product_tendsto 1

theorem probability_limit (k : ℕ) :
    Tendsto (fun n => probability n k) atTop (𝓝 (ratio k * productLimit 1)) := by
  apply (mass_tendsto.const_mul (ratio k)).congr'
  filter_upwards [eventually_ge_atTop k] with n hn using (probability_law n k hn).symm

theorem mass_le_one (n : ℕ) : mass n ≤ 1 := by
  induction n with
  | zero => rw [mass_zero]
  | succ n ih =>
    rw [mass_next]
    calc
      _ ≤ mass n*1 := mul_le_mul_of_nonneg_left (by linarith [show (0:ℝ)≤1/2^(n+1) by positivity]) (mass_pos n).le
      _ ≤ 1 := by simpa using ih

theorem ratio_four : ratio 4=64/315 := by norm_num [ratio,qfactorial,prod_range_succ,Nat.choose]

private theorem lower_partial {c : ℝ} (hc : 0≤c) (hc' : c≤1) (n : ℕ) :
    1-c+c/(2:ℝ)^n ≤ ∏ j∈range n,(1-c/(2:ℝ)^(j+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [prod_range_succ]
    have x : (1:ℝ) ≤ 2^n := one_le_pow₀ (by norm_num)
    have x' : (1:ℝ) ≤ 2^(n+1) := one_le_pow₀ (by norm_num)
    have hpos : 0≤1-c/(2:ℝ)^(n+1) := sub_nonneg.mpr ((div_le_one (by positivity)).mpr (hc'.trans x'))
    apply le_trans _ (mul_le_mul_of_nonneg_right ih hpos)
    rw [pow_succ]
    field_simp
    nlinarith [mul_nonneg (sq_nonneg c) (sub_nonneg.mpr x)]

theorem literal_fails : ¬ Tendsto (fun n => probability n 4) atTop (𝓝 (productLimit (ratio 4))) := by
  intro h
  have e := tendsto_nhds_unique (probability_limit 4) h
  have upper := le_of_tendsto' mass_tendsto mass_le_one
  have lower : 1-ratio 4 ≤ productLimit (ratio 4) := by
    apply ge_of_tendsto' (product_tendsto (ratio 4))
    intro n
    have h₁ : 0≤ratio 4 := by rw [ratio_four];norm_num
    have h₂ : ratio 4≤1 := by rw [ratio_four];norm_num
    exact (le_add_of_nonneg_right (div_nonneg h₁ (by positivity))).trans (lower_partial h₁ h₂ n)
  rw [ratio_four] at e lower
  linarith

theorem main :
    (∀ n k : ℕ, k≤n → probability n k=ratio k*(∏ j∈range n,(1-1/(2:ℝ)^(j+1)))) ∧
    (∀ k : ℕ, Tendsto (fun n => probability n k) atTop (𝓝 (ratio k*productLimit 1))) ∧
    ¬ Tendsto (fun n => probability n 4) atTop (𝓝 (productLimit (ratio 4))) :=
  ⟨fun n k hk => (probability_law n k hk).trans (by rw [mass_product];rfl),probability_limit,literal_fails⟩

end
end Conjectures.BinaryNullity

#print axioms Conjectures.BinaryNullity.main
