module
public import Conjectures.TrapezoidLimit
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.Calculus.ContDiff.Deriv

public section

/-! # Endpoint variation of the OEIS A366271 summand

On the unit interval the two summands are at least x and 1−x respectively.
Thus the logarithm does not increase distances between their sums. Near
either endpoint both summands are monotone, providing a continuous bound
for the total variation even where the derivative is singular.
-/

namespace A366271
open Set Filter Conjectures.Trapezoid
open scoped Topology
noncomputable section

@[expose] def a (x : ℝ) := Real.exp (x*Real.log x)
@[expose] def b (x : ℝ) := (1-x)^x
@[expose] def f (x : ℝ) := Real.log (a x+b x)

theorem a_eq {x : ℝ} (hx : 0≤x) : a x = x^x := by
  rcases hx.eq_or_lt with rfl | hx
  · simp [a]
  · rw [Real.rpow_def_of_pos hx,a,mul_comm]

theorem one_le_sum {x : ℝ} (hx : x ∈ Icc 0 1) : 1≤a x+b x := by
  have h₁ := Real.rpow_le_rpow_of_exponent_ge' hx.1 hx.2 hx.1 hx.2
  have h₂ := Real.rpow_le_rpow_of_exponent_ge' (show 0≤1-x by linarith [hx.2])
    (show 1-x≤1 by linarith [hx.1]) hx.1 hx.2
  rw [Real.rpow_one] at h₁ h₂
  rw [a_eq hx.1,b]
  linarith

private theorem ac : Continuous a := Real.continuous_exp.comp Real.continuous_mul_log
private theorem bc (x : ℝ) : ContinuousAt b x := by
  apply (continuousAt_const.sub continuousAt_id).rpow continuousAt_id
  by_cases h : 1-x=0
  · exact Or.inr (by dsimp; linarith)
  · exact Or.inl h

private theorem fc : ContinuousOn f (Icc 0 1) := by
  intro x hx
  exact ((ac.continuousAt.add (bc x)).log (show a x+b x≠0 by linarith [one_le_sum hx])).continuousWithinAt

private theorem interior_smooth {x : ℝ} (hx : x ∈ Ioo 0 1) : ContDiffAt ℝ 1 f x := by
  have ha : ContDiffAt ℝ 1 a x :=
    (contDiffAt_id.mul (contDiffAt_id.log hx.1.ne')).exp
  have hb : ContDiffAt ℝ 1 b x :=
    (contDiffAt_const.sub contDiffAt_id).rpow contDiffAt_id (by dsimp; linarith [hx.2])
  exact (ha.add hb).log (show a x+b x≠0 by linarith [one_le_sum (Ioo_subset_Icc_self hx)])

private theorem b_anti : AntitoneOn b (Icc 0 1) := by
  intro x hx y hy hxy
  calc
    (1-y)^y ≤ (1-x)^y := Real.rpow_le_rpow (by linarith [hy.2]) (by linarith) hy.1
    _ ≤ (1-x)^x := Real.rpow_le_rpow_of_exponent_ge' (by linarith [hx.2])
      (by linarith [hx.1]) hx.1 hxy

private theorem log_sub_le {u v : ℝ} (hu : 1≤u) (huv : u≤v) :
    Real.log v-Real.log u≤v-u := by
  have hu' : 0<u := by linarith
  rw [← Real.log_div (hu'.trans_le huv).ne' hu'.ne']
  apply (Real.log_le_sub_one_of_pos (div_pos (hu'.trans_le huv) hu')).trans
  rw [sub_le_iff_le_add,div_le_iff₀ hu']
  nlinarith only [mul_nonneg (sub_nonneg.mpr huv) (sub_nonneg.mpr hu)]

private theorem log_contract {u v : ℝ} (hu : 1≤u) (hv : 1≤v) :
    |Real.log v-Real.log u|≤|v-u| := by
  rcases le_total u v with huv | hvu
  · rw [abs_of_nonneg (sub_nonneg.mpr (Real.log_le_log (by linarith) huv)),
      abs_of_nonneg (sub_nonneg.mpr huv)]
    exact log_sub_le hu huv
  · rw [abs_sub_comm,abs_sub_comm v u]
    rw [abs_of_nonneg (sub_nonneg.mpr (Real.log_le_log (by linarith) hvu)),
      abs_of_nonneg (sub_nonneg.mpr hvu)]
    exact log_sub_le hv hvu

private theorem oscillation {x y : ℝ} (hx : x ∈ Icc 0 1) (hy : y ∈ Icc 0 1) :
    |f y-f x| ≤ |a y-a x|+|b y-b x| := by
  apply (log_contract (one_le_sum hx) (one_le_sum hy)).trans
  rw [show a y+b y-(a x+b x)=(a y-a x)+(b y-b x) by ring]
  exact abs_add_le ..

theorem log_sum_limit :
    Tendsto (fun n : ℕ => rightSum f n-(n:ℝ)*(∫ x in (0:ℝ)..1,f x))
      atTop (𝓝 ((f 1-f 0)/2)) := by
  let p := Real.exp (-1)
  have hp : 0<p := Real.exp_pos _
  have hp' : p<1 := Real.exp_lt_one_iff.mpr (by norm_num)
  let c := min p (1-p)
  have hc : 0<c := lt_min hp (sub_pos.mpr hp')
  have hcp : c≤p := min_le_left ..
  have hpc : c≤1-p := min_le_right ..
  apply corrected_sum (L := fun x => -a x-b x) (R := fun x => a x-b x) hc fc
  · exact fun x hx => (interior_smooth hx).differentiableAt one_ne_zero
  · have hcd : ContDiffOn ℝ 1 f (Ioo 0 1) :=
      fun x hx => (interior_smooth hx).contDiffWithinAt
    exact (hcd.deriv_of_isOpen isOpen_Ioo (m := 0) (by norm_num)).continuousOn
  · intro x hx y hy hxy
    have sub : Icc 0 c ⊆ Icc 0 1 := Icc_subset_Icc le_rfl (hcp.trans hp'.le)
    have sub' : Icc 0 c ⊆ Icc 0 p := Icc_subset_Icc le_rfl hcp
    have hA : a y≤a x :=
      Real.exp_le_exp.mpr (Real.mul_log_strictAntiOn.antitoneOn (sub' hx) (sub' hy) hxy)
    have hB := b_anti (sub hx) (sub hy) hxy
    have h := oscillation (sub hx) (sub hy)
    rw [abs_of_nonpos (sub_nonpos.mpr hA),abs_of_nonpos (sub_nonpos.mpr hB)] at h
    linarith
  · intro x hx y hy hxy
    have sub : Icc (1-c) 1 ⊆ Icc 0 1 := Icc_subset_Icc (by linarith) le_rfl
    have hA : a x≤a y := Real.exp_le_exp.mpr
      (Real.mul_log_strictMonoOn.monotoneOn (show p≤x by linarith [hx.1])
        (show p≤y by linarith [hy.1]) hxy)
    have hB := b_anti (sub hx) (sub hy) hxy
    have h := oscillation (sub hx) (sub hy)
    rw [abs_of_nonneg (sub_nonneg.mpr hA),abs_of_nonpos (sub_nonpos.mpr hB)] at h
    linarith
  · exact ac.continuousAt.neg.sub (bc _)
  · exact ac.continuousAt.sub (bc _)

end
end A366271
