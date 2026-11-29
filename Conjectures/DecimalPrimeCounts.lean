module

public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-! # Comparison of the prime count and nine-digit alphabets -/
@[expose] public section
namespace Conjectures.DigitSubset
open Filter Real Topology

theorem prime_blocks (t : ℕ) :
    ∀ᶠ d : ℕ in atTop, 9^(d+t) < Nat.primeCounting (10^d) := by
  have h₁ := tendsto_self_mul_const_pow_of_lt_one (r:=(9/10:ℝ)) (by norm_num) (by norm_num)
  have h₂ := tendsto_self_mul_const_pow_of_lt_one (r:=(1/10:ℝ)) (by norm_num) (by norm_num)
  have h₃ := tendsto_pow_atTop_nhds_zero_of_lt_one (r:=(1/10:ℝ)) (by norm_num) (by norm_num)
  have small : Tendsto (fun d : ℕ =>
      ((d:ℝ)*(9/10:ℝ)^d)*((9:ℝ)^t*log 10) +
      ((d:ℝ)*(1/10:ℝ)^d + (1/10:ℝ)^d)*log 10) atTop (𝓝 0) := by
    simpa using (h₁.mul_const ((9:ℝ)^t*log 10)).add ((h₂.add h₃).mul_const (log 10))
  filter_upwards [small.eventually_lt_const (log_pos (by norm_num : (1:ℝ)<2)),
    eventually_ge_atTop 1] with d hd hdpos
  have hpow : (0:ℝ)<10^d := by positivity
  have hten : (1:ℝ)<10^d := one_lt_pow₀ (by norm_num) (by omega)
  have hlog : log ((10:ℝ)^d+1) ≤ ((d:ℝ)+1)*log 10 := by
    rw [← Nat.cast_one (R:=ℝ), ← Nat.cast_add, ← Real.log_pow]
    apply Real.log_le_log (by positivity)
    rw [pow_succ]
    norm_num only [Nat.cast_one] at *
    linarith
  have hscaled := (mul_lt_mul_of_pos_right hd hpow)
  rw [div_pow,div_pow,one_pow] at hscaled
  field_simp at hscaled
  have hraw : (9:ℝ)^(d+t) * log (10^d) < (10:ℝ)^d*log 2-log ((10:ℝ)^d+1) := by
    rw [pow_add,Real.log_pow]
    nlinarith
  have hp := Chebyshev.pi_ge (10^d)
  push_cast at hp
  have hr := (lt_div_iff₀ (log_pos hten)).2 hraw |>.trans_le hp
  exact_mod_cast hr

end Conjectures.DigitSubset
