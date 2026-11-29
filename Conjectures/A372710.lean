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

/-! # A372710. The sum-of-divisors boundary row and its cumulative sum -/

@[expose] public section
namespace Conjectures.DivisorRows
open Filter Topology

theorem mass_limits :
    Tendsto (fun n : ℕ => (row mass n:ℝ)/square mass n) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => (row mass n:ℝ)/(n:ℝ)^4) atTop (𝓝 0) ∧
    Tendsto (fun n : ℕ => (triangle mass n:ℝ)/square mass n) atTop (𝓝 (1/2:ℝ)) := by
  have h (n : ℕ) := row_le_cap mass n (n^2*cap n) (fun _ hj _ hk => mass_cap hj hk)
  refine ⟨weighted_negligible _ (fun n => (h n).1) _ 4 square_mass_lower,?_,?_⟩
  · have hz:=weighted_negligible _ (fun n => (h n).1)
      (fun n => n^4) 1 (fun n => by simp)
    change Tendsto (fun n : ℕ => (row mass n:ℝ)/((n^4:ℕ):ℝ)) atTop (𝓝 0) at hz
    simpa only [Nat.cast_pow] using hz
  · apply cumulative _ _ (weighted_negligible _ (fun n => (h n).2) _ 4 square_mass_lower)
    intro n hn
    have pos : 0 < n^4 := by positivity
    have := square_mass_lower n
    omega

end Conjectures.DivisorRows
