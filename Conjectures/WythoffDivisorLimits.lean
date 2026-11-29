module

public import Conjectures.WythoffDivisibleRows
public import Mathlib.Analysis.PSeries

/-! Uniform divisibility estimates for the Wythoff strip. For each fixed d
the limiting fraction is 1/d². The same summable majorant controls all
divisors simultaneously, including those larger than the box. -/

@[expose] public section
namespace Conjectures.Wythoff
open Filter Topology
noncomputable section

def frequency (N d : ℕ) : ℝ := ((rowsWithDivisor N d).card:ℝ)/N

theorem width_sqrt {N : ℕ} (hn : 0<N) : (width N:ℝ) ≤ 80*Real.sqrt N := by
  have rt := Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) N)
  have ht : (N.sqrt:ℝ)^2 ≤ N := by exact_mod_cast Nat.sqrt_le' N
  have hs : (N.sqrt:ℝ) ≤ Real.sqrt N := by nlinarith [Real.sqrt_nonneg (N:ℝ),Nat.cast_nonneg (α:=ℝ) N.sqrt]
  have one : 1≤N.sqrt := Nat.le_sqrt.mpr (by omega)
  have hh : (1:ℝ)≤N.sqrt := by exact_mod_cast one
  simp only [width,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_add,Nat.cast_one]
  linarith

theorem real_error (N d : ℕ) (hd : 0<d) :
    |(d:ℝ)^2*((rowsWithDivisor N d).card:ℝ)-N| ≤ (d:ℝ)*(4*width N+2+d) := by
  exact_mod_cast count_error N d hd

theorem uniform_bound (N d : ℕ) (hd : 0<d) :
    0 ≤ frequency N d ∧ frequency N d ≤ 40000/(d:ℝ)^2 := by
  refine ⟨by unfold frequency; positivity,?_⟩
  by_cases hn : N=0
  · simp [frequency,hn];positivity
  by_cases hw : width N < d
  · rw [frequency,too_large N d hw];simp;positivity
  have hn' : 0<N := Nat.pos_of_ne_zero hn
  have pn : 0<(N:ℝ) := by exact_mod_cast hn'
  have pd : 0<(d:ℝ)^2 := by positivity
  have dw : (d:ℝ)≤width N := by exact_mod_cast le_of_not_gt hw
  have ww : (2:ℝ) ≤ width N := by unfold width;push_cast;have := Nat.cast_nonneg (α:=ℝ) N.sqrt;linarith
  have w := width_sqrt hn'
  have w₂ : (width N:ℝ)^2 ≤ 6400*N := by
    have h := mul_self_le_mul_self (by positivity : 0≤(width N:ℝ)) w
    nlinarith [Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) N)]
  have err := (abs_le.mp (real_error N d hd)).2
  unfold frequency
  rw [div_le_div_iff₀ pn pd]
  have z := mul_le_mul_of_nonneg_left (show 4*(width N:ℝ)+2+d≤6*width N by linarith) (show 0≤(d:ℝ) by positivity)
  have t := mul_le_mul_of_nonneg_right dw (show 0≤6*(width N:ℝ) by positivity)
  nlinarith

theorem divisor_limit (d : ℕ) (hd : 0<d) : Tendsto (fun N => frequency N d) atTop (𝓝 (1/(d:ℝ)^2)) := by
  have pd : 0<(d:ℝ)^2 := by positivity
  have small : Tendsto (fun N : ℕ => ((Real.sqrt N)⁻¹)) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop)
  have bound : Tendsto (fun N : ℕ => ((d:ℝ)*(322+d)/(d:ℝ)^2)*(Real.sqrt N)⁻¹) atTop (𝓝 0) := by
    simpa using small.const_mul ((d:ℝ)*(322+d)/(d:ℝ)^2)
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [eventually_gt_atTop 0,(tendsto_order.mp bound).2 ε hε] with N hn lim
  have pn : (0:ℝ)<N := by exact_mod_cast hn
  have s := Real.sqrt_pos.mpr pn
  have s₂ := Real.sq_sqrt pn.le
  have so : 1 ≤ Real.sqrt N := by
    have one : (1:ℝ) ≤ N := by exact_mod_cast hn
    nlinarith
  have w := width_sqrt hn
  have err := real_error N d hd
  have hi : 4*(width N:ℝ)+2+d ≤ (322+d)*Real.sqrt N := by
    nlinarith [mul_nonneg (show 0≤(d:ℝ) by positivity) (sub_nonneg.mpr so)]
  rw [Real.dist_eq,frequency]
  apply lt_of_le_of_lt _ lim
  rw [show ((rowsWithDivisor N d).card:ℝ)/N-1/(d:ℝ)^2 =
    ((d:ℝ)^2*((rowsWithDivisor N d).card:ℝ)-N)/((d:ℝ)^2*N) by field_simp <;> ring]
  rw [abs_div,abs_of_pos (mul_pos pd pn),div_le_iff₀ (mul_pos pd pn)]
  apply err.trans
  calc
    _ ≤ (d:ℝ)*((322+d)*Real.sqrt N) := mul_le_mul_of_nonneg_left hi (by positivity)
    _ = _ := by
      conv_rhs => rw [←s₂]
      rw [Real.sqrt_sq (Real.sqrt_nonneg _)]
      field_simp <;> ring

end
end Conjectures.Wythoff
