import PrimeParityHyperbola
import Mathlib.Data.ZMod.Basic
namespace FiroozCount.PrimeParity
open Finset Nat ArithmeticFunction

def primePowers (x : ℕ) := ((Ioc 0 x).filter IsPrimePow).card
def paritySum (x : ℕ) := ∑ d∈Ioc 0 x.sqrt, if Squarefree d then halfDivisor (x/d^2) else 0
private abbrev R := ZMod 4

private theorem wterm {n : ℕ} (hn : n≠0) :
    (2:R)^n.primeFactors.card=(if n=1 then 1 else 0) + 2*(if IsPrimePow n then 1 else 0) := by
  have v:=weight_mod hn
  by_cases one : n=1
  · subst n;simp [not_isPrimePow_one]
  by_cases pp : IsPrimePow n
  · simp [one,pp] at v ⊢
    have h:=(ZMod.natCast_eq_natCast_iff' (2^n.primeFactors.card) 2 4).mpr (by simpa using v)
    simpa using h
  · simp [one,pp] at v ⊢
    have h:=(ZMod.natCast_eq_natCast_iff' (2^n.primeFactors.card) 0 4).mpr (by simpa using v)
    simpa using h

private theorem wsum {x : ℕ} (pos : 0<x) :
    (∑ n∈Ioc 0 x,(2:R)^n.primeFactors.card)=1+2*(primePowers x:R) := by
  rw [sum_congr rfl fun n h=>wterm (mem_Ioc.mp h).1.ne',sum_add_distrib,←mul_sum]
  have atOne : (∑ n∈Ioc 0 x, if n=1 then (1:R) else 0)=1 := by simp [show 1≤x by omega]
  rw [atOne];congr 2
  rw [←sum_filter];simp [primePowers]

private theorem sq_bit (k : ℕ) : (k:R)^2=(((k%2):ℕ):R) := by
  have v : ∀ a : Fin 4,(a.val:R)^2=(((a.val%2):ℕ):R) := by decide
  have r:=v ⟨k%4,Nat.mod_lt _ (by decide)⟩
  simpa only [ZMod.natCast_mod,Nat.mod_mod_of_dvd k (by decide : 2∣4)] using r

private theorem sign_term (d h : ℕ) :
    (moebius d:R)*(2*(h:R))=2*((if Squarefree d then h else 0:ℕ):R) := by
  by_cases sf : Squarefree d
  · rw [if_pos sf,moebius_apply_of_squarefree sf]
    rcases neg_one_pow_eq_or ℤ (cardFactors d) with e|e
    · simp [e]
    · rw [e];simp only [Int.cast_neg,Int.cast_one,neg_one_mul]
      rw [←neg_mul,show -(2:R)=2 by decide]
  · simp [sf,moebius_eq_zero_of_not_squarefree sf]

/-- The parity of the number of prime powers up to x is a sum of divisor-hyperbola parities.
The divisor-sum approach follows Section 2 of D.H.J. Polymath, 'Deterministic methods to find primes'. -/
theorem prime_powers_parity {x : ℕ} (hs : 2≤x.sqrt) : primePowers x % 2 = paritySum x % 2 := by
  have positive : 0 < x := by have := Nat.sqrt_le_self x;omega
  have totals:=congrArg (fun t:ℤ=>(t:R)) (weighted_hyperbola x)
  simp only [Int.cast_sum, Int.cast_mul, Int.cast_pow, Int.cast_ofNat] at totals
  rw [wsum positive] at totals
  have each (d : ℕ) (hd : d∈Ioc 0 x.sqrt) :
      (moebius d:R)*((divisorCount (x/d^2):ℤ):R)=
      2*((if Squarefree d then halfDivisor (x/d^2) else 0:ℕ):R)-
        (moebius d:R)*((((x.sqrt/d)%2):ℕ):R) := by
    rw [divisor_half,Int.cast_sub,Int.cast_mul,Int.cast_ofNat,Int.cast_pow,Int.cast_natCast,
      Int.cast_natCast,mul_sub,sign_term,sqrt_div_square x (mem_Ioc.mp hd).1,sq_bit]
  rw [sum_congr rfl each,sum_sub_distrib,←mul_sum] at totals
  have correction:=congrArg (fun t:ℤ=>(t:R)) (moebius_floor_parity hs)
  simp only [Int.cast_sum,Int.cast_mul,Int.cast_natCast,Int.cast_neg,Int.cast_one] at correction
  rw [correction,sub_neg_eq_add,add_comm _ 1,add_right_inj] at totals
  have converted : ((2*primePowers x:ℕ):R)=((2*paritySum x:ℕ):R) := by
    simpa only [Nat.cast_mul,Nat.cast_ofNat,paritySum,Nat.cast_sum] using totals
  have e:=(ZMod.natCast_eq_natCast_iff' _ _ 4).mp converted
  omega
end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.prime_powers_parity
