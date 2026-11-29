/-
Divisor sums along the last row of a multiplication table

Does the last row of a multiplication table account asymptotically for half the
corresponding divisor statistic of the full table?

A372709 counts divisors and A372710 sums divisors across the last row of the n by n
multiplication table. Both entries conjectured that this one row is asymptotic to half
the total of the entire square.

For both sequences, the row divided by the square tends to **zero**. The sum of the
sequence’s first n rows divided by the square tends to **one half**. For A372710, the
last row divided by n⁴ also tends to zero, which rules out the proposed positive quartic
coefficient for that row.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A372709.md
-/

module

public import Conjectures.DivisorLimits

/-! # A372709. The divisor-count boundary row and its cumulative sum -/

@[expose] public section
namespace Conjectures.DivisorRows
open Filter Topology

theorem count_limits :
    Tendsto (fun n : ℕ => (row count n:ℝ)/square count n) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => (triangle count n:ℝ)/square count n) atTop (𝓝 (1/2:ℝ)) := by
  have h (n : ℕ) := row_le_cap count n (cap n) (fun _ hj _ hk => count_cap hj hk)
  refine ⟨count_negligible _ (fun n => (h n).1),cumulative count ?_ (count_negligible _ (fun n => (h n).2))⟩
  intro n hn
  exact lt_of_lt_of_le (by positivity) (square_count_lower n)

end Conjectures.DivisorRows
