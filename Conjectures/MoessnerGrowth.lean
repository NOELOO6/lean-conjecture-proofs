module

public import Conjectures.MoessnerPrimeBounds
public import Mathlib.Analysis.SpecialFunctions.Stirling

/-! # Correct logarithmic growth of the prime-input Moessner row sums -/

@[expose] public section
namespace Conjectures.Moessner
open Filter Real
open scoped Topology

theorem log_bounds {n : ℕ} (hn : 16≤n) :
    (n:ℝ)*log n-n≤log (rowSum primes n) ∧ log (rowSum primes n)≤(n:ℝ)*log n+4*log n := by
  obtain ⟨low,high⟩ := two_sided hn
  have hp : 0<(n:ℝ) := by exact_mod_cast (show 0<n by omega)
  have pos : (0:ℝ)<n.factorial := by positivity
  have ps : (0:ℝ)<rowSum primes n := pos.trans_le (by exact_mod_cast low)
  have lower := Stirling.le_log_factorial_stirling (show n≠0 by omega)
  have g := Real.log_nonneg (show (1:ℝ)≤n by exact_mod_cast (show 1≤n by omega))
  have pi := Real.log_nonneg (show 1≤2*Real.pi by linarith [Real.two_le_pi])
  constructor
  · have le := Real.log_le_log pos (show (n.factorial:ℝ)≤rowSum primes n by exact_mod_cast low)
    linarith
  · have le := Real.log_le_log ps (show (rowSum primes n:ℝ)≤(n:ℝ)^4*n.factorial by exact_mod_cast high)
    have fac := Real.log_le_log pos (show (n.factorial:ℝ)≤(n:ℝ)^n by exact_mod_cast n.factorial_le_pow)
    rw [Real.log_mul (by positivity) pos.ne',Real.log_pow] at le
    rw [Real.log_pow] at fac
    push_cast at le
    linarith

theorem logarithmic_limit :
    Tendsto (fun n : ℕ => Real.log (rowSum primes n)/((n:ℝ)*Real.log n)) atTop (𝓝 1) := by
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop := Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have lo : Tendsto (fun n : ℕ => 1-(Real.log n)⁻¹) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ))).sub (tendsto_inv_atTop_zero.comp hlog)
  have hi : Tendsto (fun n : ℕ => 1+4/(n:ℝ)) atTop (𝓝 1) := by
    simpa using (tendsto_const_nhds (x:=(1:ℝ))).add (tendsto_const_div_atTop_nhds_zero_nat (4:ℝ))
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' lo hi
  · filter_upwards [eventually_ge_atTop 16] with n hn
    have p : 1<(n:ℝ) := by exact_mod_cast (show 1<n by omega)
    have l := Real.log_pos p
    apply (le_div_iff₀ (mul_pos (by linarith) l)).mpr
    calc
      (1-(Real.log n)⁻¹)*((n:ℝ)*Real.log n)=(n:ℝ)*Real.log n-n := by field_simp [l.ne']
      _ ≤ _ := (log_bounds hn).1
  · filter_upwards [eventually_ge_atTop 16] with n hn
    have p : 1<(n:ℝ) := by exact_mod_cast (show 1<n by omega)
    have l := Real.log_pos p
    apply (div_le_iff₀ (mul_pos (by linarith) l)).mpr
    calc
      _ ≤ (n:ℝ)*Real.log n+4*Real.log n := (log_bounds hn).2
      _ = (1+4/(n:ℝ))*((n:ℝ)*Real.log n) := by field_simp [show (n:ℝ)≠0 by linarith]

theorem linear_gap :
    Tendsto (fun n : ℕ => Real.log (rowSum primes n)-(2*n-3:ℝ)) atTop atTop := by
  have hlog : Tendsto (fun n : ℕ => Real.log n) atTop atTop := Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  apply tendsto_atTop_mono' _ _ (tendsto_natCast_atTop_atTop (R:=ℝ))
  filter_upwards [eventually_ge_atTop 16,hlog.eventually_ge_atTop 4] with n hn hl
  have l := (log_bounds hn).1
  have p := mul_le_mul_of_nonneg_left hl (show (0:ℝ)≤n by positivity)
  linarith

end Conjectures.Moessner
