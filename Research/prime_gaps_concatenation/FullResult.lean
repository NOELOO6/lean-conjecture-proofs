import BatchHoles
import FullCover
import End
import RegisteredForms

namespace FiroozCert.Full

/-- Only the global prime counts remain as numerical hypotheses. All local primes,
all intermediate composites, the decimal widths and all 121 residues are certified. -/
theorem counterexample (inputs : Firoozbakht.CountInputs) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (Firoozbakht.primeConcat n k).Prime :=
  disproof_of_table_and_pairs inputs (at196 complete) (all_pairs complete)

open OMA.S_oeis_a083677 in
theorem a083677 (inputs : Firoozbakht.CountInputs) :
    ¬ (∀ n : ℕ, 1 ≤ n → n ≠ 3 → ¬ (n%3=1 ∧ sumFirstPrimes n%3=0) →
      ∃ k : ℕ, k < n * Nat.nth Nat.Prime (n-1) ∧ Nat.Prime (f n k)) :=
  OMA.S_oeis_a083677.refuted_by (counterexample inputs)

open OMA.S_oeis_a083684 in
theorem a083684 (inputs : Firoozbakht.CountInputs) :
    ¬ (∀ n : ℕ, InSeq n → n=3 ∨ (n%3=1 ∧ 3 ∣ ∑ i ∈ Finset.range n, Nat.nth Nat.Prime i)) :=
  OMA.S_oeis_a083684.refuted_by (counterexample inputs)
end FiroozCert.Full
#print axioms FiroozCert.Full.a083677
#print axioms FiroozCert.Full.a083684
