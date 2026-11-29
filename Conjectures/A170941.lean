/-
Involutions avoiding adjacent transpositions

What fraction of involutions avoid every transposition of two consecutive labels as the
number of labels grows?

David Callan conjectured that the proportion of involutions avoiding every adjacent
transposition tends to 1/e. The proof identifies the sequence defined by its fourth-order
recurrence with the exact number of such involutions, including fixed points. It also
identifies the telephone numbers in the denominator with the entire population. Kotesovec
recorded a stronger asymptotic in 2014. The recurrence appears in earlier work on RNA
structures by Stadler and Haslinger.

Inclusion-exclusion gives the ordinary generating function A(x) = H(x) I(x H(x)), with
H(x) = 1/(1+x²). Its formal derivative yields the defining recurrence. The zero-count
probability in the Poisson limit for adjacent transpositions gives the stated ratio.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A170941.md
-/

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
