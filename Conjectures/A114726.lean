module

public import Conjectures.BrockhausFixed
public import Mathlib.Analysis.SpecificLimits.Normed

/-! # A114726 · Fixed points of the logarithmic greedy permutation

Brockhaus conjectured that these fixed points are infinite and consecutive
points have limiting ratio e. Their exact recurrence differs from the
corresponding exponential solution by a rounding error of at most one
at each step. The total error through step j is consequently at most j+1,
which is negligible compared with exp(j).

Sources: https://oeis.org/A114726 and https://oeis.org/A114650
-/
@[expose] public section
namespace Conjectures.Brockhaus
open Filter
open scoped Topology
noncomputable section

def leading : ℝ := 2*Real.exp 1/(Real.exp 1+1)

theorem leading_pos : 0 < leading := by unfold leading; positivity
theorem leading_eq : leading*(Real.exp 1+1)=2*Real.exp 1 :=
  div_mul_cancel₀ _ (by positivity)

theorem exact_trend (j : ℕ) :
    leading*Real.exp ((j+1:ℕ):ℝ)+leading*Real.exp (j:ℝ)=2*Real.exp ((j+1:ℕ):ℝ) := by
  rw [exp_step]
  linear_combination Real.exp (j:ℝ)*leading_eq

theorem point_error (j : ℕ) : |(point j:ℝ)-leading*Real.exp (j:ℝ)|≤j+1 := by
  induction j with
  | zero =>
    simp only [point,Nat.cast_one,Nat.cast_zero,Real.exp_zero,mul_one,zero_add,abs_le]
    have hp:=leading_pos
    have ht : leading < 2 := by
      unfold leading
      apply (div_lt_iff₀ (by positivity)).mpr
      linarith
    constructor <;> linarith
  | succ j ih =>
    have he : (point (j+1):ℝ)+(point j:ℝ)+1=2*(boundary (j+1):ℝ) := by
      exact_mod_cast point_succ j
    have hlo : Real.exp ((j+1:ℕ):ℝ) ≤ (boundary (j+1):ℝ) := Nat.le_ceil _
    have hhi : (boundary (j+1):ℝ) < Real.exp ((j+1:ℕ):ℝ)+1 := Nat.ceil_lt_add_one (Real.exp_pos _).le
    have ha:=exact_trend j
    rw [abs_le] at ih ⊢
    push_cast at *
    constructor <;> linarith

theorem exp_power (j : ℕ) : Real.exp (j:ℝ)=Real.exp 1^j := by
  simpa using Real.exp_nat_mul 1 j

def normalized (j : ℕ) := (point j:ℝ)/(Real.exp 1)^j

theorem normalized_limit : Tendsto normalized atTop (𝓝 leading) := by
  have hr : 1 < Real.exp 1 := by linarith [Real.exp_one_gt_two]
  have h1:=tendsto_pow_const_div_const_pow_of_one_lt 1 hr
  have h0:=tendsto_pow_const_div_const_pow_of_one_lt 0 hr
  have bound : Tendsto (fun j : ℕ => ((j:ℝ)+1)/Real.exp 1^j) atTop (𝓝 0) := by
    simpa only [add_div,pow_one,pow_zero,zero_add] using h1.add h0
  apply tendsto_iff_norm_sub_tendsto_zero.mpr
  refine squeeze_zero (fun _ => norm_nonneg _) (fun j => ?_) bound
  have hp : 0 < Real.exp 1^j := pow_pos (Real.exp_pos _) _
  have he:=point_error j
  rw [exp_power] at he
  rw [Real.norm_eq_abs]
  change |(point j:ℝ)/Real.exp 1^j-leading|≤_
  rw [show (point j:ℝ)/Real.exp 1^j-leading=((point j:ℝ)-leading*Real.exp 1^j)/Real.exp 1^j by
    field_simp,abs_div,abs_of_pos hp]
  exact div_le_div_of_nonneg_right he hp.le

theorem consecutive_limit : Tendsto (fun j : ℕ => (point (j+1):ℝ)/(point j:ℝ)) atTop (𝓝 (Real.exp 1)) := by
  have hn:=normalized_limit
  have hs : Tendsto (fun j : ℕ => normalized (j+1)) atTop (𝓝 leading) :=
    hn.comp (tendsto_add_atTop_nat 1)
  have h:=(hs.div hn leading_pos.ne').const_mul (Real.exp 1)
  rw [div_self leading_pos.ne',mul_one] at h
  apply h.congr'
  filter_upwards with j
  have hp : (point j:ℝ)≠0 := by exact_mod_cast (point_pos j).ne'
  have he := (Real.exp_pos 1).ne'
  change Real.exp 1*(normalized (j+1)/normalized j)=_
  unfold normalized
  rw [pow_succ]
  field_simp

theorem brockhaus_fixed_points : fixedPts.Infinite ∧
    Tendsto (fun k : ℕ => (a (k+1):ℝ)/(a k:ℝ)) atTop (𝓝 (Real.exp 1)) := by
  refine ⟨fixed_infinite,(tendsto_add_atTop_iff_nat 1).mp ?_⟩
  simpa only [enumerated] using consecutive_limit

end
end Conjectures.Brockhaus

#print axioms Conjectures.Brockhaus.brockhaus_fixed_points
