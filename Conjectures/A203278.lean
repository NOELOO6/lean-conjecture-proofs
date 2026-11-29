import Conjectures.A202941

/-!
# Row sums modulo an odd prime

At index (p-1)/2 the two endpoints of the generalized binomial row equal
one. All other terms are integral multiples of p by the prime-row theorem.
Their sum is therefore an ordinary integer congruent to two modulo p.
-/

namespace Conjectures.SquarePrimeRows
open Finset SquareFactorial Conjectures.SquareFactorialModel Conjectures.PrimeRow

theorem prime_row_sum :
    ∃ q : ℕ → Polynomial ℚ,
      (q 0 = 1 ∧ ∀ m n : ℕ, (q (m+1)).eval (n : ℚ) =
        ∑ i ∈ Icc 1 n, (i : ℚ)^2 * (q m).eval (i : ℚ)) ∧
      ∀ p : ℕ, p.Prime → Odd p → ∃ t : ℤ,
        (∑ k ∈ range ((p-1)/2+1), quotient (fun j => coeffDen (q j)) ((p-1)/2) k)
          = 2 + (p : ℚ)*t := by
  refine ⟨qpoly, ⟨rfl, qpoly_eval⟩, ?_⟩
  intro p hp ho
  obtain ⟨h0, he, hi⟩ := prime_row p hp ho
  have h2 := hp.two_le
  obtain ⟨u,hu⟩ := ho
  exact sum_congruent (by omega) h0 he hi

end Conjectures.SquarePrimeRows
