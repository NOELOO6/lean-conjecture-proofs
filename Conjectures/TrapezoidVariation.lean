module
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.Analysis.Calculus.Deriv.Mul
public import Mathlib.Tactic.Linarith
public import Mathlib.Analysis.Calculus.MeanValue

public section

/-!
# Bounding one trapezoid by variation

The first bound applies to functions with a monotone control on an interval.
The second subtracts a linear function and uses small oscillation of the
derivative. These estimates allow endpoint singularities in A366271.
-/

namespace Conjectures.Trapezoid
open Set MeasureTheory intervalIntegral
open scoped Interval

/-- One trapezoid minus the integral over the same interval. -/
@[expose] noncomputable def localError (f : ℝ → ℝ) (a b : ℝ) : ℝ :=
  (b-a)*((f a+f b)/2) - ∫ x in a..b, f x

private theorem integral_linear (a b : ℝ) : (∫ x in a..b, x) = (b-a)*(a+b)/2 := by
  have h := integral_comp_sub_left (a := a) (b := b) (fun x : ℝ => x) (a+b)
  rw [show a+b-b=a by ring,show a+b-a=b by ring] at h
  have hj : IntervalIntegrable (fun x : ℝ => x) volume a b := continuous_id.intervalIntegrable _ _
  have hj' : IntervalIntegrable (fun _ : ℝ => a+b) volume a b := intervalIntegrable_const
  rw [integral_sub hj' hj,
    intervalIntegral.integral_const,smul_eq_mul] at h
  linarith

/-- A local upper bound on the change of f between any two ordered points. -/
@[expose] def Controls (v f : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x≤y → |f y-f x| ≤ v y-v x

theorem Controls.mono {v f : ℝ → ℝ} {s t : Set ℝ} (h : Controls v f s) (ht : t⊆s) :
    Controls v f t := fun x hx y hy hxy => h x (ht hx) y (ht hy) hxy

theorem local_variation {a b : ℝ} {v f : ℝ → ℝ} (hab : a≤b)
    (hf : ContinuousOn f (Icc a b)) (hv : Controls v f (Icc a b)) :
    |localError f a b| ≤ (b-a)*(v b-v a) := by
  let m := (f a+f b)/2
  have hi : IntervalIntegrable f volume a b := hf.intervalIntegrable_of_Icc hab
  have he : localError f a b = ∫ x in a..b, (m-f x) := by
    rw [localError,integral_sub intervalIntegrable_const hi,
      intervalIntegral.integral_const,smul_eq_mul]
  rw [he]
  have hbound (x : ℝ) (hx : x ∈ Ι a b) : ‖m-f x‖ ≤ v b-v a := by
    rw [uIoc_of_le hab] at hx
    have h1 := hv a ⟨le_rfl,hab⟩ x ⟨hx.1.le,hx.2⟩ hx.1.le
    have h2 := hv x ⟨hx.1.le,hx.2⟩ b ⟨hab,le_rfl⟩ hx.2
    rcases abs_le.mp h1 with ⟨h1l,h1u⟩
    rcases abs_le.mp h2 with ⟨h2l,h2u⟩
    rw [Real.norm_eq_abs,abs_le]
    dsimp [m]
    constructor <;> linarith
  simpa only [Real.norm_eq_abs,abs_of_nonneg (sub_nonneg.mpr hab),mul_comm] using
    (norm_integral_le_of_norm_le_const hbound)

private theorem subtract_linear {f : ℝ → ℝ} {a b : ℝ} (hab : a≤b)
    (hf : ContinuousOn f (Icc a b)) (m : ℝ) :
    localError (fun x => f x-m*x) a b = localError f a b := by
  have hi : IntervalIntegrable f volume a b := hf.intervalIntegrable_of_Icc hab
  have hlin : IntervalIntegrable (fun x : ℝ => m*x) volume a b :=
    (continuous_const.mul continuous_id).intervalIntegrable _ _
  have hx : (∫ x in a..b, m*x)=m*((b-a)*(a+b)/2) := by
    rw [intervalIntegral.integral_const_mul m (fun x : ℝ => x),integral_linear]
  simp only [localError,integral_sub hi hlin,hx]
  ring

/-- If the derivative changes by at most ε on a cell, its error is at most ε times the squared width. -/
theorem local_derivative {f : ℝ → ℝ} {a b ε : ℝ} (hab : a≤b)
    (hf : ∀ x ∈ Icc a b, DifferentiableAt ℝ f x)
    (he : ∀ x ∈ Icc a b, |deriv f x-deriv f a|≤ε) :
    |localError f a b| ≤ ε*(b-a)^2 := by
  let m := deriv f a
  let g := fun x => f x-m*x
  have hfc : ContinuousOn f (Icc a b) := fun x hx => (hf x hx).continuousAt.continuousWithinAt
  have hgc : ContinuousOn g (Icc a b) := hfc.sub (continuous_const.mul continuous_id).continuousOn
  have control : Controls (fun x => ε*x) g (Icc a b) := by
    intro x hx y hy hxy
    have sub : Icc x y ⊆ Icc a b := Icc_subset_Icc hx.1 hy.2
    have derivg (u : ℝ) (hu : u ∈ Icc x y) :
        HasDerivWithinAt g (deriv f u-m) (Icc x y) u := by
      exact ((hf u (sub hu)).hasDerivAt.sub (hasDerivAt_const_mul m)).hasDerivWithinAt
    have bound (u : ℝ) (hu : u ∈ Ico x y) : ‖deriv f u-m‖≤ε := by
      exact he u (sub (Ico_subset_Icc_self hu))
    have h := norm_image_sub_le_of_norm_deriv_le_segment' derivg bound y ⟨hxy,le_rfl⟩
    simpa only [Real.norm_eq_abs,mul_sub] using h
  have h := local_variation hab hgc control
  rw [show localError g a b = localError f a b from subtract_linear hab hfc m] at h
  calc
    _ ≤ (b-a)*(ε*b-ε*a) := h
    _ = _ := by ring

end Conjectures.Trapezoid
