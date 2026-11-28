module
public import Conjectures.TrapezoidMesh
public import Mathlib.Topology.UniformSpace.HeineCantor

public section

/-! # The first correction to a right-endpoint Riemann sum -/

namespace Conjectures.Trapezoid
open Set MeasureTheory Filter
open scoped Topology
noncomputable section

private theorem control_tails {f L R : ℝ → ℝ} {c δ a b : ℝ} (hδc : δ≤c)
    (hhalf : δ≤1/2) (h0 : 0≤a) (h1 : b≤1)
    (hl : Controls L f (Icc 0 c)) (hr : Controls R f (Icc (1-c) 1))
    (htail : b≤δ ∨ 1-δ≤a) : Controls (variation L R δ) f (Icc a b) := by
  intro x hx y hy hxy
  rcases htail with h | h
  · have hx' : x≤δ := hx.2.trans h
    have hy' : y≤δ := hy.2.trans h
    have t := hl x ⟨h0.trans hx.1,hx'.trans hδc⟩ y ⟨h0.trans hy.1,hy'.trans hδc⟩ hxy
    simpa only [variation,min_eq_left hx',min_eq_left hy',
      max_eq_right (show x≤1-δ by linarith),max_eq_right (show y≤1-δ by linarith),
      add_sub_add_right_eq_sub] using t
  · have hx' : 1-δ≤x := h.trans hx.1
    have hy' : 1-δ≤y := h.trans hy.1
    have t := hr x ⟨by linarith,hx.2.trans h1⟩ y ⟨by linarith,hy.2.trans h1⟩ hxy
    simpa only [variation,min_eq_right (show δ≤x by linarith),min_eq_right (show δ≤y by linarith),
      max_eq_left hx',max_eq_left hy',add_sub_add_left_eq_sub] using t

private theorem cell_estimate {f L R : ℝ → ℝ} {c δ ε η : ℝ}
    (hδ : 0<δ) (hδc : δ≤c) (hhalf : δ≤1/2) (hε : 0≤ε)
    (hf : ContinuousOn f (Icc 0 1)) (hd : ∀ x ∈ Ioo 0 1,DifferentiableAt ℝ f x)
    (hl : Controls L f (Icc 0 c)) (hr : Controls R f (Icc (1-c) 1))
    (hu : ∀ x ∈ Icc (δ/2) (1-δ/2), ∀ y ∈ Icc (δ/2) (1-δ/2),
      dist x y < η → dist (deriv f x) (deriv f y) < ε)
    {n : ℕ} (hn : 0<n) (hnδ : 1/(n:ℝ)<δ/2) (hnη : 1/(n:ℝ)<η) {i : ℕ} (hi : i<n) :
    |localError f (grid n i) (grid n (i+1))| ≤ ε*(1/(n:ℝ))^2 +
      (1/(n:ℝ))*(variation L R δ (grid n (i+1))-variation L R δ (grid n i)) := by
  let a := grid n i
  let b := grid n (i+1)
  change |localError f a b| ≤ ε*(1/(n:ℝ))^2+(1/(n:ℝ))*(variation L R δ b-variation L R δ a)
  have hab : a≤b := grid_le (Nat.le_succ _)
  have hstep : b-a=1/(n:ℝ) := grid_step hn i
  have hsub : Icc a b ⊆ Icc 0 1 := cell_subset hn hi
  have ha := hsub (left_mem_Icc.mpr hab)
  have hb := hsub (right_mem_Icc.mpr hab)
  by_cases ht : b≤δ ∨ 1-δ≤a
  · have h := local_variation hab (hf.mono hsub)
      (control_tails hδc hhalf ha.1 hb.2 hl hr ht)
    rw [hstep] at h
    linarith only [h,mul_nonneg hε (sq_nonneg (1/(n:ℝ)))]
  · push Not at ht
    have hi' : Icc a b ⊆ Icc (δ/2) (1-δ/2) := by
      apply Set.Icc_subset_Icc <;> linarith [ht.1,ht.2]
    have interior (x : ℝ) (hx : x ∈ Icc a b) : x ∈ Ioo (0:ℝ) 1 := by
      have t := hi' hx
      constructor <;> linarith [t.1,t.2]
    have h := local_derivative hab (fun x hx => hd x (interior x hx)) (ε := ε) (by
      intro x hx
      apply le_of_lt
      change dist (deriv f x) (deriv f a) < ε
      apply hu x (hi' hx) a (hi' (left_mem_Icc.mpr hab))
      rw [Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr hx.1)]
      linarith [hx.2])
    rw [hstep] at h
    have hv := variation_mono hδ.le hδc hl hr ha hb hab
    exact h.trans (le_add_of_nonneg_right (mul_nonneg (by positivity) (sub_nonneg.mpr hv)))

