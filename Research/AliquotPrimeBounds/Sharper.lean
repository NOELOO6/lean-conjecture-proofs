module
public import Bridge
@[expose] public section
namespace Aliquot
open OMA.S_oeis_a177900 Finset

theorem prime_square {p : ℕ} (hp : p.Prime) : properDivSum (p^2)=1+p := by
  have hs := ArithmeticFunction.sigma_one_apply_prime_pow (i:=2) hp
  rw [ArithmeticFunction.sigma_one_apply,Nat.sum_divisors_eq_sum_properDivisors_add_self,←sum_eq] at hs
  simp [Finset.sum_range_succ] at hs
  omega

theorem three_divisors {a b : ℕ} (ha : 1<a) (hb : 1<b) (hd : a≠b) :
    1+a+b ≤ properDivSum (a*b) := by
  have sub : ({a,b,1} : Finset ℕ) ⊆ (a*b).properDivisors := by
    intro d hm
    rcases (by simpa using hm : d=a ∨ d=b ∨ d=1) with rfl|rfl|rfl
    · exact Nat.mem_properDivisors.mpr ⟨dvd_mul_right _ _,by nlinarith⟩
    · exact Nat.mem_properDivisors.mpr ⟨dvd_mul_left _ _,by nlinarith⟩
    · exact Nat.mem_properDivisors.mpr ⟨one_dvd _,by nlinarith⟩
  have e := Finset.sum_le_sum_of_subset_of_nonneg (f:=fun d : ℕ => d) sub (fun d _ _ => Nat.zero_le d)
  rw [sum_eq]
  simpa [hd,show a≠1 by omega,show b≠1 by omega,add_comm,add_left_comm,add_assoc] using e

/-- Nonsquare-prime preimages have a strictly smaller search interval. -/
theorem inverse_alternative (k : ℕ) (hm : 2≤properDivSum k) :
    (∃ q, q.Prime ∧ k=q^2 ∧ properDivSum k=1+q) ∨ 4*k<(properDivSum k-1)^2 := by
  have hk : 2≤k := by
    by_contra! e;interval_cases k <;> norm_num [properDivSum] at hm
  have hn : ¬ k.Prime := by intro e;rw [sum_eq,e.properDivisors] at hm;simp at hm
  let q := k.minFac
  have hq : q.Prime := Nat.minFac_prime (by omega)
  have hqpos := hq.one_lt
  have qlt : q<k := (Nat.not_prime_iff_minFac_lt hk).mp hn
  obtain ⟨b,hb⟩ := Nat.minFac_dvd k
  change k=q*b at hb
  have big : 1<b := by by_contra! e;interval_cases b <;> simp_all
  by_cases eq : q=b
  · left
    have hh : k=q^2 := by rw [hb,←eq,pow_two]
    exact ⟨q,hq,hh,hh ▸ prime_square hq⟩
  · right
    have hs := three_divisors hqpos big eq
    rw [←hb] at hs
    have he : q+b≤properDivSum k-1 := by omega
    have sq := Nat.pow_le_pow_left he 2
    have strict : 4*(q*b)<(q+b)^2 := by
      have hpos : 0 < ((q:ℤ)-b)^2 := sq_pos_of_ne_zero (by exact_mod_cast sub_ne_zero.mpr (show (q:ℤ)≠b by exact_mod_cast eq))
      zify
      nlinarith
    exact (hb ▸ strict).trans_le sq

/-- If the aliquot sum is odd and at least five, the prime-square case is impossible. -/
theorem odd_bound {k m : ℕ} (hm : Odd m) (big : 5≤m) (he : properDivSum k=m) :
    4*k<(m-1)^2 := by
  rcases inverse_alternative k (by omega) with ⟨q,hq,_,e⟩ | e
  · have hp := hq.eq_two_or_odd
    obtain ⟨t,ht⟩ := hm
    omega
  · simpa only [he] using e

#print axioms odd_bound
end Aliquot
