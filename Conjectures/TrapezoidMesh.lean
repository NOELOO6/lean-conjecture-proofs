module
public import Conjectures.TrapezoidVariation
public import Mathlib.Analysis.SpecificLimits.Basic
public section

/-! # Summing local trapezoid errors over the unit mesh -/

namespace Conjectures.Trapezoid
open Set MeasureTheory intervalIntegral Finset Filter
open scoped Topology
noncomputable section

@[expose] def grid (n i : ℕ) : ℝ := (i:ℝ)/n

theorem grid_zero (n : ℕ) : grid n 0=0 := by simp [grid]
theorem grid_end {n : ℕ} (hn : 0<n) : grid n n=1 := by simp [grid,hn.ne']
theorem grid_step {n : ℕ} (_hn : 0<n) (i : ℕ) : grid n (i+1)-grid n i=1/(n:ℝ) := by
  simp only [grid,Nat.cast_succ,add_div]
  ring
theorem grid_le {n i j : ℕ} (h : i≤j) : grid n i≤grid n j := by
  apply div_le_div_of_nonneg_right (by exact_mod_cast h) (by positivity)

theorem cell_subset {n i : ℕ} (hn : 0<n) (hi : i<n) :
    Icc (grid n i) (grid n (i+1)) ⊆ Icc 0 1 := by
  apply Set.Icc_subset_Icc
  · dsimp [grid]; positivity
  · rw [← grid_end hn]
    exact grid_le hi

@[expose] def rightSum (f : ℝ → ℝ) (n : ℕ) := ∑ i ∈ range n, f (grid n (i+1))

/-- The scaled trapezoid error is the right Riemann sum with its endpoint correction. -/
theorem sum_errors (f : ℝ → ℝ) (hf : ContinuousOn f (Icc 0 1)) {n : ℕ} (hn : 0<n) :
    (n:ℝ)*(∑ i ∈ range n,localError f (grid n i) (grid n (i+1))) =
      rightSum f n - (n:ℝ)*(∫ x in (0:ℝ)..1, f x) - (f 1-f 0)/2 := by
  have htel := Finset.sum_range_sub (fun i => f (grid n i)) n
  rw [grid_zero,grid_end hn] at htel
  have hint (i : ℕ) (hi : i<n) : IntervalIntegrable f volume (grid n i) (grid n (i+1)) :=
    (hf.mono (cell_subset hn hi)).intervalIntegrable_of_Icc (grid_le (Nat.le_succ _))
  have hsum := sum_integral_adjacent_intervals hint
  rw [grid_zero,grid_end hn] at hsum
  simp only [localError,grid_step hn,sum_sub_distrib,← mul_sum,hsum]
  have ha (i : ℕ) : (f (grid n i)+f (grid n (i+1)))/2 =
      f (grid n (i+1)) - (f (grid n (i+1))-f (grid n i))/2 := by ring
  simp only [ha,sum_sub_distrib,← sum_div,htel,rightSum]
  field_simp [show (n:ℝ)≠0 by positivity]
  ring

@[expose] def variation (L R : ℝ → ℝ) (δ x : ℝ) := L (min x δ)+R (max x (1-δ))

private theorem Controls.monotone {v f : ℝ → ℝ} {s : Set ℝ} (hc : Controls v f s) :
    MonotoneOn v s := by
  intro x hx y hy hxy
  exact sub_nonneg.mp ((abs_nonneg _).trans (hc x hx y hy hxy))

theorem variation_mono {f L R : ℝ → ℝ} {c δ : ℝ} (hδ : 0≤δ) (hc : δ≤c)
    (hl : Controls L f (Icc 0 c)) (hr : Controls R f (Icc (1-c) 1)) :
    MonotoneOn (variation L R δ) (Icc 0 1) := by
  intro x hx y hy hxy
  apply add_le_add
  · exact hl.monotone ⟨le_min hx.1 hδ,(min_le_right ..).trans hc⟩
      ⟨le_min hy.1 hδ,(min_le_right ..).trans hc⟩ (min_le_min_right _ hxy)
  · exact hr.monotone ⟨(by grind : 1-c≤max x (1-δ)),max_le hx.2 (by linarith)⟩
      ⟨(by grind : 1-c≤max y (1-δ)),max_le hy.2 (by linarith)⟩ (max_le_max_right _ hxy)

/-- An estimate uniform in all the mesh cells. The controlled tails telescope
and the differentiable interior contributes at most ε after scaling. -/
theorem mesh_bound {f V : ℝ → ℝ} {ε : ℝ} {n : ℕ} (hn : 0<n)
    (h : ∀ i<n, |localError f (grid n i) (grid n (i+1))| ≤
      ε*(1/(n:ℝ))^2 + (1/(n:ℝ))*(V (grid n (i+1))-V (grid n i))) :
    |(n:ℝ)*(∑ i ∈ range n,localError f (grid n i) (grid n (i+1)))| ≤
      ε + (V 1-V 0) := by
  rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg n)]
  have ht := Finset.sum_range_sub (fun i => V (grid n i)) n
  rw [grid_zero,grid_end hn] at ht
  calc
    _ ≤ (n:ℝ)*∑ i ∈ range n, |localError f (grid n i) (grid n (i+1))| :=
      mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs ..) (by positivity)
    _ ≤ (n:ℝ)*∑ i ∈ range n, (ε*(1/(n:ℝ))^2 +
        (1/(n:ℝ))*(V (grid n (i+1))-V (grid n i))) :=
      mul_le_mul_of_nonneg_left (sum_le_sum fun i hi => h i (mem_range.mp hi)) (by positivity)
    _ = _ := by
      rw [sum_add_distrib,← mul_sum (Finset.range n) _ (1/(n:ℝ)),ht,sum_const,card_range,nsmul_eq_mul]
      field_simp [show (n:ℝ)≠0 by positivity]


end
end Conjectures.Trapezoid
