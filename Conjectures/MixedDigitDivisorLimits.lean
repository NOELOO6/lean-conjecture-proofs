module

public import Conjectures.MixedDigitAverages
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Limiting joint divisibility for every fixed divisor of a place value -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter Topology
noncomputable section

def invsq (d : ℕ) : ℝ := 1/(d:ℝ)^2

theorem invsq_nonneg (d : ℕ) : 0 ≤ invsq d := by unfold invsq; positivity

theorem invsq_le_one (d : ℕ) (hd : 0<d) : invsq d≤1 := by
  have h : (1:ℝ)≤d := by exact_mod_cast hd
  exact (div_le_one (by positivity : (0:ℝ)<(d:ℝ)^2)).mpr (by nlinarith)

theorem width_fraction (R : Radix) {N k j : ℕ} (hN : weight R (k+3)≤N) (hj : j≤k+2)
    (hkj : k≤j) : (weight R j:ℝ)/N ≤ 1/(R.r k:ℝ) := by
  have pos := (weight_pos R (k+3)).trans_le hN
  have hp := radix_pos R k
  have hr : weight R j*R.r k ≤ N := calc
    _ ≤ weight R j*R.r j := Nat.mul_le_mul_left _ (R.mono hkj)
    _ = weight R (j+1) := (weight_next R j).symm
    _ ≤ weight R (k+3) := (weight_strict R).monotone (by omega)
    _ ≤ N := hN
  apply (div_le_div_iff₀ (by exact_mod_cast pos) (by exact_mod_cast hp)).mpr
  simpa using (show (weight R j:ℝ)*R.r k ≤ N by exact_mod_cast hr)

theorem inv_radix_limit (R : Radix) :
    Tendsto (fun N => 1/(R.r (level R N):ℝ)) atTop (𝓝 0) := by
  have top : Tendsto (fun N => (R.r (level R N):ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (radix_limit R)
  simpa only [Function.comp_def,one_div] using tendsto_inv_atTop_zero.comp top

theorem divisor_converges (R : Radix) {d K : ℕ} (hd : 0<d) (hK : d∣weight R K) :
    Tendsto (mean (both R d)) atTop (𝓝 (invsq d)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have lim := (inv_radix_limit R).const_mul 2
  have small : ∀ᶠ N in atTop, 2*(1/(R.r (level R N):ℝ))<ε :=
    (show Tendsto (fun N => 2*(1/(R.r (level R N):ℝ))) atTop (𝓝 0) by simpa using lim).eventually_lt_const hε
  filter_upwards [small,eventually_ge_atTop (weight R 3),(level_limit R).eventually_ge_atTop K]
    with N hsmall hN hlevel
  let k := level R N
  have w0 := weight_pos R (k+1)
  have r0 := radix_pos R k
  have dr : (1:ℝ)≤d := by exact_mod_cast hd
  have Wb := band_lower R hN
  have npos := (weight_pos R 3).trans_le hN
  have hdw : d∣weight R k := hK.trans (weight_dvd R hlevel)
  have loc (H : ℕ) :
      |total (both R d) (weight R (k+1)) H-(weight R (k+1):ℝ)*invsq d| ≤
        (weight R (k+1):ℝ)*(1/(R.r k:ℝ)) := by
    have B := small_block R k H d hd hdw
    rw [invsq,mul_one_div]
    apply B.trans
    rw [weight_next];push_cast
    have nz : (R.r k:ℝ)≠0 := by exact_mod_cast r0.ne'
    field_simp
    exact le_mul_of_one_le_right (by positivity) dr
  have b := mean_error (both R d) npos w0 (invsq_nonneg d) (invsq_le_one d hd)
    (by positivity : 0≤1/(R.r k:ℝ)) (fun n => ⟨both_nonneg _ _ _,both_le _ _ _⟩) loc
  have hwidth := width_fraction R (j:=k+1) Wb (by omega) (by omega)
  rw [Real.dist_eq]
  change 2*(1/(R.r k:ℝ))<ε at hsmall
  linarith

end
end Conjectures.MixedDigit
