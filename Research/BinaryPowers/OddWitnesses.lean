module

public import ModularCompleteness
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Tactic

@[expose] public section

namespace BitPowers

private theorem append_ones {k t : ℕ} (ht : Shape k t) (j : ℕ) :
    ∃ v : ℕ, Shape k v ∧ v+1 = 2^j * (t+1) := by
  induction j with
  | zero => exact ⟨t, ht, by simp⟩
  | succ j ih =>
    obtain ⟨v, hv, he⟩ := ih
    exact ⟨_, hv.odd, by rw [pow_succ']; nlinarith⟩

/-- If an odd exponent admits a Mersenne-modulus match, every positive modulus admits
a simultaneous match with both the language member and the power root odd. -/
theorem odd_witnesses_of_mersenne {k n x : ℕ} (hk : Odd k) (hn : Shape k n)
    (hx : n ≡ x^k [MOD 2^k-1]) {m : ℕ} (hm : 0 < m) :
    ∃ v y : ℕ, Shape k v ∧ Odd v ∧ Odd y ∧ v ≡ y^k [MOD m] := by
  obtain ⟨a, d, hd, rfl⟩ := Nat.exists_eq_two_pow_mul_odd hm.ne'
  obtain ⟨t, ht, htx⟩ := (shape_mod_odd_iff (k := k) hd).mpr
    ⟨n, hn, hx.of_dvd (Nat.gcd_dvd_left _ _)⟩
  let b := 2^(a+1)
  let j := d.totient*(a+1)
  have hφ : 0 < d.totient := Nat.totient_pos.mpr (by obtain ⟨w, hw⟩ := hd; omega)
  have hj : a+1 ≤ j := by dsimp [j]; nlinarith
  have hb2 : 2 ∣ b := by dsimp [b]; rw [pow_succ]; exact dvd_mul_left ..
  have hbp : 0 < b := by dsimp [b]; positivity
  have hbd : b.Coprime d := (Nat.coprime_pow_left_iff (by omega : 0 < a+1) 2 d).mpr
    hd.coprime_two_left
  obtain ⟨v, hv, hval⟩ := append_ones ht j
  have hpow_d : 2^j ≡ 1 [MOD d] := by
    simpa only [j, pow_mul, one_pow] using (Nat.ModEq.pow_totient hd.coprime_two_left).pow (a+1)
  have hvd : v ≡ t [MOD d] := by
    apply Nat.ModEq.add_right_cancel' 1
    rw [hval]
    simpa only [one_mul] using hpow_d.mul_right (t+1)
  have hdivide : b ∣ v+1 := by
    rw [hval]
    exact (pow_dvd_pow 2 hj).trans (dvd_mul_right ..)
  have hoddv : Odd v := by
    obtain ⟨w, hw⟩ := hb2.trans hdivide
    exact ⟨w-1, by omega⟩
  obtain ⟨y, hyb, hyd⟩ := Nat.chineseRemainder hbd (b-1) x
  have hone : ((b-1 : ℕ) : ZMod b) = -1 := by
    rw [Nat.cast_sub hbp, Nat.cast_one, ZMod.natCast_self, zero_sub]
  have hym : (y : ZMod b) = -1 := ((ZMod.natCast_eq_natCast_iff ..).mpr hyb).trans hone
  have hodd_y : Odd y := by
    have hy2 := hyb.of_dvd hb2
    obtain ⟨w, hw⟩ := hb2
    change y%2 = (b-1)%2 at hy2
    exact ⟨y/2, by omega⟩
  have hvb : v ≡ y^k [MOD b] := by
    apply (ZMod.natCast_eq_natCast_iff ..).mp
    rw [Nat.cast_pow, hym, hk.neg_one_pow]
    have hvz := (ZMod.natCast_eq_zero_iff ..).mpr hdivide
    simpa only [Nat.cast_add, Nat.cast_one, add_eq_zero_iff_eq_neg] using hvz
  refine ⟨v, y, hv, hoddv, hodd_y, ?_⟩
  have heq : v ≡ y^k [MOD b*d] := (Nat.modEq_and_modEq_iff_modEq_mul hbd).mp
    ⟨hvb, hvd.trans (htx.trans (hyd.pow k).symm)⟩
  exact heq.of_dvd (mul_dvd_mul_right (pow_dvd_pow 2 (by omega : a ≤ a+1)) _)

theorem odd_fifth_power_mod_everywhere {m : ℕ} (hm : 0 < m) :
    ∃ t y : ℕ, Shape 5 t ∧ Odd t ∧ Odd y ∧ t ≡ y^5 [MOD m] := by
  have hn : Shape 5 67 := Shape.odd (Shape.odd Shape.base)
  exact odd_witnesses_of_mersenne (x := 7) (by decide) hn (by decide) hm

end BitPowers
