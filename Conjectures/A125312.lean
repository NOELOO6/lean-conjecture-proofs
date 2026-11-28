module

public import Conjectures.MoessnerSieve
public import Conjectures.MoessnerGrowth

/-! # The prime-input Moessner row sums grow factorially

Gary W. Adamson proposed a linear trend for the logarithm in A125312.
At every n ≥ 16 the actual row sum lies between n! and n⁴ n!.
Thus its logarithm is asymptotic to n log n. Its difference from
2n−3 diverges to positive infinity.
-/

@[expose] public section
namespace Conjectures.Moessner
open Filter
open scoped Topology

theorem corrected :
    (∀ n ≥ 16, n.factorial≤(circled primes n).sum ∧
      (circled primes n).sum≤n^4*n.factorial) ∧
    Tendsto (fun n : ℕ => Real.log (circled primes n).sum/((n:ℝ)*Real.log n)) atTop (𝓝 1) ∧
    Tendsto (fun n : ℕ => Real.log (circled primes n).sum-(2*n-3:ℝ)) atTop atTop := by
  simpa only [circled_sum] using And.intro (fun n hn => two_sided (n:=n) hn)
    (And.intro logarithmic_limit linear_gap)

theorem disproof : ¬(∃ c : ℝ, 0≤c ∧ c<1 ∧
    Tendsto (fun n : ℕ => Real.log (circled primes n).sum-(2*n-3:ℝ)) atTop (𝓝 c)) := by
  rintro ⟨c,_,_,h⟩
  exact not_tendsto_nhds_of_tendsto_atTop corrected.2.2 c h

end Conjectures.Moessner
