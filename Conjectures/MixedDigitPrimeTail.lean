module

public import Conjectures.MixedDigitTailBounds
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.Normed.Group.Tannery

/-! # The contribution of primes beyond the finite sieve vanishes -/
@[expose] public section
namespace Conjectures.MixedDigit
open Finset Filter Topology
noncomputable section

theorem tailSq_limit : Tendsto tailSq atTop (𝓝 0) := by
  have h : Tendsto (fun cut : ℕ => ∑' d : ℕ, if cut≤d then invsq d else 0) atTop
      (𝓝 (∑' _ : ℕ,(0:ℝ))) := by
    apply tendsto_tsum_of_dominated_convergence summable_sq
    · intro d
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_gt_atTop d] with cut hcut
      simp [Nat.not_le_of_lt hcut]
    · apply Eventually.of_forall
      intro cut d
      split <;> simp [Real.norm_eq_abs,abs_of_nonneg (invsq_nonneg d),invsq_nonneg]
  change Tendsto (fun cut : ℕ => ∑' d : ℕ, if cut≤d then invsq d else 0) _ _
  simpa only [tsum_zero] using h

theorem prime_density_zero :
    Tendsto (fun n : ℕ => (Nat.primeCounting n:ℝ)/n) atTop (𝓝 0) := by
  have top : Tendsto (fun n : ℕ => (n:ℝ)) atTop atTop := tendsto_natCast_atTop_atTop
  have bound := top.eventually (Chebyshev.eventually_primeCounting_le (by norm_num : (0:ℝ)<1))
  have zero := (tendsto_inv_atTop_zero.comp (Real.tendsto_log_atTop.comp top)).const_mul (Real.log 4+1)
  apply squeeze_zero' (Eventually.of_forall (fun n => by positivity)) _ (by simpa using zero)
  filter_upwards [bound,eventually_gt_atTop 0] with n h hn
  simp only [Nat.floor_natCast] at h
  have nr : (0:ℝ)<n := by exact_mod_cast hn
  apply (div_le_iff₀ nr).mpr
  exact h.trans_eq (by simp only [Function.comp_def,div_eq_mul_inv];ring)


def remainder (R : Radix) (N : ℕ) : ℝ :=
  let k := level R N
  64*((Nat.primeCounting (cutoff R k):ℝ)/cutoff R k)+1/R.r k

theorem remainder_limit (R : Radix) : Tendsto (remainder R) atTop (𝓝 0) := by
  have ct : Tendsto (fun N => cutoff R (level R N)) atTop atTop := by
    apply tendsto_atTop_mono _ (radix_limit R)
    intro N
    dsimp [cutoff]
    have hr := radix_pos R (level R N)
    nlinarith
  change Tendsto (fun N => 64*((Nat.primeCounting (cutoff R (level R N)):ℝ)/cutoff R (level R N))+1/(R.r (level R N):ℝ)) _ _
  simpa only [Function.comp_def,mul_zero,add_zero] using
    ((prime_density_zero.comp ct).const_mul 64).add (inv_radix_limit R)

theorem bad_mean (R : Radix) (cut : ℕ) {N : ℕ} (hN : weight R 3≤N) :
    mean (bigHit R cut) N ≤ 2*tailSq cut+remainder R N := by
  let k := level R N
  let L := weight R (k+2)
  let P : ℝ := Nat.primeCounting (cutoff R k)
  let r := R.r k
  have hr := radix_pos R k
  have hw := weight_pos R k
  have r0 : (0:ℝ)<r := by exact_mod_cast hr
  have P0 : 0≤P := by dsimp [P];positivity
  have grow := R.mono (Nat.le_succ k)
  have scale : (2*weight R k:ℝ)*P ≤ L*(64*(P/(cutoff R k:ℝ))) := by
    have c : (cutoff R k:ℝ)=32*(r:ℝ)^2 := by dsimp [cutoff,r];push_cast;ring
    rw [c]
    dsimp [L]
    rw [weight_next,weight_next]
    push_cast
    have g : (r:ℝ)≤R.r (k+1) := by exact_mod_cast grow
    field_simp
    dsimp only [r] at *
    nlinarith [mul_nonneg P0 (mul_nonneg r0.le (sub_nonneg.mpr g))]
  have full (j : ℕ) (hj : j<N/L) : total (bigHit R cut) L j ≤
      L*(2*tailSq cut + 64*(P/(cutoff R k:ℝ))) := by
    have e := bad_block R k cut j N (band_upper R N) hj
    change total _ L j ≤ (L:ℝ)*_+_ at e
    rw [mul_add]
    exact e.trans (add_le_add_right scale _)
  have nn := (weight_pos R 3).trans_le hN
  have b := mean_upper (bigHit R cut) nn (weight_pos R (k+2))
    (c:=2*tailSq cut+64*(P/(cutoff R k:ℝ))) (by have := tailSq_nonneg cut;positivity)
    (fun n _ => mark_le_one _) full
  have w := width_fraction R (j:=k+2) (band_lower R hN) (by omega) (by omega)
  change mean _ _ ≤ 2*tailSq cut+(64*(P/(cutoff R k:ℝ))+1/r)
  dsimp only [L,k,r,P] at *
  linarith

end
end Conjectures.MixedDigit
