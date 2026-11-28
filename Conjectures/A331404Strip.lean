module
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.Complex.RealDeriv
public import Mathlib.Analysis.Calculus.Deriv.MeanValue

public section

/-! # The schlicht strip for twice the hyperbolic sine minus the identity -/

namespace A331404
open Set Filter Complex
open scoped Topology
noncomputable section

@[expose] def theta : ℝ := Real.pi/3
@[expose] def R : ℝ := Real.sqrt 3-theta
@[expose] def G (w : ℂ) := 2*Complex.sinh w-w
@[expose] def H (w : ℂ) := 2*Complex.cosh w-1
@[expose] def strip : Set ℂ := {w | |w.im|<theta}

theorem theta_pos : 0<theta := by dsimp [theta]; positivity
theorem R_pos : 0<R := by
  have h : (4:ℝ)/3 < Real.sqrt 3 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
  dsimp [R,theta]; linarith [Real.pi_lt_four]
theorem R_lt_two : R<2 := by
  have h : Real.sqrt 3 < 2 := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  dsimp [R]; linarith [theta_pos]

theorem G_strict (w : ℂ) : HasStrictDerivAt G (H w) w :=
  ((Complex.hasStrictDerivAt_sinh w).const_mul 2).sub (hasStrictDerivAt_id w)

theorem G_continuous : Continuous G := continuous_iff_continuousAt.mpr fun x => (G_strict x).hasDerivAt.continuousAt

theorem G_neg (w : ℂ) : G (-w) = -G w := by simp [G];ring

private theorem split_arg (w : ℂ) :
    Complex.sinh w = (Real.sinh w.re*Real.cos w.im : ℝ) +
      (Real.cosh w.re*Real.sin w.im : ℝ)*I ∧
    Complex.cosh w = (Real.cosh w.re*Real.cos w.im : ℝ) +
      (Real.sinh w.re*Real.sin w.im : ℝ)*I := by
  have dec := Complex.re_add_im w
  constructor
  · conv_lhs => rw [← dec,Complex.sinh_add,Complex.sinh_mul_I,Complex.cosh_mul_I]
    push_cast
    ring
  · conv_lhs => rw [← dec,Complex.cosh_add,Complex.sinh_mul_I,Complex.cosh_mul_I]
    push_cast
    ring

theorem G_re (w : ℂ) : (G w).re=2*Real.sinh w.re*Real.cos w.im-w.re := by
  rw [G,(split_arg w).1]
  simp [Complex.mul_re,Complex.sinh_ofReal_re,Complex.cos_ofReal_re];ring

theorem G_im (w : ℂ) : (G w).im=2*Real.cosh w.re*Real.sin w.im-w.im := by
  rw [G,(split_arg w).1]
  simp [Complex.mul_im,Complex.sin_ofReal_re];ring

theorem H_re (w : ℂ) : (H w).re=2*Real.cosh w.re*Real.cos w.im-1 := by
  rw [H,(split_arg w).2]
  simp [Complex.mul_re,Complex.sinh_ofReal_re,Complex.cos_ofReal_re];ring

theorem cos_bound {y : ℝ} (hy : |y|≤theta) : 1/2 ≤ Real.cos y := by
  rw [← Real.cos_abs,← Real.cos_pi_div_three]
  exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) hy

theorem positive_real_derivative {w : ℂ} (hw : w ∈ strip) : 0<(H w).re := by
  have h : 1/2<Real.cos w.im := by
    rw [← Real.cos_abs,← Real.cos_pi_div_three]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) hw
  rw [H_re]
  nlinarith [Real.one_le_cosh w.re,mul_nonneg
    (sub_nonneg.mpr (Real.one_le_cosh w.re)) (show 0≤Real.cos w.im by linarith)]

theorem strip_open : IsOpen strip :=
  isOpen_lt (Complex.continuous_im.abs) continuous_const

theorem strip_convex : Convex ℝ strip := by
  have he : strip = (Complex.imLm : ℂ →ₗ[ℝ] ℝ) ⁻¹' Ioo (-theta) theta := by
    ext w
    change |w.im|<theta ↔ -theta<w.im ∧ w.im<theta
    exact abs_lt
  rw [he]
  exact (convex_Ioo (-theta) theta : Convex ℝ (Ioo (-theta) theta)).linear_preimage _

/-- The real part of the normalized secant has strictly positive derivative
along every nondegenerate line segment in the strip. -/
theorem G_injective : Set.InjOn G strip := by
  intro v hv w hw heq
  by_contra hne
  let d := w-v
  have hd : d≠0 := sub_ne_zero.mpr (Ne.symm hne)
  let P := fun t : ℂ => (G (v+t*d)-G v)/d
  let p := fun t : ℝ => (P t).re
  have diff (t : ℝ) : HasDerivAt p (H (v+(t:ℂ)*d)).re t := by
    have h := (((G_strict (v+(t:ℂ)*d)).hasDerivAt.comp (t:ℂ)
      (((hasDerivAt_id (t:ℂ)).mul_const d).const_add v)).sub_const (G v)).div_const d
    simpa only [p,P,Function.comp_apply,id_eq,one_mul,mul_div_cancel_right₀ _ hd] using h.real_of_complex
  have mono : StrictMonoOn p (Icc 0 1) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc ..)
    · exact fun t _ => (diff t).continuousAt.continuousWithinAt
    · intro t ht
      rw [(diff t).deriv]
      have ht' := interior_subset ht
      exact positive_real_derivative (strip_convex.add_smul_sub_mem hv hw ht')
  have hh := mono (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) zero_lt_one
  simp [p,P,d,heq] at hh

end
end A331404
