import RegisteredWindow
import OMAReductions.R_oeis_a083677_R1
-- Credit: @NOELOO6 with Codex. Uses @jgx0’s affine bridge and local sieve, PR 119725.
namespace OMA.R_oeis_a083677_R1
open OMA.S_oeis_a083677

/-- A common divisor 11 kills the local sieve on the entire eligible row.
    This locates the failure in H1 independently of the tail-prime question H2. -/
theorem empty_wheel_refutes (bad : ∃ n : ℕ, 5 ≤ n ∧ n % 3 ≠ 1 ∧ ∀ k, 11 ∣ f n k) :
    ¬ H1 := by
  obtain ⟨n, hn, hm, all⟩ := bad
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  intro h
  have hi : 4 ≤ i := by omega
  have hp : 11 ≤ Nat.nth Nat.Prime i := by
    rw [← Nat.nth_prime_four_eq_eleven]
    exact (Nat.nth_strictMono Nat.infinite_setOfPred_prime).monotone hi
  obtain ⟨k, hk⟩ := h i hi (fun he => hm he.1)
  have hc := (Finset.mem_filter.mp hk).2.2.2
  have bridge := affine_bridge (Nat.nth Nat.Prime) (fun _ => rfl) i k
  dsimp only at bridge hc
  rw [bridge] at hc
  have hd := Nat.dvd_gcd (all k) (Nat.dvd_factorial (by decide : 0 < 11) hp)
  rw [hc.gcd_eq_one] at hd
  omega

end OMA.R_oeis_a083677_R1
#print axioms OMA.R_oeis_a083677_R1.empty_wheel_refutes
namespace OMA.R_oeis_a083677_R1
open OMA.S_oeis_a083677

theorem local_sieve_necessary (h : type_of% @OMA.S_oeis_a083677.main) : H1 := by
  unfold H1
  dsimp only
  intro i hi he
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : i ≠ 0)
  obtain ⟨k,hk,hp⟩ := h (j+1+1) (by omega) (by omega) he
  refine ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hk, ?_⟩⟩
  have hpos (r : ℕ) : 0 < Nat.nth Nat.Prime r :=
    (Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime r).pos
  apply local_conditions_necessary (Nat.nth Nat.Prime) hpos (digitLen k) j k
  rw [affine_bridge (Nat.nth Nat.Prime) (fun _ => rfl) (j+1) k]
  exact hp

theorem refutation_by_local_sieve (h : ¬ H1) : ¬ (type_of% @OMA.S_oeis_a083677.main) :=
  fun hmain => h (local_sieve_necessary hmain)
end OMA.R_oeis_a083677_R1
#print axioms OMA.R_oeis_a083677_R1.refutation_by_local_sieve

namespace FiroozCert
open OMA

theorem claims_equivalent :
    (type_of% @OMA.S_oeis_a083677.main) ↔ (type_of% @OMA.S_oeis_a083684.main) := by
  have eq (n k : ℕ) : S_oeis_a083677.f n k = S_oeis_a083684.fp k n := by
    rw [S_oeis_a083677.same_concat, S_oeis_a083684.same_concat]
  constructor
  · intro claim n ⟨hn, hall⟩
    by_cases hs : n = 3
    · exact Or.inl hs
    right
    by_contra he
    have eligible : ¬ (n % 3 = 1 ∧ S_oeis_a083677.sumFirstPrimes n % 3 = 0) := by
      rintro ⟨hm, hsum⟩
      exact he ⟨hm, Nat.dvd_of_mod_eq_zero hsum⟩
    obtain ⟨k,hk,hp⟩ := claim n hn hs eligible
    exact hall k hk ((eq n k) ▸ hp)
  · intro claim n hn hs eligible
    by_contra fail
    have inside : S_oeis_a083684.InSeq n := by
      refine ⟨hn, fun k hk hp => ?_⟩
      exact fail ⟨k,hk,(eq n k).symm ▸ hp⟩
    rcases claim n inside with h | ⟨hm,hsum⟩
    · exact hs h
    · exact eligible ⟨hm, Nat.mod_eq_zero_of_dvd hsum⟩

theorem refute_both_of_sieve_failure (h : ¬ OMA.R_oeis_a083677_R1.H1) :
    ¬ (type_of% @OMA.S_oeis_a083677.main) ∧ ¬ (type_of% @OMA.S_oeis_a083684.main) := by
  have ha := OMA.R_oeis_a083677_R1.refutation_by_local_sieve h
  exact ⟨ha, fun hb => ha (claims_equivalent.mpr hb)⟩
end FiroozCert
#print axioms FiroozCert.refute_both_of_sieve_failure


theorem refute_local_sieve (h : FiroozCert.ObstructedWindow) : ¬ OMA.R_oeis_a083677_R1.H1 := by
  obtain ⟨n, lo, _, hm, all⟩ := h
  apply OMA.R_oeis_a083677_R1.empty_wheel_refutes
  refine ⟨n, by omega, hm, fun k => ?_⟩
  rw [OMA.S_oeis_a083677.same_concat]
  exact (all k).1
#print axioms refute_local_sieve
