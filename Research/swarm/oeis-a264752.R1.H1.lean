import OMAReductions.R_oeis_a264752_R1

/-!
# Three consecutive non-good integers force a Catalan configuration (`oeis-a264752.R1.H1`)

Proves that if `s ≥ 11` and `s`, `s + 1`, `s + 2` all fail `IsGood` (so each is either prime or a
perfect power `m ^ e` with `e ≥ 2`), then `s + 1 = m ^ a` for some even `m ≥ 4` and odd `a ≥ 3`,
and both `s` and `s + 2` are perfect powers:
1. If `s` were even, both `s` and `s + 2` would be even perfect powers `≥ 12`, hence divisible by
   `4`, contradicting `4 ∤ 2`. Thus `s` is odd and `s + 1` is an even perfect power `m ^ a`.
2. If `a` were even, `s + 1 = t ^ 2` with `t ≥ 4` even, making `s = (t - 1) * (t + 1)` composite,
   hence a perfect power `y ^ c` (`c ≥ 2`). Since `gcd(t - 1, t + 1) = 1`, both `t - 1` and `t + 1`
   are `c`-th powers `u ^ c` and `v ^ c` with `2 ≤ u < v`, contradicting `v ^ c - u ^ c ≥ 5 > 2`.
3. If `m = 2`, then `a ≥ 5` is odd, so `3 ∣ 2 ^ a + 1` makes `s + 2 = 2 ^ a + 1` composite, hence a
   perfect power `z ^ d` (`d ≥ 2`). Even `d` forces `2 ^ a = (w - 1) * (w + 1)` so `a = 3 < 5`,
   while odd `d ≥ 3` yields an odd factor `∑_{i < d} z ^ i > 1` dividing `2 ^ a`, impossible.
4. For even `m ≥ 4` and odd `a ≥ 3`, `m - 1 ∣ m ^ a - 1 = s` and `m + 1 ∣ m ^ a + 1 = s + 2` are
   nontrivial divisors, so both `s` and `s + 2` are composite and therefore perfect powers.
-/

namespace OMA.P_oeis_a264752_R1_H1

open OMA.S_oeis_a264752

private lemma not_good_elim {k : ℕ} (hk : 1 < k) (hng : ¬ IsGood k) :
    k.Prime ∨ ∃ m e : ℕ, 2 ≤ e ∧ k = m ^ e := by
  by_cases hp : k.Prime
  · exact Or.inl hp
  · right
    by_contra hpp
    exact hng ⟨hk, hp, hpp⟩

private lemma not_prime_of_even_gt_two {k : ℕ} (hk : 2 < k) (he : Even k) : ¬ k.Prime := by
  intro hp
  obtain ⟨r, rfl⟩ := he
  have h2 : 2 ∣ r + r := ⟨r, by omega⟩
  rcases (Nat.dvd_prime hp).mp h2 with h | h <;> omega

private lemma four_dvd_of_even_pow {x e : ℕ} (he : 2 ≤ e) (heven : Even (x ^ e)) :
    4 ∣ x ^ e := by
  have h2pow : 2 ∣ x ^ e := even_iff_two_dvd.mp heven
  have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow h2pow
  have h4sq : 4 ∣ x ^ 2 := by
    obtain ⟨r, rfl⟩ := h2x
    exact ⟨r ^ 2, by ring⟩
  exact h4sq.trans (pow_dvd_pow x he)

