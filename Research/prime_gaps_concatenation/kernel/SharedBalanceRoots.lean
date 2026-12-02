import FiveRoots
import ResidueBalance
import Flat9Result
import Flat10JoinResult
import Dag11End
import Transfer12End
import CertifiedDecimal13
import FifteenthDecadeParity

namespace FiroozCert.Balanced
open Firoozbakht FiroozCount

private theorem early_counts (e : ℕ) (lo : 8 ≤ e) (hi : e ≤ 13) :
    below e = tabulated e := by
  rcases (show e = 8 ∨ e = 9 ∨ e = 10 ∨ e = 11 ∨ e = 12 ∨ e = 13 by omega) with
      h | h | h | h | h | h
  · subst e; exact exact_count_8
  · subst e; exact Flat9.certified
  · subst e; exact Flat10.verified
  · subst e; exact D11.verified
  · subst e; exact Transfer12.verified
  · subst e; exact Transfer13.verified

/-- This congruence is the shared remaining numerical hypothesis for the two statements. -/
def balance := offsetResidue (below 16 + 10 * (below 14 + below 15))

private theorem transport (e n : ℕ)
    (v : coefficient e = 0 ∨ coefficient e = -1) (point : n = below e) :
    (initial n 2).gap = 0 ∨ (initial n 2).gap = -1 := by
  subst n
  exact v

theorem counterexample (h : balance) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n % 3 ≠ 1 ∧ ∀ k, ¬ (primeConcat n k).Prime :=
  Long.counterexample (transport 16 From
    (gap_of_balance (coefficient_thirteen Reduced.at_eight early_counts)
      Transfer13.verified fifteenth_decade_odd h) start_boundary)

open OMA.S_oeis_a083677 in
theorem a083677 (h : balance) :
    ¬ (∀ n : ℕ, 1 ≤ n → n ≠ 3 → ¬ (n % 3 = 1 ∧ sumFirstPrimes n % 3 = 0) →
      ∃ k : ℕ, k < n * Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) :=
  refuted_by (counterexample h)

open OMA.S_oeis_a083684 in
theorem a083684 (h : balance) :
    ¬ (∀ n : ℕ, InSeq n → n = 3 ∨ (n % 3 = 1 ∧ 3 ∣ ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i)) :=
  refuted_by (counterexample h)

end FiroozCert.Balanced
#print axioms FiroozCert.Balanced.a083677
#print axioms FiroozCert.Balanced.a083684
