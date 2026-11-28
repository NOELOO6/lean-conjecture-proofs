module
public import Conjectures.A331404
public import Conjectures.A331404Inverse
public import Mathlib.Analysis.Complex.CauchyIntegral

public section

/-! # The corrected inverse and its exponential generating function

The inverse is U = exp W. Its derivative V satisfies the functional
equation V(z) = 1 + (U(z)−1)V(−z). Differentiating that equation at zero
recovers precisely the signed binomial recurrence in the OEIS entry.
-/

namespace A331404
open Set Filter Complex Metric Finset
open scoped Topology
noncomputable section

@[expose] def U (z : ℂ) := Complex.exp (W z)
@[expose] def V : ℂ → ℂ := deriv U

theorem U_zero : U 0=1 := by simp [U,W_zero]
theorem U_derivative {z : ℂ} (hz : ‖z‖<R) :
    HasDerivAt U (Complex.exp (W z)/H (W z)) z := by
  rw [div_eq_mul_inv]
  exact (W_strict hz).hasDerivAt.cexp

theorem V_value {z : ℂ} (hz : ‖z‖<R) : V z=Complex.exp (W z)/H (W z) := (U_derivative hz).deriv

theorem V_zero : V 0=1 := by
  rw [V_value (by simpa using R_pos),W_zero,H]
  norm_num

theorem U_analytic : AnalyticOnNhd ℂ U (ball 0 R) := by
  apply DifferentiableOn.analyticOnNhd _ isOpen_ball
  exact fun z hz => (U_derivative (mem_ball_zero_iff.mp hz)).differentiableAt.differentiableWithinAt

theorem V_analytic : AnalyticOnNhd ℂ V (ball 0 R) := U_analytic.deriv

theorem right_corrected {z : ℂ} (hz : ‖z‖<R) : h (U z)=z := by
  have hs := abs_lt.mp (show |(W z).im|<theta from W_mem hz)
  have logeq := Complex.log_exp (x := W z) (by dsimp [theta] at hs;linarith [Real.pi_pos])
    (by dsimp [theta] at hs;linarith [Real.pi_pos])
  rw [U,h,logeq,← Complex.exp_neg]
  calc
    _ = G (W z) := by unfold G Complex.sinh; ring
    _ = z := W_right hz

theorem left_corrected : U ∘ h =ᶠ[𝓝 1] id := by
  have hl : ContinuousAt Complex.log 1 := (Complex.hasDerivAt_log Complex.one_mem_slitPlane).continuousAt
  have hw : Complex.log (1:ℂ) ∈ strip := by simpa [strip] using theta_pos
  filter_upwards [hl.preimage_mem_nhds (strip_open.mem_nhds hw),
    IsOpen.mem_nhds isOpen_ne (one_ne_zero : (1:ℂ)≠0)] with z hz hn
  have hG : h z=G (Complex.log z) := by simp [h,G,Complex.sinh,Complex.exp_neg,Complex.exp_log hn]; ring
  change Complex.exp (W (h z))=z
  rw [hG,W_left hz,Complex.exp_log hn]

theorem functional_equation {z : ℂ} (hz : ‖z‖<R) :
    V z = 1+(U z-1)*V (-z) := by
  rw [V_value hz,V_value (by simpa using hz : ‖-z‖<R),U,W_neg hz]
  have he : H (-W z)=H (W z) := by simp [H]
  rw [he]
  field_simp [H_ne (W_mem hz)]
  rw [H,Complex.cosh,Complex.exp_neg]
  field_simp
  ring

private theorem D_U_sub (n : ℕ) : iteratedDeriv (n+1) (fun z => U z-1) 0 = iteratedDeriv n V 0 := by
  have he : (fun z => U z-1) = (fun z => (-1:ℂ)+U z) := by ext z;ring
  rw [he,iteratedDeriv_const_add (by omega),iteratedDeriv_succ']
  rfl

/-- Every Taylor derivative of the analytic function V is the corresponding
integer from the defining recurrence. -/
theorem V_derivatives (n : ℕ) : iteratedDeriv n V 0 = (a n : ℂ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => simpa [first_values.1] using V_zero
    | succ n =>
      have h0 : (0:ℂ)∈ball 0 R := mem_ball_self R_pos
      have fEq : V =ᶠ[𝓝 (0:ℂ)] (fun z => 1+(U z-1)*V (-z)) :=
        mem_of_superset (isOpen_ball.mem_nhds h0) fun _ hz => functional_equation (mem_ball_zero_iff.mp hz)
      have eq := (fEq.iteratedDeriv (n+1)).eq_of_nhds
      rw [iteratedDeriv_const_add (by omega)] at eq
      have hleft : ContDiffAt ℂ (n+1 : ℕ) (fun z => U z-1) 0 :=
        (U_analytic 0 h0).contDiffAt.sub contDiffAt_const
      have hright : ContDiffAt ℂ (n+1 : ℕ) (fun z => V (-z)) 0 :=
        ((V_analytic (-(0:ℂ)) (by simpa using h0)).contDiffAt (n := (n+1 : ℕ))).comp 0
          (show ContDiffAt ℂ (n+1 : ℕ) (fun z : ℂ => -z) 0 from contDiffAt_id.neg)
      rw [iteratedDeriv_fun_mul hleft hright,sum_range_succ'] at eq
      simp only [iteratedDeriv_zero,U_zero,sub_self,mul_zero,zero_mul,add_zero] at eq
      rw [eq,a]
      push_cast
      rw [← Fin.sum_univ_eq_sum_range]
      apply sum_congr rfl
      intro k _
      have hkn : (k:ℕ)<n+1 := k.isLt
      rw [D_U_sub,iteratedDeriv_comp_neg,neg_zero,smul_eq_mul,
        ih k hkn,ih (n-k) (by omega)]
      ring

theorem V_series : HasFPowerSeriesAt V series 0 := by
  have h := (V_analytic 0 (mem_ball_self R_pos)).hasFPowerSeriesAt
  simpa only [V_derivatives,series] using h

#print axioms V_series
end
end A331404
