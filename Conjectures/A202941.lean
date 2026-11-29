import Conjectures.PrimeRowArithmetic
import Conjectures.SquareFactorialModel

/-!
# The prime rows of the square-power generalized binomial triangle

For each odd prime p the first factor p enters the generalized factorial at
row d = (p-1)/2. The exponents in the factorial denominator formula are
superadditive, so all generalized binomial quotients are ordinary integers.
At d each interior quotient retains the factor p. Both endpoints equal one.

The denominator theorem is due to RoaringRagnar (LeftToSolve #91381).
-/

namespace Conjectures.SquarePrimeRows
open Finset
open SquareFactorial
open Conjectures.SquareFactorialModel
open Conjectures.PrimeRow

noncomputable def factorial (n : ℕ) : ℕ := coeffDen (qpoly n)

lemma factorial_ne_zero (n : ℕ) : factorial n ≠ 0 := coeffDen_ne_zero _

lemma factorial_zero : factorial 0 = 1 := by
  simp [factorial, qpoly, coeffDen]

lemma exponent (q : ℕ) (hq : q.Prime) (n : ℕ) :
    (factorial n).factorization q = poleBudget q (q/2) n :=
  square_denom_at_prime qpoly rfl qpoly_eval n q hq

lemma superadditive (q : ℕ) (hq : q.Prime) (a b : ℕ) :
    (factorial a).factorization q + (factorial b).factorization q ≤
    (factorial (a+b)).factorization q := by
  letI : Fact q.Prime := ⟨hq⟩
  simpa only [exponent q hq] using poleBudget_add q (q/2) a b

theorem prime_row (p : ℕ) (hp : p.Prime) (ho : Odd p) :
    let d := (p-1)/2
    quotient factorial d 0 = 1 ∧ quotient factorial d d = 1 ∧
      ∀ k : ℕ, 0 < k → k < d → ∃ t : ℤ, quotient factorial d k = (p : ℚ) * t := by
  dsimp only
  obtain ⟨u,hu⟩ := ho
  have hp2 := hp.two_le
  have heq : (p-1)/2 = p/2 := by omega
  have hpos : 0 < p/2 := by omega
  rw [heq]
  obtain ⟨hfirst,hlast⟩ := endpoints factorial factorial_zero factorial_ne_zero (p/2)
  refine ⟨hfirst, hlast, fun k hk hkd => ?_⟩
  apply interior_multiple factorial factorial_ne_zero superadditive hp _ _ hk hkd
  · rw [exponent p hp]
    simp [poleBudget, Nat.div_self hpos]
  · intro l hl
    rw [exponent p hp]
    simp [poleBudget, Nat.div_eq_of_lt hl]

/-- Full conjecture in the original iterated-polynomial formulation. -/
theorem prime_row_from_polynomials :
    ∃ q : ℕ → Polynomial ℚ,
      (q 0 = 1 ∧ ∀ m n : ℕ, (q (m+1)).eval (n : ℚ) =
        ∑ i ∈ Icc 1 n, (i : ℚ)^2 * (q m).eval (i : ℚ)) ∧
      ∀ p : ℕ, p.Prime → Odd p →
        let n := (p-1)/2
        quotient (fun j => coeffDen (q j)) n 0 = 1 ∧
        quotient (fun j => coeffDen (q j)) n n = 1 ∧
        ∀ k : ℕ, 0 < k → k < n → ∃ t : ℤ,
          quotient (fun j => coeffDen (q j)) n k = (p : ℚ)*t :=
  ⟨qpoly, ⟨rfl, qpoly_eval⟩, prime_row⟩

end Conjectures.SquarePrimeRows
