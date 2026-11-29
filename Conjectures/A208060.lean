/-
Weighted floor products

What is the limiting nth root of the sum of weighted prefix products in Hanna’s sequence?

For every positive integer weight b, the nth root of the sum of the weighted prefix
products tends to b times the Lüroth geometric-mean constant. Hanna’s sequence uses b =
2. This agrees with the name, the two programs and the displayed example a(5) = 611. The
isolated formula line prints a different power of two inside the product.

The proof bounds the error in the normalized logarithm of the full product by log(n+1)/n
and proves summability of the series defining the constant. The unweighted A075885 case
was previously formalized.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A208060.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.Algebra.InfiniteSum.Real

/-! # Weighted floor products and the Lüroth constant, OEIS A208060

Paul D. Hanna's sequence weights a prefix of m factors by 2^m, as its
name, example a(5)=611, and programs specify. The unweighted A075885
limit was formalized previously. Here a finite logarithmic estimate
proves the general positive integral weight formula.
-/

@[expose] public section
namespace Conjectures.WeightedFloorProducts

/-- Product of the first m floor factors. -/
def partialProduct (n m : Nat) := ∏ j ∈ Finset.range m,n/(j+1)

/-- Weight b for each factor. Hanna's A208060 has b=2, as in its name,
example and both programs. -/
def weighted (b n : Nat) := ∑ m ∈ Finset.range (n+1),b^m*partialProduct n m

noncomputable def term (j : Nat) := Real.log ((j:ℝ)+1)/(((j:ℝ)+1)*((j:ℝ)+2))
noncomputable def luroth := Real.exp (∑' j : Nat, term j)

open Filter Topology

private noncomputable def inc (i : Nat) := Real.log ((i:ℝ)+2)-Real.log ((i:ℝ)+1)

private theorem inc_nonneg (i : Nat) : 0 ≤ inc i := by
  unfold inc; exact sub_nonneg.mpr (Real.log_le_log (by positivity) (by linarith))

private theorem inc_upper (i : Nat) : inc i ≤ 1/((i:ℝ)+1) := by
  unfold inc
  rw [← Real.log_div (by positivity) (by positivity)]
  refine (Real.log_le_sub_one_of_pos (by positivity)).trans ?_
  have h : ((i:ℝ)+1)≠0 := by positivity
  field_simp; linarith

private theorem sum_inc (n : Nat) : ∑ i ∈ Finset.range n, inc i = Real.log ((n:ℝ)+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,ih]; unfold inc; push_cast
    rw [show (n:ℝ)+1+1=n+2 by ring]; ring

private theorem cut_sum (F : Nat → ℝ) (k n : Nat) (hk : k≤n) :
    ∑ i ∈ Finset.range n,(if i<k then F i else 0)=∑ i ∈ Finset.range k,F i := by
  classical
  rw [← Finset.sum_filter]
  congr 1; ext i; simp [Finset.mem_range]; omega

private theorem log_product (n : Nat) : Real.log (partialProduct n n : ℝ)=
    ∑ i ∈ Finset.range n,(n/(i+2):Nat)*inc i := by
  unfold partialProduct
  rw [Nat.cast_prod,Real.log_prod (fun j hj => by
    have := Finset.mem_range.mp hj
    exact_mod_cast (Nat.div_pos (by omega : j+1≤n) (by omega : 0<j+1)).ne')]
  have expand (j : Nat) (hj : j<n) :
      Real.log ((n/(j+1):Nat):ℝ)=∑ i ∈ Finset.range n,if j<n/(i+2) then inc i else 0 := by
    let q := n/(j+1)
    have qp : 0<q := Nat.div_pos (by omega) (by omega)
    have test (i : Nat) : j<n/(i+2) ↔ i<q-1 := by
      change j+1≤n/(i+2) ↔ _
      rw [Nat.le_div_iff_mul_le (by omega),Nat.mul_comm (j+1),
        ← Nat.le_div_iff_mul_le (by omega : 0<j+1)]
      change i+2≤q ↔ _; omega
    simp_rw [test]
    rw [cut_sum _ _ n (by have := Nat.div_le_self n (j+1); omega),sum_inc]
    congr 1
    exact_mod_cast (show n/(j+1)=q-1+1 by omega)
  calc ∑ j ∈ Finset.range n,Real.log ((n/(j+1):Nat):ℝ) =
           ∑ j ∈ Finset.range n, ∑ i ∈ Finset.range n,if j<n/(i+2) then inc i else 0 :=
         Finset.sum_congr rfl (fun j hj => expand j (Finset.mem_range.mp hj))
       _ = _ := by
         rw [Finset.sum_comm]
         apply Finset.sum_congr rfl
         intro i _
         rw [cut_sum (fun _ => inc i) _ n (Nat.div_le_self ..)]
         simp

private theorem parts (n : Nat) :
    ∑ i ∈ Finset.range n,inc i/((i:ℝ)+2) =
      (∑ i ∈ Finset.range n,term i)+Real.log ((n:ℝ)+1)/((n:ℝ)+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ,Finset.sum_range_succ,ih]; unfold inc term; push_cast
    rw [show (n:ℝ)+1+1=n+2 by ring]
    field_simp; ring

private theorem series_summable : Summable term := by
  have pos (i : Nat) : 0 ≤ term i := div_nonneg (Real.log_nonneg (by linarith [Nat.cast_nonneg (α:=ℝ) i])) (by positivity)
  apply summable_of_sum_range_le (c:=1) pos
  intro n
  have telesc : (∑ i ∈ Finset.range n,1/(((i:ℝ)+1)*((i:ℝ)+2)))=1-1/((n:ℝ)+1) := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [Finset.sum_range_succ,ih]; push_cast
      rw [show (n:ℝ)+1+1=n+2 by ring]; field_simp; ring
  have cmp : (∑ i ∈ Finset.range n,inc i/((i:ℝ)+2))≤
      ∑ i ∈ Finset.range n,1/(((i:ℝ)+1)*((i:ℝ)+2)) := by
    apply Finset.sum_le_sum
    intro i _
    rw [← div_div]
    exact div_le_div_of_nonneg_right (inc_upper i) (by positivity)
  rw [parts,telesc] at cmp
  have lp : 0≤Real.log ((n:ℝ)+1) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α:=ℝ) n])
  linarith [show 0≤Real.log ((n:ℝ)+1)/((n:ℝ)+1) by positivity,
    show 0≤1/((n:ℝ)+1) by positivity]

