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
