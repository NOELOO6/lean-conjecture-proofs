import Conjectures.CypressFormula
import Conjectures.CypressArithmetic

namespace Conjectures.KurkovCypress
open scoped BigOperators

theorem main : ∀ n m : ℕ, 0 < n →
    let w := true :: lowBits (Nat.log2 n) n
    let z := w.map (fun b => !b) ++ [false] ++ List.replicate (m + 1) true
    let r := w.count true
    (aBits z.length z : ℚ) = (1 / (Nat.factorial (r + 1) : ℚ)) *
      (∑ k ∈ Finset.Icc 1 (r + 2),
        ((m + 1 : ℕ) : ℚ) ^ (k - 1) * ((row w.length w).coeff (r + 2 - k) : ℚ)) := by
  intro n m _
  exact polynomial_formula (true :: lowBits (Nat.log2 n) n) m


/-- The closed form at the integer g(n,m) for any sequence satisfying the source recurrence. -/
theorem arithmetic_formula (a : ℕ → ℕ) (h0 : a 0 = 1) (ho : ∀ k, a (2*k+1)=a k)
    (he : ∀ j k : ℕ, a (2*(2^j*(2*k+1))) = a (2^j*(2*k+1)) + a (2^j*(2*k)))
    (n m : ℕ) (hn : 0<n) :
    let w := true :: lowBits n.log2 n
    let r := w.count true
    (a (gArg n m) : ℚ) = (1 / (Nat.factorial (r+1) : ℚ)) *
      (∑ k ∈ Finset.Icc 1 (r+2), ((m+1:ℕ):ℚ)^(k-1)*((row w.length w).coeff (r+2-k):ℚ)) := by
  dsimp only
  rw [←numeric_argument n m hn, integer_sequence a h0 ho he _ _ (le_refl _)]
  exact main n m hn

end Conjectures.KurkovCypress
