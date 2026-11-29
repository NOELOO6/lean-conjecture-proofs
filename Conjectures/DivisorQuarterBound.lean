module

public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.Tactic

/-! # An elementary uniform fourth-root bound on the divisor count -/

@[expose] public section
namespace Conjectures.DivisorRows
open Finset

def factorAllowance : ℕ := 65536^16

private theorem exponent_small (e : ℕ) : (e+1)^4 ≤ 65536*2^e := by
  by_cases h : e < 8
  · interval_cases e <;> decide
  · obtain ⟨r,rfl⟩:=Nat.exists_eq_add_of_le (by omega : 8 ≤ e)
    clear h
    induction r with
    | zero => decide
    | succ r ih =>
      change (8+r+1+1)^4 ≤ 65536*2^((8+r)+1)
      rw [pow_succ 2]
      have u : (8+r+1+1)^4 ≤ 2*(8+r+1)^4 := by
        calc
          _ ≤ (8+r+1+1)^4+(r^4+32*r^3+372*r^2+1832*r+3122) := Nat.le_add_right _ _
          _ = _ := by ring
      omega

private theorem prime_factor_bound (p e : ℕ) (hp : p.Prime) :
    (e+1)^4 ≤ (if p < 16 then 65536 else 1)*p^e := by
  split
  · exact (exponent_small e).trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hp.two_le _))
  · rename_i large
    rw [one_mul]
    calc
      _ ≤ (2^e)^4 := Nat.pow_le_pow_left (Nat.succ_le_of_lt (Nat.lt_two_pow_self)) _
      _ = 16^e := by rw [← pow_mul,Nat.mul_comm, pow_mul];norm_num
      _ ≤ p^e := Nat.pow_le_pow_left (by omega) _

theorem divisor_fourth (m : ℕ) : m.divisors.card^4 ≤ factorAllowance*m := by
  classical
  rcases eq_or_ne m 0 with rfl|pos
  · simp
  have fac : ∏ p∈m.primeFactors,p^m.factorization p=m := by
    simpa only [Finsupp.prod,Nat.support_factorization] using Nat.prod_factorization_pow_eq_self pos
  have small : (m.primeFactors.filter (· < 16)).card ≤ 16 := by
    apply le_trans (Finset.card_le_card (t:=range 16) ?_) (by simp)
    intro i hi
    exact mem_range.mpr (mem_filter.mp hi).2
  calc
    _ = ∏ p∈m.primeFactors,(m.factorization p+1)^4 := by rw [Nat.card_divisors pos,prod_pow]
    _ ≤ ∏ p∈m.primeFactors,((if p < 16 then 65536 else 1)*p^m.factorization p) :=
      Finset.prod_le_prod' (fun p hp => prime_factor_bound p _ (Nat.prime_of_mem_primeFactors hp))
    _ = 65536^(m.primeFactors.filter (· < 16)).card*m := by
      rw [prod_mul_distrib,fac,← prod_filter];simp
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) small)

theorem box_divisors {m n : ℕ} (h : m ≤ n*n) :
    m.divisors.card ≤ factorAllowance*(n.sqrt+1) := by
  have C : 1 ≤ factorAllowance := by decide
  have one := divisor_fourth m
  have sqr : n < (n.sqrt+1)^2 := Nat.lt_succ_sqrt' n
  have bound : m.divisors.card^4 ≤ (factorAllowance*(n.sqrt+1))^4 := calc
    _ ≤ factorAllowance*m := one
    _ ≤ factorAllowance*(n*n) := Nat.mul_le_mul_left _ h
    _ ≤ factorAllowance*((n.sqrt+1)^2*(n.sqrt+1)^2) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul sqr.le sqr.le)
    _ ≤ _ := by
      have powle : factorAllowance ≤ factorAllowance^4 := Nat.le_self_pow (by decide) _
      calc
        _ = factorAllowance*(n.sqrt+1)^4 := by ring
        _ ≤ factorAllowance^4*(n.sqrt+1)^4 := Nat.mul_le_mul_right _ powle
        _ = _ := (mul_pow ..).symm
  exact (Nat.pow_le_pow_iff_left (by decide : 4≠0)).mp bound

end Conjectures.DivisorRows
