module

public import Conjectures.InvolutionRecurrence
public import Conjectures.A217876

/-! # OEIS A170941 — the zero-adjacency limit

The sequence in the title is defined by its four seeds and its
fourth-order recurrence. It counts involutions with no adjacent
transpositions. Its ratio to the telephone numbers tends to 1/e.
-/

@[expose] public section
namespace Conjectures.Involution
open Filter Finset
open scoped Topology
noncomputable section

def avoid : ℕ → ℤ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | 3 => 2
  | m+4 => avoid (m+3)+((m:ℤ)+3)*avoid (m+2)-avoid (m+1)+avoid m

theorem avoid_card (n : ℕ) : (avoid n:ℝ)=(frequency n 0:ℝ) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 | 1 | 2 | 3 =>
      rw [freq_zero_sum]
      norm_num [avoid,sum_range_succ,pop,number_zero,number_one,number_rec,Nat.choose]
    | m+4 =>
      rw [avoid,avoiding_rec]
      push_cast
      rw [ih _ (by omega),ih _ (by omega),ih _ (by omega),ih _ (by omega)]

def telephone : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | m+2 => telephone (m+1)+(m+1)*telephone m

theorem telephone_card (n : ℕ) : telephone n=number n := by
  induction n using Nat.twoStepInduction with
  | zero => exact number_zero.symm
  | one => exact number_one.symm
  | more n h₀ h₁ => rw [telephone,h₁,h₀,number_rec]

theorem avoid_limit : Tendsto (fun n => (avoid n:ℝ)/(telephone n:ℝ)) atTop (𝓝 (1/Real.exp 1)) := by
  simpa only [avoid_card,telephone_card,probability,pop] using no_adjacent_limit

end
end Conjectures.Involution