private lemma nat_coprime_mul_eq_pow {a b y c : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) (hc : 0 < c)
    (hcop : Nat.Coprime a b) (heq : a * b = y ^ c) :
    ∃ u : ℕ, a = u ^ c := by
  refine ⟨∏ p ∈ a.primeFactors, p ^ (a.factorization p / c), ?_⟩
  rw [← Finset.prod_pow]
  conv_lhs => rw [← Nat.prod_factorization_pow_eq_self ha]
  rw [Finsupp.prod, Nat.support_factorization]
  refine Finset.prod_congr rfl fun p hp => ?_
  rw [← pow_mul]
  congr 1
  have hfac : (a * b).factorization p = y.factorization p * c := by
    rw [heq, Nat.factorization_pow, Finsupp.coe_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
  rw [Nat.factorization_mul ha hb, Finsupp.add_apply] at hfac
  have hbp : b.factorization p = 0 := by
    apply Nat.factorization_eq_zero_of_not_dvd
    intro hpb
    have hp_prime := Nat.prime_of_mem_primeFactors hp
    have hpa := Nat.dvd_of_mem_primeFactors hp
    exact hp_prime.not_dvd_one (hcop.gcd_eq_one ▸ Nat.dvd_gcd hpa hpb)
  rw [hbp, add_zero] at hfac
  rw [hfac, Nat.mul_div_cancel _ hc, mul_comm]

private lemma odd_two_pow_add_one_mod_three (r : ℕ) : 3 ∣ 2 ^ (2 * r + 1) + 1 := by
  induction r with
  | zero => decide
  | succ r ih =>
    obtain ⟨q, hq⟩ := ih
    refine ⟨4 * q - 1, ?_⟩
    have hq1 : 1 ≤ q := by
      have : 1 ≤ 2 ^ (2 * r + 1) := Nat.one_le_two_pow
      omega
    have hpow : 2 ^ (2 * (r + 1) + 1) = 4 * 2 ^ (2 * r + 1) := by
      rw [show 2 * (r + 1) + 1 = (2 * r + 1) + 2 by omega, pow_add]
      ring
    omega

private lemma add_one_dvd_pow_add_one_of_odd {m a : ℕ} (ha : Odd a) : m + 1 ∣ m ^ a + 1 := by
  obtain ⟨r, rfl⟩ := ha
  induction r with
  | zero => simp
  | succ r ih =>
    obtain ⟨q, hq⟩ := ih
    have hpow : m ^ (2 * (r + 1) + 1) = m ^ 2 * m ^ (2 * r + 1) := by
      rw [show 2 * (r + 1) + 1 = (2 * r + 1) + 2 by omega, pow_add, mul_comm]
    by_cases hm : m = 0
    · subst hm
      simp
    · have hq1 : 1 ≤ q := by
        have : 1 ≤ m ^ (2 * r + 1) := Nat.one_le_pow _ _ (by omega)
        nlinarith
      refine ⟨m ^ 2 * q - (m - 1), ?_⟩
      have hident : (m + 1) * (m ^ 2 * q) = m ^ (2 * (r + 1) + 1) + m ^ 2 := by
        rw [hpow]
        calc
          (m + 1) * (m ^ 2 * q) = m ^ 2 * ((m + 1) * q) := by ring
          _ = m ^ 2 * (m ^ (2 * r + 1) + 1) := by rw [← hq]
          _ = m ^ 2 * m ^ (2 * r + 1) + m ^ 2 := by ring
      have hsub : (m + 1) * (m - 1) + 1 = m ^ 2 := by
        cases m with
        | zero => omega
        | succ k => simp; ring
      have hge : m - 1 ≤ m ^ 2 * q := by nlinarith
      rw [Nat.mul_sub]
      omega

private lemma sub_one_dvd_pow_sub_one (m a : ℕ) : m - 1 ∣ m ^ a - 1 := by
  have h := Nat.sub_dvd_pow_sub_pow m 1 a
  simpa using h

private lemma geom_sum_odd_of_odd {z d : ℕ} (hz : Odd z) (hd : Odd d) :
    Odd (∑ i ∈ Finset.range d, z ^ i) := by
  obtain ⟨r, rfl⟩ := hd
  induction r with
  | zero => simp
  | succ r ih =>
    rw [show 2 * (r + 1) + 1 = (2 * r + 1) + 1 + 1 by omega,
      Finset.sum_range_succ, Finset.sum_range_succ]
    have h1 : Odd (z ^ (2 * r + 1)) := hz.pow
    have h2 : Odd (z ^ (2 * r + 1 + 1)) := hz.pow
    rcases ih with ⟨a, ha⟩
    rcases h1 with ⟨b, hb⟩
    rcases h2 with ⟨c, hc⟩
    exact ⟨a + b + c + 1, by rw [ha, hb, hc]; ring⟩

private lemma mul_geom_sum_eq_pow_sub_one {z d : ℕ} (hz : 1 ≤ z) :
    (z - 1) * (∑ i ∈ Finset.range d, z ^ i) = z ^ d - 1 := by
  have hZ : ((z : ℤ) - 1) * (∑ i ∈ Finset.range d, (z : ℤ) ^ i) = (z : ℤ) ^ d - 1 := by
    rw [mul_comm]
    exact geom_sum_mul (z : ℤ) d
  have hz1 : 1 ≤ z ^ d := Nat.one_le_pow d z (by omega)
  zify [hz, hz1]
  exact hZ

end OMA.P_oeis_a264752_R1_H1

theorem OMA.solution : OMA.R_oeis_a264752_R1.H1 := by
  intro s hs hns0 hns1 hns2
  open OMA.P_oeis_a264752_R1_H1 in
  have hs_odd : Odd s := by
    rcases Nat.even_or_odd s with he | ho
    · exfalso
      have h0 := (not_good_elim (by omega) hns0).resolve_left
        (not_prime_of_even_gt_two (by omega) he)
      have he2 : Even (s + 2) := by
        obtain ⟨r, hr⟩ := he
        exact ⟨r + 1, by omega⟩
      have h2 := (not_good_elim (by omega) hns2).resolve_left
        (not_prime_of_even_gt_two (by omega) he2)
      obtain ⟨x, a, ha, hxa⟩ := h0
      obtain ⟨y, b, hb, hyb⟩ := h2
      have h4s : 4 ∣ s := hxa ▸ four_dvd_of_even_pow ha (hxa ▸ he)
      have h4s2 : 4 ∣ s + 2 := hyb ▸ four_dvd_of_even_pow hb (hyb ▸ he2)
      have h42 : 4 ∣ (s + 2) - s := Nat.dvd_sub h4s2 h4s
      rw [show s + 2 - s = 2 by omega] at h42
      omega
    · exact ho
  have hs1_even : Even (s + 1) := by
    obtain ⟨r, hr⟩ := hs_odd
    exact ⟨r + 1, by omega⟩
  have hs1_pp := (OMA.P_oeis_a264752_R1_H1.not_good_elim (by omega) hns1).resolve_left
    (OMA.P_oeis_a264752_R1_H1.not_prime_of_even_gt_two (by omega) hs1_even)
  obtain ⟨m, a, ha2, hma⟩ := hs1_pp
  have hm_even : Even m := by
    have h2pow : 2 ∣ m ^ a := even_iff_two_dvd.mp (hma ▸ hs1_even)
    exact even_iff_two_dvd.mpr (Nat.prime_two.dvd_of_dvd_pow h2pow)
  have hm2 : 2 ≤ m := by
    by_contra hm1
    have hcases : m = 0 ∨ m = 1 := by omega
    rcases hcases with rfl | rfl
    · rw [zero_pow (by omega)] at hma
      omega
    · rw [one_pow] at hma
      omega
  have ha_odd : Odd a := by
    rcases Nat.even_or_odd a with ha_ev | ha_od
    · exfalso
      obtain ⟨k, rfl⟩ := ha_ev
      have hk1 : 1 ≤ k := by omega
      let t : ℕ := m ^ k
      have hst : s + 1 = t ^ 2 := by
        rw [hma]
        dsimp only [t]
        rw [← pow_mul, show k + k = k * 2 by omega]
      have ht_even : Even t := by
        dsimp only [t]
        have h2m : 2 ∣ m := even_iff_two_dvd.mp hm_even
        exact even_iff_two_dvd.mpr (h2m.trans (dvd_pow_self m (by omega)))
      have ht4 : 4 ≤ t := by nlinarith
      have hsfac : s = (t - 1) * (t + 1) := by
        have h1 : (t - 1) * (t + 1) + 1 = t ^ 2 := by
          zify [show 1 ≤ t by omega]
          ring
        omega
      have hs_not_prime : ¬ s.Prime := by
        rw [hsfac]
        exact Nat.not_prime_mul (by omega) (by omega)
      have hs_pp := (OMA.P_oeis_a264752_R1_H1.not_good_elim (by omega) hns0).resolve_left
        hs_not_prime
      obtain ⟨y, c, hc2, hyc⟩ := hs_pp
      have hcop : Nat.Coprime (t - 1) (t + 1) := by
        rw [Nat.coprime_iff_gcd_eq_one]
        have hd1 : Nat.gcd (t - 1) (t + 1) ∣ t - 1 := Nat.gcd_dvd_left _ _
        have hd2 : Nat.gcd (t - 1) (t + 1) ∣ t + 1 := Nat.gcd_dvd_right _ _
        have hdsub : Nat.gcd (t - 1) (t + 1) ∣ (t + 1) - (t - 1) := Nat.dvd_sub hd2 hd1
        rw [show t + 1 - (t - 1) = 2 by omega] at hdsub
        have hle : Nat.gcd (t - 1) (t + 1) ≤ 2 := Nat.le_of_dvd (by decide) hdsub
        have hpos : 0 < Nat.gcd (t - 1) (t + 1) := Nat.gcd_pos_of_pos_left _ (by omega)
        by_cases h2 : Nat.gcd (t - 1) (t + 1) = 2
        · exfalso
          rw [h2] at hd1
          obtain ⟨r, hr⟩ := ht_even
          obtain ⟨q, hq⟩ := hd1
          omega
        · omega
      have hprod : (t - 1) * (t + 1) = y ^ c := hsfac.symm.trans hyc
      obtain ⟨u, hu⟩ := OMA.P_oeis_a264752_R1_H1.nat_coprime_mul_eq_pow
        (by omega) (by omega) (by omega) hcop hprod
      obtain ⟨v, hv⟩ := OMA.P_oeis_a264752_R1_H1.nat_coprime_mul_eq_pow
        (by omega) (by omega) (by omega) hcop.symm (mul_comm (t - 1) (t + 1) ▸ hprod)
      have hu2 : 2 ≤ u := by
        by_contra hu1
        have hcases : u = 0 ∨ u = 1 := by omega
        rcases hcases with rfl | rfl
        · rw [zero_pow (by omega)] at hu
          omega
        · rw [one_pow] at hu
          omega
      have huv : u < v := by
        by_contra hvu
        have hle : v ^ c ≤ u ^ c := Nat.pow_le_pow_left (by omega) c
        omega
      obtain ⟨d, rfl⟩ : ∃ d, c = d + 2 := ⟨c - 2, by omega⟩
      have hgap : u ^ (d + 2) + 5 ≤ v ^ (d + 2) := by
        have h1 : (u + 1) ^ (d + 2) ≤ v ^ (d + 2) := Nat.pow_le_pow_left (by omega) (d + 2)
        have h2 : u ^ d ≤ (u + 1) ^ d := Nat.pow_le_pow_left (by omega) d
        have h3 : 1 ≤ u ^ d := Nat.one_le_pow d u (by omega)
        have h4 : u ^ d * (u + 1) ^ 2 ≤ (u + 1) ^ (d + 2) := by
          rw [pow_add]
          exact Nat.mul_le_mul_right _ h2
        have h5 : u ^ d * (u + 1) ^ 2 = u ^ (d + 2) + u ^ d * (2 * u + 1) := by
          rw [pow_add]
          ring
        have h6 : 5 ≤ u ^ d * (2 * u + 1) := by nlinarith
        omega
      omega
    · exact ha_od
  have ha3 : 3 ≤ a := by
    obtain ⟨r, rfl⟩ := ha_odd
    omega
  have hm4 : 4 ≤ m := by
    by_contra hm3
    have hm_eq2 : m = 2 := by
      obtain ⟨r, hr⟩ := hm_even
      omega
    subst hm_eq2
    have ha5 : 5 ≤ a := by
      by_contra ha4
      obtain ⟨r, hr⟩ := ha_odd
      have ha_eq3 : a = 3 := by omega
      subst ha_eq3
      norm_num at hma
      omega
    have h3dvd : 3 ∣ s + 2 := by
      obtain ⟨r, rfl⟩ := ha_odd
      have h := OMA.P_oeis_a264752_R1_H1.odd_two_pow_add_one_mod_three r
      have heq : s + 2 = 2 ^ (2 * r + 1) + 1 := by
        rw [show s + 2 = (s + 1) + 1 by omega, hma]
      rwa [heq]
    have hs2_not_prime : ¬ (s + 2).Prime := by
      intro hp
      rcases (Nat.dvd_prime hp).mp h3dvd with h | h <;> omega
    have hs2_pp := (OMA.P_oeis_a264752_R1_H1.not_good_elim (by omega) hns2).resolve_left
      hs2_not_prime
    obtain ⟨z, d, hd2, hzd⟩ := hs2_pp
    have hz_eq : 2 ^ a + 1 = z ^ d := by omega
    rcases Nat.even_or_odd d with hd_ev | hd_od
    · obtain ⟨q, rfl⟩ := hd_ev
      let w : ℕ := z ^ q
      have hw : 2 ^ a + 1 = w ^ 2 := by
        rw [hz_eq]
        dsimp only [w]
        rw [← pow_mul, show q + q = q * 2 by omega]
      have hw6 : 6 ≤ w := by
        have h32 : 32 ≤ 2 ^ a := by
          calc
            32 = 2 ^ 5 := by decide
            _ ≤ 2 ^ a := Nat.pow_le_pow_right (by decide) ha5
        nlinarith
      have hfac : (w - 1) * (w + 1) = 2 ^ a := by
        have h1 : (w - 1) * (w + 1) + 1 = w ^ 2 := by
          zify [show 1 ≤ w by omega]
          ring
        omega
      obtain ⟨i, _, hi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp ⟨w + 1, hfac.symm⟩
      obtain ⟨j, _, hj⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp
        ⟨w - 1, (mul_comm (w - 1) (w + 1) ▸ hfac).symm⟩
      have hij : i < j := by
        by_contra hji
        have hle : 2 ^ j ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      have hi1 : i = 1 := by
        by_contra hne
        rcases lt_or_gt_of_ne hne with hi0 | hi2
        · have hz0 : i = 0 := by omega
          subst hz0
          rw [pow_zero] at hi
          omega
        · have h4i : 4 ∣ 2 ^ i := by
            obtain ⟨t, rfl⟩ : ∃ t, i = t + 2 := ⟨i - 2, by omega⟩
            exact ⟨2 ^ t, by rw [pow_add]; ring⟩
          have h4j : 4 ∣ 2 ^ j := by
            obtain ⟨t, rfl⟩ : ∃ t, j = t + 2 := ⟨j - 2, by omega⟩
            exact ⟨2 ^ t, by rw [pow_add]; ring⟩
          have h4sub : 4 ∣ 2 ^ j - 2 ^ i := Nat.dvd_sub h4j h4i
          rw [show 2 ^ j - 2 ^ i = 2 by omega] at h4sub
          omega
      subst hi1
      rw [pow_one] at hi
      omega
    · have hd3 : 3 ≤ d := by
        obtain ⟨r, rfl⟩ := hd_od
        omega
      have hz_odd : Odd z := by
        rcases Nat.even_or_odd z with hz_ev | hz_od
        · exfalso
          have h2z : 2 ∣ z ^ d := dvd_pow (even_iff_two_dvd.mp hz_ev) (by omega)
          have h2pow : 2 ∣ 2 ^ a := dvd_pow_self 2 (by omega)
          rw [← hz_eq] at h2z
          have h21 : 2 ∣ (2 ^ a + 1) - 2 ^ a := Nat.dvd_sub h2z h2pow
          rw [show 2 ^ a + 1 - 2 ^ a = 1 by omega] at h21
          omega
        · exact hz_od
      have hz3 : 3 ≤ z := by
        by_contra hz2
        have hz_eq1 : z = 1 := by
          obtain ⟨r, hr⟩ := hz_odd
          omega
        subst hz_eq1
        rw [one_pow] at hz_eq
        omega
      let Q : ℕ := ∑ i ∈ Finset.range d, z ^ i
      have hQ_mul : (z - 1) * Q = 2 ^ a := by
        have h := OMA.P_oeis_a264752_R1_H1.mul_geom_sum_eq_pow_sub_one (d := d) (by omega : 1 ≤ z)
        change (z - 1) * Q = z ^ d - 1 at h
        omega
      have hQ_gt1 : 1 < Q := by
        dsimp only [Q]
        have hmem0 : (0 : ℕ) ∈ Finset.range d := Finset.mem_range.mpr (by omega)
        have hmem1 : (1 : ℕ) ∈ Finset.range d := Finset.mem_range.mpr (by omega)
        have hsub : ({0, 1} : Finset ℕ) ⊆ Finset.range d := by
          intro x hx
          simp only [Finset.mem_insert, Finset.mem_singleton] at hx
          rcases hx with rfl | rfl <;> assumption
        have hsum := Finset.sum_le_sum_of_subset (f := fun i => z ^ i) hsub
        rw [Finset.sum_pair (by decide : (0 : ℕ) ≠ 1)] at hsum
        simp at hsum
        omega
      have hQ_odd : Odd Q := OMA.P_oeis_a264752_R1_H1.geom_sum_odd_of_odd hz_odd hd_od
      obtain ⟨j, _, hj⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp
        ⟨z - 1, (mul_comm (z - 1) Q ▸ hQ_mul).symm⟩
      have hj1 : 1 ≤ j := by
        by_contra hj0
        have hz0 : j = 0 := by omega
        subst hz0
        rw [pow_zero] at hj
        omega
      have h2Q : 2 ∣ Q := hj ▸ dvd_pow_self 2 (by omega)
      obtain ⟨r, hr⟩ := hQ_odd
      obtain ⟨q, hq⟩ := h2Q
      omega
  have hm_pow_ge : m ^ 3 ≤ m ^ a := Nat.pow_le_pow_right (by omega) ha3
  have hm_cube_gt : m + 2 < m ^ 3 := by
    have hcube : m ^ 3 = m * m * m := by ring
    nlinarith
  have hs_not_prime : ¬ s.Prime := by
    intro hp
    have hdvd : m - 1 ∣ s := by
      have h := OMA.P_oeis_a264752_R1_H1.sub_one_dvd_pow_sub_one m a
      rwa [show m ^ a - 1 = s by omega] at h
    rcases (Nat.dvd_prime hp).mp hdvd with h | h
    · omega
    · omega
  have hs2_not_prime : ¬ (s + 2).Prime := by
    intro hp
    have hdvd : m + 1 ∣ s + 2 := by
      have h := OMA.P_oeis_a264752_R1_H1.add_one_dvd_pow_add_one_of_odd (m := m) ha_odd
      rwa [show m ^ a + 1 = s + 2 by omega] at h
    rcases (Nat.dvd_prime hp).mp hdvd with h | h
    · omega
    · omega
  have hs_pp := (OMA.P_oeis_a264752_R1_H1.not_good_elim (by omega) hns0).resolve_left hs_not_prime
  have hs2_pp := (OMA.P_oeis_a264752_R1_H1.not_good_elim (by omega) hns2).resolve_left
    hs2_not_prime
  exact ⟨m, a, hm4, hm_even, ha3, ha_odd, hma, hs_pp, hs2_pp⟩