/-- The correction holds with an arbitrary continuous variation control on each
endpoint tail and a continuous derivative on the open unit interval. -/
theorem corrected_sum {f L R : ℝ → ℝ} {c : ℝ} (hc : 0<c)
    (hf : ContinuousOn f (Icc 0 1)) (hd : ∀ x ∈ Ioo 0 1,DifferentiableAt ℝ f x)
    (hcd : ContinuousOn (deriv f) (Ioo 0 1))
    (hl : Controls L f (Icc 0 c)) (hr : Controls R f (Icc (1-c) 1))
    (hL : ContinuousAt L 0) (hR : ContinuousAt R 1) :
    Tendsto (fun n : ℕ => rightSum f n-(n:ℝ)*(∫ x in (0:ℝ)..1,f x))
      atTop (𝓝 ((f 1-f 0)/2)) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hε' : 0<ε/3 := by positivity
  let H := fun t : ℝ => L t-L 0+(R 1-R (1-t))
  have hR' : ContinuousAt R (1-(0:ℝ)) := by simpa using hR
  have hH : ContinuousAt H 0 := (hL.sub continuousAt_const).add
    (continuousAt_const.sub (hR'.comp (continuousAt_const.sub continuousAt_id)))
  obtain ⟨ρ,hρ,hρ'⟩ := Metric.continuousAt_iff.mp hH (ε/3) hε'
  let δ := min (min c (1/2)) (ρ/2)
  have hδ : 0<δ := lt_min (lt_min hc (by norm_num)) (half_pos hρ)
  have hδc : δ≤c := (min_le_left ..).trans (min_le_left ..)
  have hhalf : δ≤1/2 := (min_le_left ..).trans (min_le_right ..)
  have hδρ : δ<ρ := (min_le_right ..).trans_lt (half_lt_self hρ)
  have hvar := hρ' (x := δ) (by simpa [Real.dist_eq,abs_of_pos hδ] using hδρ)
  have hvar' : L δ-L 0+(R 1-R (1-δ))<ε/3 := by
    simp only [Real.dist_eq,H,sub_zero,sub_self,add_zero] at hvar
    exact (le_abs_self _).trans_lt hvar
  have hsub : Icc (δ/2) (1-δ/2) ⊆ Ioo (0:ℝ) 1 := by
    intro x hx
    constructor <;> linarith [hx.1,hx.2]
  obtain ⟨η,hη,hu⟩ := Metric.uniformContinuousOn_iff.mp
    (isCompact_Icc.uniformContinuousOn_of_continuous (hcd.mono hsub)) (ε/3) hε'
  have hlim := tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)
  filter_upwards [eventually_gt_atTop 0, hlim.eventually (gt_mem_nhds (half_pos hδ)),
    hlim.eventually (gt_mem_nhds hη)] with n hn hnδ hnη
  rw [Real.dist_eq,← sum_errors f hf hn]
  apply lt_of_le_of_lt (mesh_bound hn (fun i hi =>
    cell_estimate hδ hδc hhalf hε'.le hf hd hl hr hu hn hnδ hnη hi))
  simp only [variation,min_eq_right (show δ≤1 by linarith),max_eq_left (show 1-δ≤1 by linarith),
    min_eq_left hδ.le,max_eq_right (show 0≤1-δ by linarith)]
  linarith

end
end Conjectures.Trapezoid
