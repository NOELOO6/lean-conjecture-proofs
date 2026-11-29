module

public import Conjectures.CentralBinomialCongruences

/-! # The first doubling at an odd index

Every odd factor changes sign modulo four when shifted by twice an odd
number. An odd number of sign changes, together with the even central
binomial coefficient, gives a congruence modulo eight.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

private theorem kept_two_succ (k t : ℕ) :
    kept 2 (2*(k+1)) t=kept 2 (2*k) t*(t+2*k+1) := by
  rw [show 2*(k+1)=2*k+1+1 by omega,kept,prod_range_succ,prod_range_succ]
  rw [if_pos (show 2∣2*k+1+1 by omega),if_neg (show ¬2∣2*k+1 by omega)]
  simp [kept]

private theorem shift_four (n k : ℕ) (hn : ¬2∣n) :
    (kept 2 (2*k) (2*n):ZMod 4)=(-1)^k*(kept 2 (2*k) 0:ZMod 4) := by
  induction k with
  | zero => simp [kept]
  | succ k ih =>
    rw [kept_two_succ,kept_two_succ,Nat.cast_mul,Nat.cast_mul,ih,pow_succ]
    have h : 4∣2*n+2*(2*k+1) := by omega
    have e:=(ZMod.natCast_eq_zero_iff _ 4).mpr h
    push_cast at e ⊢
    have v : (2:ZMod 4)*n+2*k+1= -(2*k+1) := by linear_combination e
    rw [show (2:ZMod 4)*n+2*k+1= -(2*k+1) from v]
    ring

theorem binary_sum (n : ℕ) (hn : ¬2∣n) :
    8∣(2*n).centralBinom+n.centralBinom := by
  let A:=kept 2 (2*n) 0
  let B:=kept 2 (2*n) (2*n)
  have h : 4∣B+A := by
    apply (ZMod.natCast_eq_zero_iff _ _).mp
    rw [Nat.cast_add,show (B:ZMod 4)=(-1)^n*(A:ZMod 4) from shift_four n n hn]
    have odd : Odd n := Nat.not_even_iff_odd.mp (fun he => hn (even_iff_two_dvd.mp he))
    simp [odd.neg_one_pow]
  have H : 8∣n.centralBinom*(B+A) := by
    exact mul_dvd_mul (Nat.two_dvd_centralBinom_of_one_le (by omega : 0<n)) h
  rw [Nat.mul_add,← central_cancel 2 n (by decide),← Nat.add_mul] at H
  have co : Nat.Coprime 8 A := (kept_coprime 2 (2*n) Nat.prime_two).pow_left 3
  exact co.dvd_of_dvd_mul_right H

end Conjectures.CatalanDivisibility
