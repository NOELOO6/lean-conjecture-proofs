module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic

/-! # Limits of normalized integer quotients and factorial tails -/

@[expose] public section
namespace Conjectures.FactorialAverages
open Filter Topology Finset

noncomputable def flRatio (n k : ℕ) : ℝ := ((n/k:ℕ):ℝ)/n

theorem flRatio_le {n k : ℕ} (hk : 0 < k) : flRatio n k ≤ 1/k := by
  rcases eq_or_ne n 0 with rfl|hn
  · simp [flRatio]
  · have nr : (0:ℝ)<n := by exact_mod_cast Nat.pos_of_ne_zero hn
    have kr : (0:ℝ)<k := by exact_mod_cast hk
    rw [flRatio,div_le_div_iff₀ nr kr,one_mul]
    exact_mod_cast Nat.div_mul_le_self n k

theorem flRatio_limit (k : ℕ) (hk : 0 < k) :
    Tendsto (fun n => flRatio n k) atTop (𝓝 (1/k)) := by
  have inv : Tendsto (fun n : ℕ => (n:ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' (g:=fun n : ℕ => 1/(k:ℝ)-(n:ℝ)⁻¹)
      (h:=fun _ => 1/(k:ℝ)) (by simpa using tendsto_const_nhds.sub inv) tendsto_const_nhds
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have nr : (0:ℝ)<n := by exact_mod_cast hn
    have kr : (0:ℝ)<k := by exact_mod_cast hk
    have rem := Nat.mod_lt n hk
    have recur := Nat.mod_add_div n k
    have bound : n ≤ (n/k)*k+k := by nlinarith
    have realBound : (n:ℝ) ≤ ((n/k:ℕ):ℝ)*k+k := by exact_mod_cast bound
    unfold flRatio
    field_simp
    nlinarith
  · exact Eventually.of_forall (fun _ => flRatio_le hk)

theorem div_atTop (k : ℕ) (hk : 0 < k) : Tendsto (fun n : ℕ => n/k) atTop atTop := by
  apply tendsto_atTop.mpr
  intro b
  filter_upwards [eventually_ge_atTop (b*k)] with n hn
  exact (Nat.le_div_iff_mul_le hk).mpr hn

theorem inv_factorial_sum : Summable (fun j : ℕ => ((j+1).factorial:ℝ)⁻¹) := by
  have all : Summable (fun j : ℕ => (j.factorial:ℝ)⁻¹) := by simpa using Real.summable_pow_div_factorial 1
  exact (summable_nat_add_iff 1).mpr all

theorem tail_factorial {r j : ℕ} (hr : 0 < r) :
    ((r+j).factorial:ℝ)⁻¹ ≤ (r.factorial:ℝ)⁻¹*(1/2:ℝ)^j := by
  have bound : r.factorial*2^j ≤ (r+j).factorial := by
    induction j with
    | zero => simp
    | succ j ih =>
      change r.factorial*2^(j+1) ≤ ((r+j)+1).factorial
      rw [Nat.factorial_succ,pow_succ]
      calc
        _ = 2*(r.factorial*2^j) := by ring
        _ ≤ (r+j+1)*(r+j).factorial := Nat.mul_le_mul (by omega) ih
  have h : (r.factorial:ℝ)*2^j ≤ ((r+j).factorial:ℝ) := by exact_mod_cast bound
  calc
    _ ≤ ((r.factorial:ℝ)*2^j)⁻¹ := inv_anti₀ (by positivity) h
    _ = _ := by simp only [mul_inv_rev,one_div,inv_pow];rw [mul_comm]

end Conjectures.FactorialAverages
