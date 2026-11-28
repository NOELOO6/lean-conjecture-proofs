module

public import Conjectures.StaircaseLevels
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Limits of consecutive column ratios -/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Filter
open scoped Topology

theorem level_limit {k : ℕ} (hk : 0<k) :
    Tendsto (fun n : ℕ => (levels n k:ℝ)/n) atTop (𝓝 (1/(k:ℝ))) := by
  have lower : Tendsto (fun n : ℕ => (1-((base k:ℝ)+k)/n)/k) atTop (𝓝 (1/(k:ℝ))) := by
    simpa using ((tendsto_const_nhds (x:= (1:ℝ))).sub
      (tendsto_const_div_atTop_nhds_zero_nat ((base k:ℝ)+k))).div_const (k:ℝ)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' lower tendsto_const_nhds
  · filter_upwards [eventually_ge_atTop (base k),eventually_ge_atTop 1] with n hb hn
    have b := (levels_bounds hk hb).2
    have b' : (n:ℝ)<k*((levels n k:ℝ)+1)+base k := by exact_mod_cast b
    have nk : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
    have kk : (0:ℝ)<k := by exact_mod_cast hk
    field_simp [nk.ne',kk.ne']
    nlinarith
  · filter_upwards [eventually_ge_atTop (base k),eventually_ge_atTop 1] with n hb hn
    have a := (levels_bounds hk hb).1
    have a' : (k:ℝ)*(levels n k:ℝ)+base k≤n := by exact_mod_cast a
    have nk : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
    have kk : (0:ℝ)<k := by exact_mod_cast hk
    exact (div_le_div_iff₀ nk kk).2 (by nlinarith [show (0:ℝ)≤base k by positivity])

theorem run_limit {k : ℕ} (hk : 0<k) :
    Tendsto (fun n : ℕ => (run n k:ℝ)/n) atTop (𝓝 (1/((k:ℝ)*(k+1)))) := by
  have h := (level_limit hk).sub (level_limit (Nat.zero_lt_succ k))
  have kk : (0:ℝ)<k := by exact_mod_cast hk
  convert h.congr' ?_ using 1
  · push_cast; field_simp; ring
  · filter_upwards [eventually_ge_atTop (tri k)] with n hn
    simp only [Pi.sub_apply,run,Nat.cast_sub (positive_run hk hn).le,sub_div]

theorem column_ratio {k : ℕ} (hk : 0<k) :
    Tendsto (fun n : ℕ => (run n (k+1):ℝ)/(run n k:ℝ)) atTop (𝓝 ((k:ℝ)/(k+2))) := by
  have kk : (0:ℝ)<k := by exact_mod_cast hk
  have h := (run_limit (Nat.zero_lt_succ k)).div (run_limit hk) (by positivity)
  convert h.congr' ?_ using 1
  · push_cast; field_simp; ring
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have nz : (n:ℝ)≠0 := by exact_mod_cast (show n≠0 by omega)
    change (_ / (n:ℝ)) / (_ / (n:ℝ))=_
    rw [div_div_div_cancel_right₀ nz]

end Conjectures.DivisorStaircase
