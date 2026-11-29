module

public import Conjectures.PrimitiveBalancedCongruences
public import Mathlib.Data.Nat.Factorization.Basic

/-! # Natural exponents and their prime-power divisibility

First divide the primitive balanced count by the word length 2n. The
exponent of the positive factor at n is the sum of these necklace counts
along the successive halvings of n.
-/

@[expose] public section
namespace Conjectures.CatalanDivisibility
open Finset

theorem two_layer (e m : ℕ) (hm : 0<m) (hu : ¬2∣m) : 2^(e+1)∣count (2^e*m) := by
  cases e with
  | zero => simpa using count_even hm
  | succ e =>
    cases e with
    | zero => simpa using two_low hm hu
    | succ k =>
      apply dvd_trans _ (two_high hm hu k)
      refine ⟨2^(k+2),?_⟩
      rw [pow_succ 2 (k+2)]
      ring

theorem length_dvd (n : ℕ) (hn : 0<n) : 2*n∣count n := by
  apply (Nat.dvd_iff_prime_pow_dvd_dvd ..).mpr
  intro p k hp h
  obtain ⟨e,m,hu,rfl⟩:=Nat.exists_eq_pow_mul_and_not_dvd hn.ne' p hp.ne_one
  have hm : 0<m:=Nat.pos_of_mul_pos_left hn
  by_cases h2 : p=2
  · subst p
    have h': 2^k∣2^(e+1)*m := by simpa only [pow_succ',mul_assoc] using h
    exact ((Nat.prime_two.coprime_iff_not_dvd.mpr hu).pow_left k |>.dvd_of_dvd_mul_right h').trans
      (two_layer e m hm hu)
  have cop:=hp.coprime_iff_not_dvd.mpr (fun hd => h2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hd))
  have h': p^k∣p^e*(2*m) := by convert h using 1 <;> ring
  have pe:=((cop.mul_right (hp.coprime_iff_not_dvd.mpr hu)).pow_left k).dvd_of_dvd_mul_right h'
  apply pe.trans
  cases e with
  | zero => simp
  | succ j => exact (dvd_pow_self _ (by decide : 2≠0)).trans (odd_layer hp h2 hm hu j)

def necklace (n : ℕ) := count n/(2*n)

theorem necklace_spec {n : ℕ} (hn : 0<n) : 2*n*necklace n=count n :=
  Nat.mul_div_cancel' (length_dvd n hn)

theorem necklace_sum {n : ℕ} (hn : 0<n) :
    2*(∑ d∈n.divisors,d*necklace d)=n.centralBinom := by
  rw [mul_sum]
  have h:=primitive_sum n hn
  exact_mod_cast (show (∑ d∈n.divisors,((2*(d*necklace d):ℕ):ℤ))=n.centralBinom by
    convert h using 1
    apply sum_congr rfl
    intro d hd
    rw [← mul_assoc,necklace_spec (Nat.pos_of_mem_divisors hd),cast_count])

theorem necklace_odd {p : ℕ} (hp : p.Prime) (h2 : p≠2) (n k : ℕ) (hn : 0<n)
    (hd : p^k∣n) : p^k∣necklace n := by
  obtain ⟨e,m,hu,rfl⟩:=Nat.exists_eq_pow_mul_and_not_dvd hn.ne' p hp.ne_one
  have hkm:=((hp.coprime_iff_not_dvd.mpr hu).pow_left k).dvd_of_dvd_mul_right hd
  apply hkm.trans
  cases e with
  | zero => simp
  | succ j =>
    let P:=p^(j+1)
    have h:=odd_layer hp h2 (Nat.pos_of_mul_pos_left hn) hu j
    rw [← necklace_spec hn] at h
    change P^2∣2*(P*m)*necklace (P*m) at h
    rw [show P^2=P*P by ring,show 2*(P*m)*necklace (P*m)=P*((2*m)*necklace (P*m)) by ring] at h
    have hh:=(Nat.dvd_of_mul_dvd_mul_left (pow_pos hp.pos (j+1)) h)
    have cp:=hp.coprime_iff_not_dvd.mpr (fun hd => h2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp hd))
    exact ((cp.mul_right (hp.coprime_iff_not_dvd.mpr hu)).pow_left (j+1)).dvd_of_dvd_mul_left hh

theorem necklace_even_high (k m : ℕ) (hm : 0<m) (hu : ¬2∣m) : 2∣necklace (2^(k+2)*m) := by
  let P:=2^(k+2)
  have hp : 0<P := by dsimp [P]; positivity
  have h:=two_high hm hu k
  rw [← necklace_spec (Nat.mul_pos hp hm)] at h
  change 2*P^2∣2*(P*m)*necklace (P*m) at h
  rw [show 2*P^2=(2*P)*P by ring,show 2*(P*m)*necklace (P*m)=(2*P)*(m*necklace (P*m)) by ring] at h
  have u:=(Nat.dvd_of_mul_dvd_mul_left (by omega : 0<2*P) h)
  exact ((Nat.prime_two.coprime_iff_not_dvd.mpr hu).dvd_of_dvd_mul_left)
    ((dvd_pow_self 2 (by omega : k+2≠0)).trans u)

theorem necklace_first_pair {m : ℕ} (hm : 0<m) (hu : ¬2∣m) : 2∣necklace (2*m)+necklace m := by
  have h:=two_first_pair hm hu
  rw [← necklace_spec (by omega : 0<2*m),← necklace_spec hm] at h
  rw [show 2*(2*m)*necklace (2*m)+2*(2*m*necklace m)=4*(m*(necklace (2*m)+necklace m)) by ring] at h
  exact (Nat.prime_two.coprime_iff_not_dvd.mpr hu).dvd_of_dvd_mul_left
    (Nat.dvd_of_mul_dvd_mul_left (by decide : 0<4) (show 4*2∣_ from h))

end Conjectures.CatalanDivisibility
