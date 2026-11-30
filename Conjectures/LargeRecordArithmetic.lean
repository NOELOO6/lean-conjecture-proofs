import Mathlib

namespace Conjectures.LargeRecords

def tau (n : ℕ) : ℕ := n.divisors.card
def Record (n : ℕ) : Prop := 1 ≤ n ∧ ∀ k : ℕ, 1 ≤ k → k < n → tau k ≤ tau n

theorem tau_pos {n : ℕ} (hn : 0 < n) : 0 < tau n := by
  apply Finset.card_pos.mpr
  exact ⟨1, Nat.one_mem_divisors.mpr hn.ne'⟩

theorem tau_prime_pow_mul {p u : ℕ} (hp : p.Prime) (hu : p.Coprime u) (e : ℕ) :
    tau (p^e*u) = (e+1)*tau u := by
  change (p^e*u).divisors.card = (e+1)*u.divisors.card
  rw [(hu.pow_left e).card_divisors_mul, ← ArithmeticFunction.sigma_zero_apply,
    ArithmeticFunction.sigma_zero_apply_prime_pow hp]

theorem tau_prime_mul {p u : ℕ} (hp : p.Prime) (hu : 0<u) :
    tau u < tau (p*u) ∧ tau (p*u) ≤ 2*tau u := by
  let e := u.factorization p
  let v := u / p^e
  have hu' : p^e*v = u := Nat.ordProj_mul_ordCompl_eq_self u p
  have hv : 0<v := Nat.ordCompl_pos p hu.ne'
  have hcop : p.Coprime v := Nat.coprime_ordCompl hp hu.ne'
  have h1 : tau u = (e+1)*tau v := hu' ▸ tau_prime_pow_mul hp hcop e
  have h2 : tau (p*u) = (e+2)*tau v := by
    calc
      tau (p*u) = tau (p^(e+1)*v) := by rw [← hu',pow_succ']; congr 1; ring
      _ = _ := tau_prime_pow_mul hp hcop (e+1)
  rw [h1,h2]
  have ht := tau_pos hv
  constructor <;> nlinarith [Nat.zero_le (e*tau v)]

/-- If the odd prime p is missing, a record cannot have a prime factor larger than 2p. -/
theorem prime_bound {n p q : ℕ} (hn : Record n) (hp : p.Prime) (hp2 : p ≠ 2)
    (hnp : ¬p ∣ n) (hq : q.Prime) (hqn : q ∣ n) : q ≤ 2*p := by
  by_contra! big
  obtain ⟨u,hu⟩ := hqn
  have un : u ∣ n := hu ▸ dvd_mul_left u q
  have up : 0<u := by
    by_contra! hz
    have h0 : u=0 := by omega
    rw [h0, Nat.mul_zero] at hu
    have hpos := hn.1
    omega
  have h2 : p.Coprime 2 := hp.coprime_iff_not_dvd.mpr (fun d => hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp d))
  have hcop : p.Coprime (2*u) := h2.mul_right (hp.coprime_iff_not_dvd.mpr (fun d => hnp (d.trans un)))
  have hval : tau (p*(2*u)) = 2*tau (2*u) := by simpa using tau_prime_pow_mul hp hcop 1
  have hsmall : p*(2*u) < n := by rw [hu]; nlinarith [Nat.mul_lt_mul_of_pos_right big up]
  have upper := hn.2 _ (show 0 < p*(2*u) by have := hp.pos; positivity) hsmall
  rw [hval,hu] at upper
  have hqv := (tau_prime_mul hq up).2
  have h2v := (tau_prime_mul Nat.prime_two up).1
  omega

/-- Trading t copies of q for a missing prime bounds the exponent of q in a record. -/
theorem exponent_bound {n p q t : ℕ} (hn : Record n) (hp : p.Prime) (hnp : ¬p ∣ n)
    (hq : q.Prime) (hlt : p < q^t) : n.factorization q < 2*t := by
  by_contra! big
  let e := n.factorization q
  let u := n / q^e
  let a := e-t
  have eqe : e = a+t := by dsimp [a,e]; omega
  have up : 0<u := Nat.ordCompl_pos q (by have := hn.1; omega)
  have hcop : q.Coprime u := Nat.coprime_ordCompl hq (by have := hn.1; omega)
  have he : q^e*u = n := Nat.ordProj_mul_ordCompl_eq_self n q
  have hx : (q^a*u)*q^t = n := by
    calc (q^a*u)*q^t = q^(a+t)*u := by rw [pow_add]; ring
         _ = _ := eqe ▸ he
  have hdiv : q^a*u ∣ n := hx ▸ dvd_mul_right (q^a*u) (q^t)
  have hc : p.Coprime (q^a*u) := hp.coprime_iff_not_dvd.mpr (fun d => hnp (d.trans hdiv))
  have hsmall : p*(q^a*u) < n := by
    rw [← hx, mul_comm p]
    exact Nat.mul_lt_mul_of_pos_left hlt (by have := hq.pos; positivity)
  have hr := hn.2 _ (show 0 < p*(q^a*u) by have := hq.pos; have := hp.pos; positivity) hsmall
  have h1 : tau (p*(q^a*u)) = 2*((a+1)*tau u) := by
    simpa [tau_prime_pow_mul hq hcop a] using tau_prime_pow_mul hp hc 1
  have h2 : tau n = (e+1)*tau u := he ▸ tau_prime_pow_mul hq hcop e
  rw [h1,h2, ← Nat.mul_assoc] at hr
  have hcmp := Nat.le_of_mul_le_mul_right hr (tau_pos up)
  dsimp [a,e] at hcmp
  omega

end Conjectures.LargeRecords
