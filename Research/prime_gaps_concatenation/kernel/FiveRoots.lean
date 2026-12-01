import UniversalResult
import ModEnd
import LowSlope
import FirstMillion
import Decimal7
import Quotient8

namespace FiroozCert.Reduced
open Firoozbakht FiroozCount

theorem at_eight : coefficient 8=8 :=
  starting_slope count2 count3 count4 count5 exact_boundary Decimal7.certified exact_count_8

private theorem transport_coefficient (e n : ℕ) (v : coefficient e=0) (point : n=below e) :
    (initial n 2).gap=0 := by
  subst n
  exact v

theorem final_gap (check : ResidueChecks) : (initial From 2).gap=0 :=
  transport_coefficient 16 From (last_coefficient at_eight check) start_boundary

open OMA.S_oeis_a083677 in
theorem a083677 (check : ResidueChecks) :
    ¬ (∀ n : ℕ, 1≤n → n≠3 → ¬(n%3=1 ∧ sumFirstPrimes n%3=0) →
      ∃ k : ℕ, k<n*Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) :=
  FiroozCert.Long.a083677 (Or.inl (final_gap check))

open OMA.S_oeis_a083684 in
theorem a083684 (check : ResidueChecks) :
    ¬(∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3∣∑ i∈Finset.range n,Nat.nth Nat.Prime i)) :=
  FiroozCert.Long.a083684 (Or.inl (final_gap check))
end FiroozCert.Reduced
#print axioms FiroozCert.Reduced.a083677
#print axioms FiroozCert.Reduced.a083684
