import Conjectures.CypressFormula
import Conjectures.CypressEncoding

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


end Conjectures.KurkovCypress
