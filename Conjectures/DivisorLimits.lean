module

public import Conjectures.DivisorGrid
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

/-! # Boundary rows, diagonals and cumulative sums -/

@[expose] public section
namespace Conjectures.DivisorRows
open Filter Topology

theorem cap_ratio : Tendsto (fun n : ℕ => (cap n:ℝ)/n) atTop (𝓝 0) := by
  have sq_inf : Tendsto (fun n : ℕ => (n.sqrt:ℝ)) atTop atTop := by
    apply tendsto_natCast_atTop_atTop.comp
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [eventually_ge_atTop (b^2)] with n hn
    exact Nat.le_sqrt.mpr (by simpa [pow_two] using hn)
  have upper : Tendsto (fun n : ℕ => (2*(factorAllowance:ℝ))*(n.sqrt:ℝ)⁻¹) atTop (𝓝 0) :=
    by simpa using (tendsto_inv_atTop_zero.comp sq_inf).const_mul (2*(factorAllowance:ℝ))
  apply squeeze_zero' _ _ upper
  · exact Eventually.of_forall (fun n => by positivity)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    have ns : 0 < n.sqrt := Nat.le_sqrt.mpr (by simpa using hn)
    have nr : (0:ℝ) < n := by exact_mod_cast hn
    have sr : (0:ℝ) < n.sqrt := by exact_mod_cast ns
    rw [← div_eq_mul_inv,div_le_div_iff₀ nr sr]
    have s2 : n.sqrt*n.sqrt ≤ n := Nat.sqrt_le n
    have s1 := Nat.sqrt_le_self n
    have h : cap n*n.sqrt ≤ 2*factorAllowance*n := calc
      _ = factorAllowance*(n.sqrt*n.sqrt+n.sqrt) := by unfold cap;ring
      _ ≤ factorAllowance*(n+n) := Nat.mul_le_mul_left _ (Nat.add_le_add s2 s1)
      _ = _ := by ring
    exact_mod_cast h

theorem negligible (x y : ℕ → ℕ) (c : ℕ)
    (h : ∀ n, x n*n ≤ c*cap n*y n) :
    Tendsto (fun n : ℕ => (x n:ℝ)/y n) atTop (𝓝 0) := by
  apply squeeze_zero' _ _ (by simpa using cap_ratio.const_mul (c:ℝ))
  · exact Eventually.of_forall (fun n => by positivity)
  · filter_upwards [eventually_ge_atTop 1] with n hn
    by_cases hy : y n=0
    · simp [hy];positivity
    · have pos : (0:ℝ)<y n := by exact_mod_cast Nat.pos_of_ne_zero hy
      have nr : (0:ℝ)<n := by exact_mod_cast hn
      rw [← mul_div_assoc,div_le_div_iff₀ pos nr]
      exact_mod_cast h n

theorem count_negligible (x : ℕ → ℕ) (h : ∀ n,x n ≤ n*cap n) :
    Tendsto (fun n : ℕ => (x n:ℝ)/square count n) atTop (𝓝 0) := by
  apply negligible _ _ 1
  intro n
  calc
    _ ≤ (n*cap n)*n := Nat.mul_le_mul_right _ (h n)
    _ = cap n*n^2 := by ring
    _ ≤ cap n*square count n := Nat.mul_le_mul_left _ (square_count_lower n)
    _ = _ := by simp

theorem weighted_negligible (x : ℕ → ℕ) (h : ∀ n,x n ≤ n*(n^2*cap n))
    (y : ℕ → ℕ) (c : ℕ) (lower : ∀ n,n^4 ≤ c*y n) :
    Tendsto (fun n : ℕ => (x n:ℝ)/y n) atTop (𝓝 0) := by
  apply negligible _ _ c
  intro n
  calc
    _ ≤ (n*(n^2*cap n))*n := Nat.mul_le_mul_right _ (h n)
    _ = cap n*n^4 := by ring
    _ ≤ cap n*(c*y n) := Nat.mul_le_mul_left _ (lower n)
    _ = _ := by ring

theorem cumulative (f : ℕ → ℕ)
    (pos : ∀ n, 0 < n → 0 < square f n)
    (small : Tendsto (fun n : ℕ => (diagonal f n:ℝ)/square f n) atTop (𝓝 0)) :
    Tendsto (fun n : ℕ => (triangle f n:ℝ)/square f n) atTop (𝓝 (1/2:ℝ)) := by
  have lim:=((tendsto_const_nhds (x:=(1:ℝ))).add small).div_const 2
  apply (by simpa using lim : Tendsto (fun n : ℕ => (1+(diagonal f n:ℝ)/square f n)/2) atTop (𝓝 (1/2:ℝ))).congr'
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hp : (square f n : ℝ)≠0 := by exact_mod_cast (pos n hn).ne'
  have id : 2*(triangle f n:ℝ)=(square f n:ℝ)+(diagonal f n:ℝ) := by exact_mod_cast half_identity f n
  field_simp
  linarith

end Conjectures.DivisorRows
