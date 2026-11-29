module

public import Mathlib.Data.Nat.Periodic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.ModEq
public import Mathlib.NumberTheory.ArithmeticFunction.Moebius
public import Mathlib.Tactic

/-! # Counting the simultaneous congruences in Granvik's weighted sum

For d,e positive, count the representatives 1≤m≤de with d dividing
m and e dividing m+c. Their number is gcd(d,e) if that gcd divides
c, and zero otherwise. The periodic-shift argument also occurs for
the related unweighted problem in LeftToSolve proof A306652.
-/

@[expose] public section
namespace Conjectures.Granvik
open Finset ArithmeticFunction
open scoped ArithmeticFunction

def congruenceCount (d e c : ℕ) := ((range (d*e)).filter fun i =>
  d∣i+1 ∧ e∣i+1+c).card

private theorem dvd_iff {k a b : ℕ} (h : a ≡ b [MOD k]) : k∣a ↔ k∣b := by
  rw [←Nat.modEq_zero_iff_dvd,←Nat.modEq_zero_iff_dvd]
  exact ⟨fun ha => h.symm.trans ha, fun hb => h.trans hb⟩

theorem count_matches {d e : ℕ} (hd : 0<d) (he : 0<e) (c : ℕ) :
    congruenceCount d e c=if d.gcd e∣c then d.gcd e else 0 := by
  unfold congruenceCount
  by_cases h : d.gcd e∣c
  · rw [if_pos h]
    have compatible : 0 ≡ c [MOD d.gcd e] := (Nat.modEq_zero_iff_dvd.mpr h).symm
    obtain ⟨t,htd,hte⟩ := Nat.chineseRemainder' compatible
    have dt := Nat.modEq_zero_iff_dvd.mp htd
    let pred := fun i : ℕ => d.lcm e∣i+1
    have per : Function.Periodic pred (d*e) := by
      intro i
      apply propext
      change d.lcm e∣i+d*e+1 ↔ d.lcm e∣i+1
      rw [show i+d*e+1=i+1+d*e by ring]
      exact Nat.dvd_add_left (Nat.lcm_dvd (dvd_mul_right d e) (dvd_mul_left e d))
    have key (i : ℕ) : (d∣i+1 ∧ e∣i+1+c) ↔ pred (i+t) := by
      change _ ↔ d.lcm e∣i+t+1
      rw [Nat.lcm_dvd_iff,show i+t+1=i+1+t by omega,Nat.dvd_add_left dt]
      exact and_congr_right fun _ => (dvd_iff (hte.add_left (i+1))).symm
    have shift : ((range (d*e)).filter fun i => d∣i+1 ∧ e∣i+1+c).card =
        ((Ico t (t+d*e)).filter pred).card := by
      rw [show Ico t (t+d*e)=(range (d*e)).map (addRightEmbedding t) by
        rw [range_eq_Ico,map_add_right_Ico,zero_add,add_comm]]
      rw [filter_map,card_map]
      congr 1
      exact filter_congr fun i _ => key i
    rw [shift,Nat.filter_Ico_card_eq_of_periodic t (d*e) pred per,Nat.count_eq_card_filter_range]
    change ((range (d*e)).filter fun i => d.lcm e∣i+1).card=_
    rw [Nat.card_multiples,←Nat.gcd_mul_lcm,Nat.mul_div_cancel _ (Nat.lcm_pos hd he)]
  · rw [if_neg h,card_eq_zero,filter_eq_empty_iff]
    rintro i _ ⟨h₁,h₂⟩
    apply h
    exact (Nat.dvd_add_right ((Nat.gcd_dvd_left d e).trans h₁)).mp ((Nat.gcd_dvd_right d e).trans h₂)

/-- The unnormalized headline double sum, over exactly the divisors k of n. -/
def raw (p n : ℕ) : ℤ := ∑ i∈range n,∑ k∈n.divisors,
  if n/k∣i+1 ∧ k∣i+1+2^p then moebius (n/k)*(n/k:ℕ)*moebius k*k else 0

def weight (p d e : ℕ) : ℤ := moebius d*moebius e*(if d.gcd e∣2^p then (d.gcd e:ℤ) else 0)
def total (p n : ℕ) : ℤ := ∑ de∈n.divisorsAntidiagonal,weight p de.1 de.2

theorem raw_eq (p n : ℕ) : raw p n=(n:ℤ)*total p n := by
  unfold raw total
  rw [sum_comm,mul_sum,Nat.sum_divisorsAntidiagonal (f:=fun a b => (n:ℤ)*weight p a b)]
  apply sum_congr rfl
  intro k hk
  obtain ⟨dv,nz⟩ := Nat.mem_divisors.mp hk
  have pos := Nat.pos_of_dvd_of_pos dv (Nat.pos_of_ne_zero nz)
  have eq := Nat.div_mul_cancel dv
  have non : 0<n/k := Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero nz) dv) pos
  have factor : moebius (n/k)*(n/k:ℕ)*moebius k*k=(n:ℤ)*(moebius (n/k)*moebius k) := by
    have castEq : (n/k:ℕ)*(k:ℤ)=n := by exact_mod_cast eq
    rw [←castEq]
    ring
  simp_rw [factor]
  rw [←sum_filter,sum_const,nsmul_eq_mul]
  have counts := count_matches non pos (2^p)
  unfold congruenceCount at counts
  rw [eq] at counts
  rw [counts]
  simp only [weight,Nat.gcd_comm k (n/k)]
  split_ifs <;> push_cast <;> ring

end Conjectures.Granvik
