module
public import Conjectures.A331404Coefficients
public import Mathlib.Analysis.Calculus.IteratedDeriv.ConvergenceOnBall

public section

/-! # The exact convergence radius for OEIS A331404

Cauchy's theorem on each smaller closed disk gives the lower bound. The
identity H(w)V(G(w)) = exp(w) gives the upper bound at w = iπ/3, where
H vanishes and exp does not.
-/

namespace A331404
open Set Filter Complex Metric
open scoped Topology NNReal ENNReal ENNReal
noncomputable section

private theorem on_smaller {r : ℝ≥0} (hr : 0<r) (hrR : (r:ℝ)<R) :
    HasFPowerSeriesOnBall V series 0 r := by
  have hd := V_analytic.differentiableOn.mono (Metric.closedBall_subset_ball hrR)
  have hp := hd.hasFPowerSeriesOnBall hr
  rwa [hp.hasFPowerSeriesAt.eq_formalMultilinearSeries V_series] at hp

theorem radius_lower : ENNReal.ofReal R≤series.radius := by
  apply ENNReal.le_of_forall_nnreal_lt
  intro r hr
  rcases eq_or_lt_of_le (show 0≤r from bot_le) with h | h
  · subst r
    simp
  · apply (on_smaller h _).r_le
    rwa [← ENNReal.ofReal_coe_nnreal,ENNReal.ofReal_lt_ofReal_iff R_pos] at hr

theorem sum_agrees {z : ℂ} (hz : ‖z‖<R) : series.sum z=V z := by
  obtain ⟨t,hzt,ht⟩ := exists_between hz
  let r : ℝ≥0 := ⟨t,(norm_nonneg z).trans hzt.le⟩
  have hr : 0<r := (norm_nonneg z).trans_lt hzt
  have hp := on_smaller hr ht
  have hz' : z∈eball (0:ℂ) (r:ℝ≥0∞) := by
    rw [Metric.eball_coe,mem_ball_zero_iff]
    exact hzt
  simpa only [zero_add] using (hp.sum hz').symm

private def ordinate (t : ℝ) := 2*Real.sin t-t
private def point (t : ℝ) : ℂ := (t:ℂ)*I

private theorem image_point (t : ℝ) : G (point t)=(ordinate t : ℂ)*I := by
  simp only [point,G,ordinate,Complex.sinh_mul_I,Complex.ofReal_sub,
    Complex.ofReal_mul,Complex.ofReal_ofNat,Complex.ofReal_sin]
  ring

private theorem ordinate_end : ordinate theta=R := by
  dsimp only [ordinate,R]
  rw [show Real.sin theta=Real.sqrt 3/2 from Real.sin_pi_div_three]
  ring

private theorem norm_image (t : ℝ) : ‖G (point t)‖=|ordinate t| := by
  rw [image_point,norm_mul,Complex.norm_I,mul_one,Complex.norm_real,Real.norm_eq_abs]

private theorem ordinate_strict : StrictMonoOn ordinate (Icc 0 theta) := by
  apply strictMonoOn_of_deriv_pos (convex_Icc ..)
  · exact ((continuous_const.mul Real.continuous_sin).sub continuous_id).continuousOn
  · intro t ht
    rw [interior_Icc] at ht
    have hc := Real.cos_lt_cos_of_nonneg_of_le_pi ht.1.le (show theta≤Real.pi by dsimp [theta];linarith [Real.pi_pos]) ht.2
    rw [show Real.cos theta = 1/2 from Real.cos_pi_div_three] at hc
    have hd : HasDerivAt ordinate (2*Real.cos t-1) t :=
      ((Real.hasDerivAt_sin t).const_mul 2).sub (hasDerivAt_id t)
    rw [hd.deriv]
    linarith

private theorem point_inside {t : ℝ} (ht : t∈Ioo 0 theta) :
    point t ∈ strip ∧ ‖G (point t)‖<R := by
  have hmem := Ioo_subset_Icc_self ht
  have hi := ordinate_strict hmem (right_mem_Icc.mpr theta_pos.le) ht.2
  have lo := ordinate_strict (left_mem_Icc.mpr theta_pos.le) hmem ht.1
  have ht0 : 0<ordinate t := by simpa [ordinate] using lo
  constructor
  · simpa [strip,point,abs_of_pos ht.1] using ht.2
  · simpa only [norm_image,abs_of_pos ht0,ordinate_end] using hi

theorem radius_upper : series.radius≤ENNReal.ofReal R := by
  by_contra! hlarge
  have hcrit : G (point theta) ∈ eball (0:ℂ) series.radius := by
    rw [Metric.mem_eball,edist_dist,dist_zero_right,norm_image,ordinate_end,abs_of_pos R_pos]
    exact hlarge
  have cont := (series.analyticOnNhd _ hcrit).continuousAt
  have pcont : Continuous point := Complex.continuous_ofReal.mul continuous_const
  have Hcont : Continuous H := (continuous_const.mul Complex.continuous_cosh).sub continuous_const
  have hl : ContinuousAt (fun t => H (point t)*series.sum (G (point t))) theta :=
    (Hcont.comp pcont).continuousAt.mul (cont.comp (f := fun t : ℝ => G (point t)) (G_continuous.comp pcont).continuousAt)
  have hr : ContinuousAt (fun t => Complex.exp (point t)) theta := (Complex.continuous_exp.comp pcont).continuousAt
  have heq : (fun t => H (point t)*series.sum (G (point t))) =ᶠ[𝓝[<] theta]
      (fun t => Complex.exp (point t)) := by
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (lt_mem_nhds theta_pos)] with t ht hpos
    have ⟨hs,hg⟩ := point_inside (t := t) ⟨hpos,ht⟩
    rw [sum_agrees hg,V_value hg,W_left hs]
    field_simp [H_ne hs]
  have hh := tendsto_nhds_unique (hl.continuousWithinAt.tendsto.congr' heq) hr.continuousWithinAt.tendsto
  have hzero : H (point theta)=0 := by
    rw [H,point,Complex.cosh_mul_I,← Complex.ofReal_cos,show Real.cos theta=1/2 from Real.cos_pi_div_three]
    norm_num
  change H (point theta)*series.sum (G (point theta))=Complex.exp (point theta) at hh
  rw [hzero,zero_mul] at hh
  exact Complex.exp_ne_zero _ hh.symm

theorem exact_radius : series.radius=ENNReal.ofReal (Real.sqrt 3-Real.pi/3) :=
  le_antisymm radius_upper radius_lower

/-- The proposed inverse claim is false, its stated radius is exact, and the
normalized primitive of the exponential generating function gives the actual
local inverse of h. -/
theorem resolution : (¬ conjecture) ∧
    series.radius=ENNReal.ofReal (Real.sqrt 3-Real.pi/3) ∧
    U 0=1 ∧ HasFPowerSeriesAt (deriv U) series 0 ∧
    h ∘ U =ᶠ[𝓝 0] id ∧ U ∘ h =ᶠ[𝓝 1] id := by
  refine ⟨disproof,exact_radius,U_zero,V_series,?_,left_corrected⟩
  exact mem_of_superset (Metric.ball_mem_nhds 0 R_pos)
    (fun _ hz => right_corrected (mem_ball_zero_iff.mp hz))

#print axioms resolution
#print axioms exact_radius
end
end A331404
