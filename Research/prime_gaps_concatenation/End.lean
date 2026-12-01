import DecadeTable
import CoverTools

namespace FiroozCert
open Firoozbakht

theorem start_value (inputs : CountInputs) : From = 279238341033925 := by
  have eq := inputs 16 (by decide) (by decide)
  change Nat.count Nat.Prime (10^16) = 279238341033925 at eq
  have composite : ¬ (10^16 : ℕ).Prime := by
    intro hp
    have d : 2 ∣ (10^16 : ℕ) := by decide
    have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp d
    omega
  rw [Nat.count_succ,if_neg composite,Nat.add_zero,eq]

theorem disproof_of_table_and_pairs (inputs : CountInputs) (last : At 692419 18856)
    (pairs : ∀ x y : R, ∃ t : ℕ, (Even t ∧ (t:R) = 2 ∧ (279238341033925+t)%3 ≠ 1 ∧ t≤18856) ∧
      Prefix From t x y) :
    ∃ n : ℕ, 1 ≤ n ∧ n ≠ 3 ∧ n%3 ≠ 1 ∧ ∀ k, ¬ (primeConcat n k).Prime := by
  have hs := start_value inputs
  have gaps := decade_slopes inputs
  apply from_counts_and_cover From (hs ▸ (by decide : 2 ≤ 279238341033925)) (hs ▸ gaps.1) (hs ▸ gaps.2)
  intro x y
  obtain ⟨t,⟨he,hz,h3,ht⟩,ha,hb⟩ := pairs x y
  exact ⟨t,he,hz,by rw [hs]; omega,by rwa [hs],in_window last (by decide) ht,ha,hb⟩

end FiroozCert
#print axioms FiroozCert.disproof_of_table_and_pairs
