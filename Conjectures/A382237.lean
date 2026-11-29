/-
Pimentel’s digit-subset sequence outgrows the primes

How rapidly does the sequence of integers avoiding digit-subset divisors grow relative to
the primes?

A382237 lists positive integers that have no positive digit-subset sum as a divisor. An
admissible integer avoids the digit 1, so at most 9^d admissible integers are smaller
than 10^d. The family 23, 203, 2003, … proves infinitude. Comparing the counting bound
with Chebyshev’s lower bound for the primes proves that the ratio of the nth admissible
integer to the nth prime tends to infinity.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A382237.md
-/

module

public import Conjectures.DigitSubsetAvoidance
public import Conjectures.DecimalPrimeCounts
public import Mathlib.Data.Nat.Prime.Nth

/-! # Pimentel's digit-subset sequence outgrows the primes -/
@[expose] public section
namespace Conjectures.DigitSubset
open Filter Topology

theorem dominates (M : ℕ) :
    ∀ᶠ n : ℕ in atTop, M * Nat.nth Nat.Prime n < Nat.nth admissible n := by
  classical
  obtain ⟨D,hD⟩ := eventually_atTop.mp (prime_blocks (M+2))
  filter_upwards [eventually_ge_atTop (10^D)] with n hn
  let p := Nat.nth Nat.Prime n
  let d := Nat.log 10 p
  have pp : p.Prime := Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime n
  have hnp : n ≤ p := Nat.le_nth fun hf => (Nat.infinite_setOfPred_prime hf).elim
  have hDd : D ≤ d := calc
    D = Nat.log 10 (10^D) := (Nat.log_pow (by decide) D).symm
    _ ≤ d := Nat.log_mono_right (hn.trans hnp)
  have hcnt : Nat.primeCounting (10^d) ≤ n+1 := calc
    _ ≤ Nat.primeCounting p := Nat.monotone_primeCounting (Nat.pow_log_le_self _ pp.ne_zero)
    _ = n+1 := Nat.count_nth_succ_of_infinite Nat.infinite_setOfPred_prime n
  have hc := (few (d+(M+2))).trans_lt (hD d hDd)
  have hi : 10^(d+(M+2)) ≤ Nat.nth admissible n :=
    (Nat.count_le_iff_le_nth infinite_admissible).mp (by omega)
  have hp : p < 10^(d+1) := Nat.lt_pow_succ_log_self (by decide) _
  have hm : M < 10^(M+1) := lt_trans (Nat.lt_succ_self _) (Nat.lt_pow_self (by decide))
  calc
    _ ≤ (10^(M+1))*p := Nat.mul_le_mul_right _ hm.le
    _ < (10^(M+1))*10^(d+1) := Nat.mul_lt_mul_of_pos_left hp (by positivity)
    _ = 10^(d+(M+2)) := by rw [← pow_add]; congr 1; omega
    _ ≤ _ := hi

theorem ratio_tends_to_infinity :
    Tendsto (fun n : ℕ => (Nat.nth admissible n : ℝ) / Nat.nth Nat.Prime n) atTop atTop := by
  apply tendsto_atTop.2
  intro r
  obtain ⟨M,hM⟩ := exists_nat_gt r
  filter_upwards [dominates M] with n hn
  have hp := (Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime n).pos
  have hp' : (0:ℝ)<Nat.nth Nat.Prime n := by exact_mod_cast hp
  exact hM.le.trans ((le_div_iff₀ hp').mpr (by exact_mod_cast hn.le))

#print axioms ratio_tends_to_infinity
end Conjectures.DigitSubset
