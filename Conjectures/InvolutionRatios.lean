module

public import Conjectures.InvolutionPopulation
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic

/-! # The ratio of successive involution counts

The classical recurrence bounds I(n+1)/I(n) between sqrt(n+1) and
1+sqrt(n). In particular the fixed-point term in the two-step
recurrence is of lower order than its transposition term.
-/

@[expose] public section
namespace Conjectures.Involution
open Filter
open scoped Topology
noncomputable section

def pop (n : ℕ) : ℝ := number n
theorem pop_pos (n : ℕ) : 0<pop n := by unfold pop; exact_mod_cast number_pos n

theorem pop_rec (n : ℕ) : pop (n+2)=pop (n+1)+((n:ℝ)+1)*pop n := by
  unfold pop
  exact_mod_cast number_rec n

def ratio (n : ℕ) := pop (n+1)/pop n
theorem ratio_pos (n : ℕ) : 0<ratio n := div_pos (pop_pos _) (pop_pos _)

theorem ratio_rec (n : ℕ) : ratio (n+1)=1+((n:ℝ)+1)/ratio n := by
  unfold ratio
  rw [pop_rec]
  field_simp [(pop_pos n).ne',(pop_pos (n+1)).ne']

theorem sqrt_aux (x : ℝ) (hx : 0≤x) :
    Real.sqrt (x+1)≤1+x/(1+Real.sqrt x) := by
  have hp : 0<1+Real.sqrt x := by positivity
  have he : 1+x/(1+Real.sqrt x)=((1+Real.sqrt x)+x)/(1+Real.sqrt x) := by
    field_simp
  rw [he]
  apply (le_div_iff₀ hp).mpr
  have alg (u : ℝ) : (u^2+1)*(1+u)^2 ≤ (1+u+u^2)^2 := by nlinarith [sq_nonneg u]
  have hsq := alg (Real.sqrt x)
  rw [Real.sq_sqrt hx] at hsq
  have hh : (Real.sqrt (x+1)*(1+Real.sqrt x))^2 ≤ ((1+Real.sqrt x)+x)^2 := by
    rwa [mul_pow,Real.sq_sqrt (by positivity)]
  nlinarith [show 0≤1+Real.sqrt x+x by positivity]

theorem ratio_bounds (n : ℕ) : Real.sqrt ((n:ℝ)+1)≤ratio n ∧ ratio n≤1+Real.sqrt n := by
  induction n with
  | zero => norm_num [ratio,pop,number_zero,number_one]
  | succ n ih =>
    rw [ratio_rec,Nat.cast_succ]
    have hs : Real.sqrt (n:ℝ)≤Real.sqrt ((n:ℝ)+1) := Real.sqrt_le_sqrt (by linarith)
    have hp := ratio_pos n
    have hq : 0<Real.sqrt ((n:ℝ)+1) := by positivity
    constructor
    · apply (sqrt_aux ((n:ℝ)+1) (by positivity)).trans
      gcongr
      exact ih.2.trans (by linarith)
    · have he : ((n:ℝ)+1)/Real.sqrt ((n:ℝ)+1)=Real.sqrt ((n:ℝ)+1) :=
        (div_eq_iff hq.ne').mpr (by nlinarith [Real.sq_sqrt (show 0≤(n:ℝ)+1 by positivity)])
      rw [←he]
      gcongr
      exact ih.1

theorem nat_plus_atTop (c : ℝ) : Tendsto (fun n : ℕ => (n:ℝ)+c) atTop atTop :=
  tendsto_atTop_add_const_right _ c tendsto_natCast_atTop_atTop

theorem ratio_small : Tendsto (fun n : ℕ => ratio n/((n:ℝ)+1)) atTop (𝓝 0) := by
  have h := nat_plus_atTop 1
  have ha := tendsto_inv_atTop_zero.comp h
  have hb := tendsto_inv_atTop_zero.comp (Real.tendsto_sqrt_atTop.comp h)
  apply squeeze_zero (fun n => div_nonneg (ratio_pos n).le (by positivity))
  · intro n
    calc
      _ ≤ (1+Real.sqrt ((n:ℝ)+1))/((n:ℝ)+1) := by
        gcongr
        exact (ratio_bounds n).2.trans (by gcongr; linarith)
      _ = ((n:ℝ)+1)⁻¹+(Real.sqrt ((n:ℝ)+1))⁻¹ := by
        rw [add_div,one_div,Real.sqrt_div_self]
  · simpa using ha.add hb

def factor (n k : ℕ) : ℝ := ((n:ℝ)+k+1)/((n:ℝ)+2*k+1+ratio (n+2*k))

theorem factor_nonneg (n k : ℕ) : 0≤factor n k := by
  unfold factor
  have := ratio_pos (n+2*k)
  positivity

theorem factor_le (n k : ℕ) : factor n k≤1 := by
  have h := ratio_pos (n+2*k)
  apply (div_le_one (by positivity)).mpr
  linarith

theorem factor_limit (k : ℕ) : Tendsto (fun n => factor n k) atTop (𝓝 1) := by
  have ha := ratio_small.comp (tendsto_add_atTop_nat (2*k))
  have hb := (tendsto_const_nhds (x := (k:ℝ))).mul
    (tendsto_inv_atTop_zero.comp (nat_plus_atTop (2*(k:ℝ)+1)))
  have denom : Tendsto (fun n : ℕ => 1+ratio (n+2*k)/((n:ℝ)+2*k+1)) atTop (𝓝 1) := by
    simpa [Function.comp_def,add_assoc] using (tendsto_const_nhds (x := (1:ℝ))).add ha
  have numer : Tendsto (fun n : ℕ => 1-(k:ℝ)/((n:ℝ)+2*k+1)) atTop (𝓝 1) := by
    simpa [Function.comp_def,div_eq_mul_inv,add_assoc] using (tendsto_const_nhds (x := (1:ℝ))).sub hb
  have lim := numer.div denom (by norm_num)
  convert lim using 1
  · funext n
    have hr := ratio_pos (n+2*k)
    have h₁ : (n:ℝ)+2*k+1≠0 := by positivity
    have h₂ : (n:ℝ)+2*k+1+ratio (n+2*k)≠0 := by positivity
    simp only [Pi.div_apply]
    unfold factor
    field_simp
    <;> ring
  · norm_num

end
end Conjectures.Involution