private theorem finite_error (n : Nat) (hn : 0<n) :
    0 ≤ (∑ i ∈ Finset.range n,inc i/((i:ℝ)+2))-Real.log (partialProduct n n:ℝ)/n ∧
    (∑ i ∈ Finset.range n,inc i/((i:ℝ)+2))-Real.log (partialProduct n n:ℝ)/n ≤
      Real.log ((n:ℝ)+1)/n := by
  have pos : (0:ℝ)<n := by exact_mod_cast hn
  have f (i : Nat) : 0 ≤ (n:ℝ)/((i:ℝ)+2)-(n/(i+2):Nat) ∧
      (n:ℝ)/((i:ℝ)+2)-(n/(i+2):Nat) ≤ 1 := by
    have dpos : (0:ℝ)<(i:ℝ)+2 := by positivity
    have lo : (↑(n/(i+2)) : ℝ)*((i:ℝ)+2) ≤ n := by exact_mod_cast Nat.div_mul_le_self n (i+2)
    have hi : (n:ℝ)<(↑(n/(i+2))+1:ℝ)*((i:ℝ)+2) := by
      exact_mod_cast (Nat.div_lt_iff_lt_mul (show 0 < i+2 by omega)).mp (Nat.lt_succ_self (n/(i+2)))
    constructor
    · linarith [(le_div_iff₀ dpos).mpr lo]
    · linarith [(div_lt_iff₀ dpos).mpr hi]
  let diff := fun i : Nat => ((n:ℝ)/((i:ℝ)+2)-(n/(i+2):Nat))*inc i
  have lo : 0≤∑ i ∈ Finset.range n,diff i :=
    Finset.sum_nonneg (fun i _ => mul_nonneg (f i).1 (inc_nonneg i))
  have hi : (∑ i ∈ Finset.range n,diff i)≤∑ i ∈ Finset.range n,inc i := by
    apply Finset.sum_le_sum; intro i _
    simpa [diff] using mul_le_mul_of_nonneg_right (f i).2 (inc_nonneg i)
  rw [sum_inc] at hi
  have eq : (∑ i ∈ Finset.range n,diff i)=
      (∑ i ∈ Finset.range n,inc i/((i:ℝ)+2))*(n:ℝ)-Real.log (partialProduct n n:ℝ) := by
    rw [log_product,Finset.sum_mul,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl; intro i _; dsimp [diff]; ring
  rw [eq] at lo hi
  constructor
  · rw [sub_nonneg,div_le_iff₀ pos]; linarith
  · rw [sub_le_iff_le_add,← add_div,le_div_iff₀ pos]; linarith

private theorem product_bounds (b n m : Nat) (hb : 1≤b) (hm : m≤n) :
    1 ≤ partialProduct n m ∧ b^m*partialProduct n m≤b^n*partialProduct n n := by
  have factors : ∀ j∈Finset.range n,1≤n/(j+1) := fun j h => Nat.div_pos (by simpa using h) (by omega)
  constructor
  · apply Finset.one_le_prod'
    intro j h
    exact factors j (Finset.range_mono hm h)
  · apply Nat.mul_le_mul (Nat.pow_le_pow_right hb hm)
    exact Finset.prod_le_prod_of_subset_of_one_le' (Finset.range_mono hm) (fun j h _ => factors j h)

private theorem sandwich (b n : Nat) (hb : 1≤b) :
    b^n*partialProduct n n ≤ weighted b n ∧ weighted b n ≤ (n+1)*(b^n*partialProduct n n) := by
  constructor
  · unfold weighted; rw [Finset.sum_range_succ]; omega
  · calc weighted b n ≤ ∑ _i ∈ Finset.range (n+1), b^n*partialProduct n n := by
           apply Finset.sum_le_sum
           intro i hi
           exact (product_bounds b n i hb (by simpa using hi)).2
         _ = _ := by simp

private theorem log_over (offset : Nat) :
    Tendsto (fun n : Nat => Real.log ((n:ℝ)+1)/((n:ℝ)+offset)) atTop (𝓝 0) := by
  have logratio := Real.tendsto_pow_log_div_mul_add_atTop 1 ((offset:ℝ)-1) 1 one_ne_zero
  have shift : Tendsto (fun n : Nat => (n:ℝ)+1) atTop atTop :=
    tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  have h := logratio.comp shift
  refine h.congr (fun n => ?_)
  simp only [Function.comp_apply,pow_one,one_mul]
  rw [show (n:ℝ)+1+((offset:ℝ)-1)=n+offset by ring]

private theorem full_limit :
    Tendsto (fun n : Nat => Real.log (partialProduct n n:ℝ)/n) atTop (𝓝 (∑' i,term i)) := by
  have sm := series_summable.hasSum.tendsto_sum_nat
  have up := sm.add (log_over 1)
  rw [add_zero] at up
  have low := up.sub (log_over 0)
  rw [sub_zero] at low
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' low up ?_ ?_
  · filter_upwards [eventually_gt_atTop (0:Nat)] with n hn
    have b := (finite_error n hn).2
    rw [parts] at b; simpa using (show _ ≤ _ by simpa using (sub_le_comm.mp b))
  · filter_upwards [eventually_gt_atTop (0:Nat)] with n hn
    have b := (finite_error n hn).1
    rw [parts] at b
    simpa using (sub_nonneg.mp b)

/-- A weight b on every factor multiplies the limiting root by b. -/
theorem root_limit (b : Nat) (hb : 1≤b) :
    Tendsto (fun n : Nat => (weighted b n:ℝ)^(1/(n:ℝ))) atTop (𝓝 ((b:ℝ)*luroth)) := by
  have positive : (0:ℝ)<b := by exact_mod_cast hb
  have pp (n : Nat) : (0:ℝ)<partialProduct n n := by exact_mod_cast (product_bounds b n n hb le_rfl).1
  have termPos (n : Nat) : (0:ℝ)<(b:ℝ)^n*(partialProduct n n:ℝ) := mul_pos (pow_pos positive _) (pp n)
  have base := full_limit.const_add (Real.log b)
  have up := base.add (log_over 0)
  rw [add_zero] at up
  have h : Tendsto (fun n : Nat => Real.log (weighted b n:ℝ)/n) atTop
      (𝓝 (Real.log b+∑' i,term i)) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' base up ?_ ?_
    · filter_upwards [eventually_gt_atTop (0:Nat)] with n hn
      have nn : (n:ℝ)≠0 := by positivity
      have bound : (b:ℝ)^n*(partialProduct n n:ℝ) ≤ weighted b n := by exact_mod_cast (sandwich b n hb).1
      have le := Real.log_le_log (termPos n) bound
      rw [Real.log_mul (by positivity) (pp n).ne',Real.log_pow] at le
      apply (le_div_iff₀ (show (0:ℝ)<n by positivity)).mpr
      field_simp; nlinarith
    · filter_upwards [eventually_gt_atTop (0:Nat)] with n hn
      have nn : (n:ℝ)≠0 := by positivity
      have bound : (b:ℝ)^n*(partialProduct n n:ℝ) ≤ weighted b n := by exact_mod_cast (sandwich b n hb).1
      have upper : (weighted b n:ℝ)≤((n:ℝ)+1)*((b:ℝ)^n*partialProduct n n) := by
        exact_mod_cast (sandwich b n hb).2
      have le := Real.log_le_log ((termPos n).trans_le bound) upper
      rw [Real.log_mul (by positivity) (termPos n).ne',
        Real.log_mul (by positivity) (pp n).ne', Real.log_pow] at le
      simp only [Nat.cast_zero,add_zero]
      apply (div_le_iff₀ (show (0:ℝ)<n by positivity)).mpr
      field_simp; nlinarith
  have ex := Real.continuous_exp.continuousAt.tendsto.comp h
  rw [Real.exp_add,Real.exp_log positive] at ex
  refine ex.congr' ?_
  filter_upwards with n
  have bound : (b:ℝ)^n*(partialProduct n n:ℝ) ≤ weighted b n := by exact_mod_cast (sandwich b n hb).1
  rw [Real.rpow_def_of_pos ((termPos n).trans_le bound)]
  simp only [Function.comp_apply,div_eq_mul_inv,one_mul]

theorem hanna : Tendsto (fun n : Nat => (weighted 2 n:ℝ)^(1/(n:ℝ))) atTop (𝓝 (2*luroth)) :=
  root_limit 2 (by decide)

end Conjectures.WeightedFloorProducts
