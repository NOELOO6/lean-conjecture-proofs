import OMAReductions.R_oeis_a083677_R1
import Compact083677
-- Credit: @NOELOO6 with Codex. See the attribution of the statements and affine reduction below.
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

theorem refute_local_sieve (h : FiroozCert.ObstructedWindow) : ¬ OMA.R_oeis_a083677_R1.H1 := by
  obtain ⟨n, lo, _, hm, all⟩ := h
  apply OMA.R_oeis_a083677_R1.empty_wheel_refutes
  refine ⟨n, by omega, hm, fun k => ?_⟩
  rw [OMA.S_oeis_a083677.same_concat]
  exact (all k).1
#print axioms refute_local_sieve
