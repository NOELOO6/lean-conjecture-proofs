module

public import Conjectures.GranvikCoefficients

/-! # Multiplicativity and the exceptional local factor at two -/

@[expose] public section
namespace Conjectures.Granvik
open ArithmeticFunction Finset

theorem base_mul {a b : ℕ} (hc : a.Coprime b) : base (a*b)=base a*base b := by
  simp only [base,hc.card_divisors_mul,isMultiplicative_moebius.map_mul_of_coprime hc,Nat.cast_mul]
  ring

private theorem oddBase_mul {a b : ℕ} (hc : a.Coprime b) (ha : ¬2∣a) :
    oddBase (a*b)=base a*oddBase b := by
  simp only [oddBase,oddMu,base,hc.card_divisors_mul,Nat.cast_mul,Nat.prime_two.dvd_mul,ha,false_or]
  split_ifs
  · ring
  · rw [isMultiplicative_moebius.map_mul_of_coprime hc]; ring

private theorem total_mul_odd {p a b : ℕ} (hp : 0<p) (hc : a.Coprime b) (ha : ¬2∣a) :
    total p (a*b)=total p a*total p b := by
  have h4 : ¬4∣a := fun h => ha (dvd_trans (by decide : 2∣4) h)
  have cop4 : Nat.Coprime 4 a := by
    simpa only [show 2^2=4 by decide] using (Nat.prime_two.coprime_iff_not_dvd.mpr ha).pow_left 2
  simp only [coefficient hp,base_mul hc,if_neg h4,add_zero]
  by_cases d : 4∣b
  · obtain ⟨u,rfl⟩ := d
    have eq : a*(4*u)=4*(a*u) := by ring
    have cop := hc.coprime_dvd_right (dvd_mul_left u 4)
    rw [if_pos (show 4∣a*(4*u) by rw [eq]; exact dvd_mul_right ..),if_pos (dvd_mul_right 4 u),eq]
    simp only [Nat.mul_div_cancel_left _ (by decide : 0<4)]
    rw [oddBase_mul cop ha]
    ring
  · have no : ¬4∣a*b := fun h => d (cop4.dvd_of_dvd_mul_left h)
    simp [d,no]

theorem total_mul {p a b : ℕ} (hp : 0<p) (hc : a.Coprime b) :
    total p (a*b)=total p a*total p b := by
  by_cases ha : 2∣a
  · have hb : ¬2∣b := by
      intro d
      have : 2∣1 := hc.gcd_eq_one ▸ Nat.dvd_gcd ha d
      omega
    rw [mul_comm a b,total_mul_odd hp hc.symm hb,mul_comm]
  · exact total_mul_odd hp hc ha

theorem base_prime (q : ℕ) (hq : q.Prime) : base q= -2 := by
  simp [base,hq.divisors,hq.ne_one,hq.ne_one.symm,moebius_apply_prime hq]

theorem base_high (q j : ℕ) (hq : q.Prime) : base (q^(j+2))=0 := by
  rw [base,moebius_apply_prime_pow hq (by omega),if_neg (by omega)]
  ring

theorem local_one {p : ℕ} (hp : 0<p) : total p 1=1 := by norm_num [coefficient hp,base]
theorem local_prime {p : ℕ} (hp : 0<p) {q : ℕ} (hq : q.Prime) : total p q= -2 := by
  have no : ¬4∣q := fun d => by
    rcases (Nat.dvd_prime hq).mp d with e|e
    · omega
    · exact (by decide : ¬Nat.Prime 4) (e.symm ▸ hq)
  simp [coefficient hp,no,base_prime _ hq]

theorem local_high {p : ℕ} (hp : 0<p) {q : ℕ} (hq : q.Prime) (j : ℕ) :
    total p (q^(j+2))=if q=2 ∧ j=0 then 2 else 0 := by
  rw [coefficient hp,base_high q j hq,zero_add]
  by_cases e : q=2
  · subst q
    rw [show (2:ℕ)^(j+2)=4*2^j by rw [pow_add]; ring]
    simp only [true_and,dvd_mul_right,if_true,Nat.mul_div_cancel_left _ (by decide : 0<4)]
    cases j with
    | zero => norm_num [oddBase,oddMu]
    | succ j => simp [oddBase,oddMu,dvd_pow_self 2 (by omega : j+1≠0)]
  · have no : ¬4∣q^(j+2) := by
      intro d
      have v := Nat.prime_two.dvd_of_dvd_pow ((by decide : 2∣4).trans d)
      exact e ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hq).mp v).symm
    simp [no,e]

end Conjectures.Granvik
