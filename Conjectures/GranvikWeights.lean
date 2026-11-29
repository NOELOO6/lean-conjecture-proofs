module

public import Conjectures.GranvikCongruences
public import Mathlib.NumberTheory.ArithmeticFunction.Liouville

/-! # The local Möbius weights

Complementary factors contribute their usual Möbius product when they
are coprime. The only further contribution comes when both contain a
single factor of 2 and their odd parts are coprime.
-/

@[expose] public section
namespace Conjectures.Granvik
open ArithmeticFunction Finset

def oddMu (n : ℕ) : ℤ := if 2∣n then 0 else moebius n
def extra (d e : ℕ) : ℤ :=
  if 2∣d ∧ 2∣e then 2*oddMu ((d/2)*(e/2)) else 0

private theorem mu_non_coprime {a b : ℕ} (h : ¬a.Coprime b) : moebius (a*b)=0 :=
  moebius_eq_zero_of_not_squarefree (fun s => h (Nat.coprime_of_squarefree_mul s))

private theorem odd_dvd_pow {g p : ℕ} (hg : ¬2∣g) (h : g∣2^p) : g=1 := by
  have hc := (Nat.prime_two.coprime_iff_not_dvd.mpr hg).symm.pow_right p
  simpa only [Nat.Coprime,Nat.gcd_eq_left h] using hc

private theorem gcd_odd {a b : ℕ} (h : ¬(2∣a ∧ 2∣b)) : ¬2∣a.gcd b :=
  fun d => h ⟨d.trans (Nat.gcd_dvd_left _ _),d.trans (Nat.gcd_dvd_right _ _)⟩

private theorem double_mu {a : ℕ} (h : ¬2∣a) : moebius (2*a)= -moebius a := by
  rw [isMultiplicative_moebius.map_mul_of_coprime (Nat.prime_two.coprime_iff_not_dvd.mpr h),
    moebius_apply_prime Nat.prime_two,neg_one_mul]

private theorem doubled_weight {p : ℕ} (hp : 0<p) (a b : ℕ) :
    weight p (2*a) (2*b)=2*oddMu (a*b) := by
  unfold weight oddMu
  rw [Nat.gcd_mul_left]
  by_cases e : 2∣a*b
  · rw [if_pos e]
    rcases Nat.prime_two.dvd_mul.mp e with h|h
    · rw [mu_non_coprime (show ¬Nat.Coprime 2 a from fun c => Nat.prime_two.coprime_iff_not_dvd.mp c h)]
      ring
    · rw [mu_non_coprime (show ¬Nat.Coprime 2 b from fun c => Nat.prime_two.coprime_iff_not_dvd.mp c h)]
      ring
  have ha : ¬2∣a := fun d => e (dvd_mul_of_dvd_left d b)
  have hb : ¬2∣b := fun d => e (dvd_mul_of_dvd_right d a)
  rw [if_neg e,double_mu ha,double_mu hb]
  by_cases cop : a.Coprime b
  · rw [cop.gcd_eq_one,mul_one,if_pos (dvd_pow_self 2 (by omega : p≠0)),
      isMultiplicative_moebius.map_mul_of_coprime cop]
    push_cast; ring
  · have bad : ¬2*a.gcd b∣2^p := by
      intro d
      apply cop
      exact odd_dvd_pow (gcd_odd (fun h => ha h.1)) ((dvd_mul_left _ _).trans d)
    rw [if_neg bad,mu_non_coprime cop]; ring

theorem weight_eq {p : ℕ} (hp : 0<p) (d e : ℕ) :
    weight p d e=moebius (d*e)+extra d e := by
  by_cases both : 2∣d ∧ 2∣e
  · obtain ⟨⟨a,rfl⟩,⟨b,rfl⟩⟩ := both
    have notcop : ¬Nat.Coprime (2*a) (2*b) := by
      intro co
      have z := Nat.dvd_gcd (dvd_mul_right 2 a) (dvd_mul_right 2 b)
      rw [co.gcd_eq_one] at z
      omega
    simp [extra,doubled_weight hp,mu_non_coprime notcop]
  · rw [extra,if_neg both,add_zero]
    unfold weight
    by_cases co : d.Coprime e
    · rw [co.gcd_eq_one,if_pos (one_dvd _),isMultiplicative_moebius.map_mul_of_coprime co]
      simp
    · have ng : ¬d.gcd e∣2^p := fun q => co (odd_dvd_pow (gcd_odd both) q)
      rw [if_neg ng,mu_non_coprime co,mul_zero]

end Conjectures.Granvik
