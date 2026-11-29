module

public import Conjectures.BalancedEulerExponents

/-! # The multiplicative divisor of the Catalan product exponent -/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

def exponent (n : ℕ) : ℕ :=
  if h : 0<n ∧ 2∣n then necklace n + exponent (n/2) else necklace n
termination_by n
decreasing_by omega

theorem exponent_odd {n : ℕ} (h : ¬2∣n) : exponent n=necklace n := by
  rw [exponent,dif_neg (fun H => h H.2)]

theorem exponent_twice {n : ℕ} (hn : 0<n) : exponent (2*n)=necklace (2*n)+exponent n := by
  rw [exponent,dif_pos ⟨by omega,dvd_mul_right 2 n⟩,Nat.mul_div_cancel_left _ (by decide)]

theorem exponent_odd_prime {p : ℕ} (hp : p.Prime) (h2 : p≠2) (k n : ℕ) (hn : 0<n)
    (hd : p^k∣n) : p^k∣exponent n := by
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases h : 2∣n
  · obtain ⟨d,rfl⟩:=h
    have hd' : 0<d := by omega
    rw [exponent_twice hd']
    apply dvd_add (necklace_odd hp h2 _ _ hn hd)
    have cp:=hp.coprime_iff_not_dvd.mpr (fun dt => h2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp dt))
    exact ih d (by omega) hd' ((cp.pow_left k).dvd_of_dvd_mul_left hd)
  · rw [exponent_odd h]
    exact necklace_odd hp h2 _ _ hn hd

theorem exponent_even_pow (m : ℕ) (hm : 0<m) (hu : ¬2∣m) (e : ℕ) :
    2∣exponent (2^(e+1)*m) := by
  induction e with
  | zero =>
    rw [pow_one,exponent_twice hm,exponent_odd hu]
    exact necklace_first_pair hm hu
  | succ e ih =>
    have h : 2^(e+2)*m=2*(2^(e+1)*m) := by rw [pow_succ']; ring
    change 2∣exponent (2^(e+2)*m)
    rw [h,exponent_twice (by positivity)]
    exact dvd_add (h ▸ necklace_even_high e m hm hu) ih

def scheuerleDivisor (n : ℕ) := ∏ p∈n.primeFactors,p^min (n.factorization p) (p-1)

theorem divisor_dvd (n : ℕ) (hn : 0<n) : scheuerleDivisor n∣exponent n := by
  have each (p : ℕ) (h : p∈n.primeFactors) : p^min (n.factorization p) (p-1)∣exponent n := by
    have hp:=Nat.prime_of_mem_primeFactors h
    by_cases h2 : p=2
    · subst p
      have hd:=Nat.dvd_of_mem_primeFactors h
      have hn' := (Nat.prime_two.dvd_iff_one_le_factorization hn.ne').mp hd
      rw [show min (n.factorization 2) (2-1)=1 by omega,pow_one]
      obtain ⟨e,m,hu,hx⟩:=Nat.exists_eq_pow_mul_and_not_dvd hn.ne' 2 (by decide)
      cases e with
      | zero => simp_all
      | succ e =>
        rw [hx]
        exact exponent_even_pow m (by rw [hx] at hn; exact Nat.pos_of_mul_pos_left hn) hu e
    · exact exponent_odd_prime hp h2 _ n hn ((hp.pow_dvd_iff_le_factorization hn.ne').mpr (min_le_left ..))
  suffices aux : ∀ s : Finset ℕ, s⊆n.primeFactors →
      (∏ p∈s,p^min (n.factorization p) (p-1))∣exponent n from aux _ (by rfl)
  intro s
  induction s using Finset.induction_on with
  | empty => simp
  | insert p s hs ih =>
    intro sub
    have hp:=Nat.prime_of_mem_primeFactors (sub (mem_insert_self ..))
    have rest : s⊆n.primeFactors := (subset_insert ..).trans sub
    rw [prod_insert hs]
    apply Nat.Coprime.mul_dvd_of_dvd_of_dvd _ (each p (sub (mem_insert_self ..))) (ih rest)
    apply Nat.Coprime.prod_right
    intro q hq
    have hq':=Nat.prime_of_mem_primeFactors (rest hq)
    exact (((Nat.coprime_primes hp hq').mpr (fun h => hs (h ▸ hq))).pow_left _).pow_right _

end Conjectures.CatalanDivisibility
