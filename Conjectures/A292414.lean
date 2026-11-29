/-
Kotesovec’s logarithmic asymptotic

What is the leading asymptotic term of the logarithm of the nth coefficient of the
weighted infinite product?

For each n, take the coefficient of xⁿ in the infinite product ∏_{k≥1}(1+2ⁿxᵏ). Vaclav
Kotesovec conjectured in 2018 that the logarithm of this coefficient is asymptotic to √2
log(2) n^(3/2). The proof establishes convergence of the formal product and identifies
its coefficient with a sum over partitions of n into distinct parts.

Writing m = ⌊√(2n)⌋, each partition has at most m parts. A partition with m−1 parts
exists for every n ≥ 2. Since each part contributes a weight of 2ⁿ, these facts put the
coefficient between 2^(n(m−1)) and 2^(n(m+1)). Taking logarithms gives the claimed limit.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A292414.md
-/

import Conjectures.A292414Partitions
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! # Kotesovec’s logarithmic asymptotic for weighted distinct partitions -/

namespace A292414
open Filter Asymptotics
open scoped Topology Asymptotics

private theorem log_bounds (n : ℕ) (hn : 2 ≤ n) :
    (n:ℝ)*(Real.sqrt (2*n)-2)*Real.log 2 ≤ Real.log (a n) ∧
    Real.log (a n) ≤ n*(Real.sqrt (2*n)+2)*Real.log 2 := by
  obtain ⟨hl,hu⟩ := bounds n hn
  let m := (2*n).sqrt
  have hm : 1 ≤ m := Nat.le_sqrt.mpr (by omega)
  have hmle : (m:ℝ) ≤ Real.sqrt (2*n) := by
    apply (Real.le_sqrt (by positivity) (by positivity)).mpr
    exact_mod_cast Nat.sqrt_le' (2*n)
  have hmlt : Real.sqrt (2*n)<(m:ℝ)+1 := by
    apply (Real.sqrt_lt' (by positivity)).mpr
    exact_mod_cast Nat.lt_succ_sqrt' (2*n)
  have hL : (2:ℝ)^(n*(m-1)) ≤ (a n:ℝ) := by exact_mod_cast hl
  have hU : (a n:ℝ) ≤ (2:ℝ)^(n*(m+1)) := by exact_mod_cast hu
  have hl' := Real.log_le_log (by positivity) hL
  have hu' := Real.log_le_log (lt_of_lt_of_le (by positivity) hL) hU
  rw [Real.log_pow] at hl' hu'
  simp only [Nat.cast_mul,Nat.cast_sub hm,Nat.cast_one,Nat.cast_add] at hl' hu'
  have hlog : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  constructor
  · refine le_trans ?_ hl'
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (by linarith) (by positivity)) hlog
  · refine le_trans hu' ?_
    exact mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left (by linarith) (by positivity)) hlog

private theorem main_term (n : ℕ) (hn : 0<n) :
    Real.sqrt 2 * Real.log 2 * (n:ℝ)^(3/2:ℝ) =
      (n:ℝ)*Real.sqrt (2*n)*Real.log 2 := by
  rw [show (3/2:ℝ)=1+1/2 by norm_num,Real.rpow_add (by positivity),Real.rpow_one,
    ← Real.sqrt_eq_rpow,Real.sqrt_mul (by norm_num)]
  ring

/-- The quotient converges to one from the actual generating-product coefficients. -/
theorem ratio_limit : Tendsto
    (fun n : ℕ => Real.log (a n)/(Real.sqrt 2 * Real.log 2 * (n:ℝ)^(3/2:ℝ)))
    atTop (𝓝 1) := by
  let e := fun n : ℕ => 2/Real.sqrt (2*(n:ℝ))
  have he : Tendsto e atTop (𝓝 0) := by
    have h : Tendsto (fun n : ℕ => 2*(n:ℝ)) atTop atTop :=
      tendsto_natCast_atTop_atTop.const_mul_atTop (by norm_num)
    have hi := tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp h)
    simpa only [e,div_eq_mul_inv,mul_zero,Function.comp_def] using hi.const_mul 2
  have below : Tendsto (fun n => 1-e n) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).sub he
  have above : Tendsto (fun n => 1+e n) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x := (1:ℝ))).add he
  have hb (n : ℕ) (hn : 2 ≤ n) :
      1-e n ≤ Real.log (a n)/(Real.sqrt 2*Real.log 2*(n:ℝ)^(3/2:ℝ)) ∧
      Real.log (a n)/(Real.sqrt 2*Real.log 2*(n:ℝ)^(3/2:ℝ)) ≤ 1+e n := by
    obtain ⟨hl,hu⟩ := log_bounds n hn
    have hpos : 0 < (n:ℝ) := by exact_mod_cast (show 0<n by omega)
    have hs : 0 < Real.sqrt (2*(n:ℝ)) := Real.sqrt_pos.mpr (by positivity)
    have hg : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hd : 0 < (n:ℝ)*Real.sqrt (2*n)*Real.log 2 := by positivity
    rw [main_term n (by omega),le_div_iff₀ hd,div_le_iff₀ hd]
    dsimp only [e]
    constructor
    · calc
        (1-2/Real.sqrt (2*(n:ℝ)))*(n*Real.sqrt (2*n)*Real.log 2) =
            n*(Real.sqrt (2*n)-2)*Real.log 2 := by field_simp [hs.ne']
        _ ≤ _ := hl
    · calc
        _ ≤ n*(Real.sqrt (2*n)+2)*Real.log 2 := hu
        _ = (1+2/Real.sqrt (2*(n:ℝ)))*(n*Real.sqrt (2*n)*Real.log 2) := by
          field_simp [hs.ne']
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' below above
  · filter_upwards [eventually_ge_atTop 2] with n hn using (hb n hn).1
  · filter_upwards [eventually_ge_atTop 2] with n hn using (hb n hn).2

theorem asymptotic :
    (fun n : ℕ => Real.log (a n)) ~[atTop]
      (fun n : ℕ => Real.sqrt 2 * Real.log 2 * (n:ℝ)^(3/2:ℝ)) :=
  isEquivalent_of_tendsto_one ratio_limit

#print axioms ratio_limit
#print axioms asymptotic
end A292414
