module

public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Analysis.SpecialFunctions.Exponential
public import Mathlib.Tactic

/-! # Alternating exponential sums in the Kurepa determinant

Put q(r) = ∑_{j=0}^{r+2} (−1)ʲ/j!. These are the coefficients in a column
operation that eliminates every interior entry of the last column.
-/

@[expose] public section
namespace Conjectures.Kurepa
open Finset Filter
noncomputable section

def summand (j : ℕ) : ℝ := (-1:ℝ)^j / j.factorial
def q (r : ℕ) : ℝ := ∑ j ∈ range (r+3), summand j

theorem q_zero : q 0=1/2 := by norm_num [q,summand,sum_range_succ,Nat.factorial]
theorem q_one : q 1=1/3 := by norm_num [q,summand,sum_range_succ,Nat.factorial]

theorem q_succ (r : ℕ) : q (r+1)=q r+summand (r+3) := by rw [q,q,←sum_range_succ]

private theorem adjacent (r : ℕ) : ((r:ℝ)+4)*summand (r+4) = -summand (r+3) := by
  unfold summand
  rw [show r+4=(r+3)+1 by omega,pow_succ,Nat.factorial_succ]
  push_cast
  have h : (r:ℝ)+3+1≠0 := by positivity
  field_simp;ring

theorem balance (r : ℕ) : ((r:ℝ)+2)*q r=1+∑ j∈range (r-1),q j := by
  induction r using Nat.twoStepInduction with
  | zero => rw [q_zero];norm_num
  | one => rw [q_one];norm_num
  | more r h ih =>
    have a := adjacent r
    have e : ((r:ℝ)+4)*(q (r+2)-q (r+1))=q r-q (r+1) := by
      rw [show r+2=(r+1)+1 by omega,q_succ (r+1),q_succ r]
      ring_nf at a ⊢
      exact a
    rw [show r+2-1=r+1 by omega,sum_range_succ]
    simp only [Nat.add_sub_cancel] at ih
    push_cast at ih ⊢
    linear_combination e+ih

theorem short_sum (k : ℕ) : 7+∑ j∈range k,q j = 6+((k:ℝ)+3)*q (k+1) := by
  have e := balance (k+1)
  simp only [Nat.add_sub_cancel,Nat.cast_add,Nat.cast_one] at e
  linarith

theorem q_limit : Tendsto q atTop (nhds (Real.exp (-1))) := by
  have h : HasSum summand (Real.exp (-1)) := by
    rw [Real.exp_eq_exp_ℝ,NormedSpace.exp_eq_tsum_div]
    exact (NormedSpace.expSeries_div_summable (-1:ℝ)).hasSum
  exact h.tendsto_sum_nat.comp (tendsto_add_atTop_nat 3)

end
end Conjectures.Kurepa
