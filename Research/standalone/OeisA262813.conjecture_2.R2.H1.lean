import OMAReductions.R_OeisA262813_conjecture_2_R2
import Mathlib

/-! Proof of OeisA262813.conjecture_2.R2.H1 via norm counting in Z[sqrt(-2)]. -/

namespace Proof_OeisA262813_H1

open Finset

private abbrev R := Zsqrtd (-2)

private lemma norm_eq (z : R) : z.norm = z.re ^ 2 + 2 * z.im ^ 2 := by
  simp only [Zsqrtd.norm]
  ring

private lemma norm_nonneg (z : R) : 0 ≤ z.norm := by
  rw [norm_eq]
  positivity

private lemma norm_eq_zero_iff (z : R) : z.norm = 0 ↔ z = 0 := by
  rw [norm_eq, Zsqrtd.ext_iff]
  constructor
  · intro h
    have h1 : z.re = 0 := by nlinarith
    have h2 : z.im = 0 := by nlinarith
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    simp [h1, h2]

private lemma norm_pos_iff (z : R) : 0 < z.norm ↔ z ≠ 0 := by
  have h0 := norm_nonneg z
  rw [Ne, ← norm_eq_zero_iff]
  omega

private lemma mul_ne_zero_R {a b : R} (ha : a ≠ 0) (hb : b ≠ 0) : a * b ≠ 0 := by
  rw [← norm_pos_iff, Zsqrtd.norm_mul]
  exact mul_pos ((norm_pos_iff a).mpr ha) ((norm_pos_iff b).mpr hb)

private lemma pow_ne_zero_R {a : R} (n : ℕ) (ha : a ≠ 0) : a ^ n ≠ 0 := by
  induction n with
  | zero =>
    intro h
    have := congrArg Zsqrtd.re h
    simp at this
  | succ k ih =>
    rw [pow_succ]
    exact mul_ne_zero_R ih ha

private lemma mul_left_cancel_R {a b c : R} (ha : a ≠ 0) (h : a * b = a * c) : b = c := by
  have h0 : (a * (b - c)).norm = 0 := by
    rw [mul_sub, h, sub_self, Zsqrtd.norm_zero]
  rw [Zsqrtd.norm_mul] at h0
  have han : a.norm ≠ 0 := ((norm_pos_iff a).mpr ha).ne'
  have hbn : (b - c).norm = 0 := (mul_eq_zero.mp h0).resolve_left han
  exact sub_eq_zero.mp ((norm_eq_zero_iff (b - c)).mp hbn)

private lemma norm_natAbs_cast (z : R) : (z.norm.natAbs : ℤ) = z.norm :=
  Int.natAbs_of_nonneg (norm_nonneg z)

private lemma norm_natAbs_mul (x y : R) : (x * y).norm.natAbs = x.norm.natAbs * y.norm.natAbs := by
  rw [Zsqrtd.norm_mul, Int.natAbs_mul]

private lemma mul_star_self (z : R) : z * star z = (z.norm : R) := by
  ext
  · simp [Zsqrtd.norm]
  · simp [Zsqrtd.norm]; ring

private lemma norm_star (z : R) : (star z).norm = z.norm := by
  rw [norm_eq, norm_eq]
  simp

private lemma norm_intCast (k : ℤ) : ((k : R)).norm = k ^ 2 := by
  rw [norm_eq]
  simp

private lemma norm_natCast (k : ℕ) : ((k : R)).norm = (k : ℤ) ^ 2 := by
  rw [norm_eq]
  simp

private lemma norm_pow (z : R) : ∀ n : ℕ, (z ^ n).norm = z.norm ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ, pow_succ, Zsqrtd.norm_mul, norm_pow z n]

private lemma norm_eq_one_iff (z : R) : z.norm = 1 ↔ z = 1 ∨ z = -1 := by
  rw [norm_eq]
  constructor
  · intro h
    have him : z.im = 0 := by nlinarith
    have hre : z.re = 1 ∨ z.re = -1 := by
      have : z.re ^ 2 = 1 := by nlinarith
      exact sq_eq_one_iff.mp this
    rcases hre with hr | hr
    · left; ext <;> simp [hr, him]
    · right; ext <;> simp [hr, him]
  · rintro (rfl | rfl) <;> norm_num

private lemma eq_or_eq_neg_of_dvd_and_norm_eq {x y : R} (hd : x ∣ y) (hn : x.norm = y.norm)
    (hx : x ≠ 0) : y = x ∨ y = -x := by
  obtain ⟨c, rfl⟩ := hd
  rw [Zsqrtd.norm_mul] at hn
  have hxp : 0 < x.norm := (norm_pos_iff x).mpr hx
  have hc : c.norm = 1 := by nlinarith
  rcases (norm_eq_one_iff c).mp hc with rfl | rfl
  · left; ring
  · right; ring

private lemma eq_or_eq_neg_of_dvd_both {x y : R} (h1 : x ∣ y) (h2 : y ∣ x) :
    y = x ∨ y = -x := by
  by_cases hx : x = 0
  · subst hx
    rcases h1 with ⟨c, rfl⟩
    left; ring
  · obtain ⟨a, ha⟩ := h1
    obtain ⟨b, hb⟩ := h2
    have hna : y.norm = x.norm * a.norm := by rw [ha, Zsqrtd.norm_mul]
    have hnb : x.norm = y.norm * b.norm := by rw [hb, Zsqrtd.norm_mul]
    have hxp : 0 < x.norm := (norm_pos_iff x).mpr hx
    have hnn := norm_nonneg a
    have hnn' := norm_nonneg b
    have hab : a.norm * b.norm = 1 := by nlinarith
    have hb1 : 1 ≤ b.norm := by
      by_contra h
      have hb0 : b.norm = 0 := by omega
      rw [hb0, mul_zero] at hab
      omega
    have ha1 : a.norm = 1 := by nlinarith
    rcases (norm_eq_one_iff a).mp ha1 with rfl | rfl
    · left; rw [ha]; ring
    · right; rw [ha]; ring

private lemma div_rem (a b : R) (hb : b ≠ 0) :
    ∃ q r : R, a = q * b + r ∧ r.norm.natAbs < b.norm.natAbs := by
  let N := b.norm
  have hN : 0 < N := (norm_pos_iff b).mpr hb
  let u := (a * star b).re
  let v := (a * star b).im
  let q1 := (2 * u + N) / (2 * N)
  let q2 := (2 * v + N) / (2 * N)
  let q : R := ⟨q1, q2⟩
  let r : R := a - q * b
  refine ⟨q, r, by ring, ?_⟩
  have hru : 4 * (u - q1 * N) ^ 2 ≤ N ^ 2 := by
    have hmod := Int.emod_nonneg (2 * u + N) (show 2 * N ≠ 0 by omega)
    have hlt := Int.emod_lt_of_pos (2 * u + N) (show 0 < 2 * N by omega)
    have hdiv := Int.mul_ediv_add_emod (2 * u + N) (2 * N)
    have hdiff : 2 * (u - q1 * N) = (2 * u + N) % (2 * N) - N := by
      dsimp only [q1]; linarith
    have h1 : -N ≤ 2 * (u - q1 * N) := by linarith
    have h2 : 2 * (u - q1 * N) ≤ N := by linarith
    nlinarith
  have hrv : 4 * (v - q2 * N) ^ 2 ≤ N ^ 2 := by
    have hmod := Int.emod_nonneg (2 * v + N) (show 2 * N ≠ 0 by omega)
    have hlt := Int.emod_lt_of_pos (2 * v + N) (show 0 < 2 * N by omega)
    have hdiv := Int.mul_ediv_add_emod (2 * v + N) (2 * N)
    have hdiff : 2 * (v - q2 * N) = (2 * v + N) % (2 * N) - N := by
      dsimp only [q2]; linarith
    have h1 : -N ≤ 2 * (v - q2 * N) := by linarith
    have h2 : 2 * (v - q2 * N) ≤ N := by linarith
    nlinarith
  have hmul : r * star b = ⟨u - q1 * N, v - q2 * N⟩ := by
    have h1 : r * star b = a * star b - q * (b * star b) := by dsimp [r]; ring
    rw [h1, mul_star_self]
    ext
    · simp [q, u, N]
    · simp [q, v, N]
  have hnorm_mul : r.norm * N = (u - q1 * N) ^ 2 + 2 * (v - q2 * N) ^ 2 := by
    have := congrArg Zsqrtd.norm hmul
    rw [Zsqrtd.norm_mul, norm_star] at this
    rw [this, norm_eq]
  have hlt : r.norm < b.norm := by nlinarith
  have hr0 := norm_nonneg r
  omega

private lemma bezout : ∀ (a b : R), ∃ g u v : R, g ∣ a ∧ g ∣ b ∧ u * a + v * b = g := by
  intro a b
  induction hn : b.norm.natAbs using Nat.strong_induction_on generalizing a b with
  | h k ih =>
    by_cases hb : b = 0
    · subst hb
      exact ⟨a, 1, 0, dvd_refl a, dvd_zero a, by ring⟩
    · obtain ⟨q, r, har, hlt⟩ := div_rem a b hb
      rw [hn] at hlt
      obtain ⟨g, u, v, hgb, hgr, huv⟩ := ih r.norm.natAbs hlt b r rfl
      refine ⟨g, v, u - v * q, ?_, hgb, ?_⟩
      · rw [har]
        exact dvd_add (dvd_mul_of_dvd_right hgb q) hgr
      · rw [har]
        linear_combination huv

private def Canon (z : R) : Prop :=
  0 < z.re ∨ (z.re = 0 ∧ 0 < z.im)

private instance : DecidablePred Canon := fun z =>
  inferInstanceAs (Decidable (0 < z.re ∨ (z.re = 0 ∧ 0 < z.im)))

private def mkCanon (z : R) : R :=
  if Canon z then z else -z

private lemma canon_mkCanon {z : R} (hz : z ≠ 0) : Canon (mkCanon z) := by
  unfold mkCanon
  split_ifs with h
  · exact h
  · unfold Canon at h ⊢
    push Not at h
    rcases lt_or_eq_of_le h.1 with hlt | heq
    · left; simp; omega
    · right
      have him : z.im ≠ 0 := by
        intro him0
        exact hz (Zsqrtd.ext heq him0)
      have hle := h.2 heq
      simp; omega

private lemma mkCanon_eq_or_neg (z : R) : mkCanon z = z ∨ mkCanon z = -z := by
  unfold mkCanon
  split_ifs <;> simp

private lemma norm_mkCanon (z : R) : (mkCanon z).norm = z.norm := by
  rcases mkCanon_eq_or_neg z with h | h <;> rw [h]
  simp

private lemma mkCanon_eq_of_eq_or_neg {x y : R} (h : x = y ∨ x = -y) :
    mkCanon x = mkCanon y := by
  have hnot : ∀ z : R, Canon z → ¬ Canon (-z) := by
    intro z hz hnz
    unfold Canon at hz hnz
    simp at hnz
    omega
  rcases h with rfl | rfl
  · rfl
  · unfold mkCanon
    by_cases hy : Canon y
    · rw [if_pos hy, if_neg (hnot y hy), neg_neg]
    · by_cases hny : Canon (-y)
      · rw [if_pos hny, if_neg hy]
      · have hy0 : y = 0 := by
          unfold Canon at hy hny
          push Not at hy hny
          simp at hny
          ext <;> simp <;> omega
        simp [hy0]

private lemma canon_unique {x y : R} (hx : Canon x) (hy : Canon y) (h : x = y ∨ x = -y) :
    x = y := by
  rcases h with rfl | rfl
  · rfl
  · exfalso
    unfold Canon at hx hy
    simp at hx
    omega

private lemma canon_ne_zero {z : R} (hz : Canon z) : z ≠ 0 := by
  intro h0
  subst h0
  unfold Canon at hz
  simp at hz

private lemma norm_box_mem {n : ℕ} {z : R} (h : z.norm = n) :
    z.re ∈ Icc (-(n : ℤ)) (n : ℤ) ∧ z.im ∈ Icc (-(n : ℤ)) (n : ℤ) := by
  rw [norm_eq] at h
  have hre : z.re ^ 2 ≤ (n : ℤ) := by nlinarith
  have him : z.im ^ 2 ≤ (n : ℤ) := by nlinarith
  have hn : (0 : ℤ) ≤ n := Nat.cast_nonneg n
  have hsq_le : ∀ x : ℤ, x ≤ x ^ 2 ∧ -x ≤ x ^ 2 := fun x => by
    rcases le_or_gt x 0 with h1 | h1
    · exact ⟨by nlinarith, by
        have : x = 0 ∨ x ≤ -1 := by omega
        rcases this with rfl | h2 <;> nlinarith⟩
    · exact ⟨by have : 1 ≤ x := by omega
                nlinarith, by nlinarith⟩
  have hre1 : -(n : ℤ) ≤ z.re ∧ z.re ≤ (n : ℤ) := by
    have := hsq_le z.re; constructor <;> linarith
  have him1 : -(n : ℤ) ≤ z.im ∧ z.im ≤ (n : ℤ) := by
    have := hsq_le z.im; constructor <;> linarith
  exact ⟨mem_Icc.mpr hre1, mem_Icc.mpr him1⟩

private def normSet (n : ℕ) : Finset R :=
  ((Icc (-(n : ℤ)) (n : ℤ) ×ˢ Icc (-(n : ℤ)) (n : ℤ)).map
    ⟨fun p => (⟨p.1, p.2⟩ : R), fun p q h => by
      cases p; cases q
      simp [Zsqrtd.ext_iff] at h
      exact Prod.ext h.1 h.2⟩).filter (fun z => Canon z ∧ z.norm = (n : ℤ))

private lemma mem_normSet {n : ℕ} {z : R} :
    z ∈ normSet n ↔ Canon z ∧ z.norm = (n : ℤ) := by
  simp only [normSet, mem_filter, mem_map, mem_product]
  constructor
  · rintro ⟨_, h⟩; exact h
  · rintro ⟨hc, hn⟩
    obtain ⟨h1, h2⟩ := norm_box_mem hn
    exact ⟨⟨(z.re, z.im), ⟨h1, h2⟩, rfl⟩, hc, hn⟩

private def f (n : ℕ) : ℕ := (normSet n).card

private lemma f_one : f 1 = 1 := by
  have hs : normSet 1 = {1} := by
    ext z
    rw [mem_normSet, mem_singleton]
    constructor
    · rintro ⟨hc, hn⟩
      rcases (norm_eq_one_iff z).mp hn with rfl | rfl
      · rfl
      · exfalso; unfold Canon at hc; simp at hc
    · rintro rfl
      exact ⟨Or.inl (by norm_num), by norm_num⟩
  simp [f, hs]

private lemma f_mul_coprime {m n : ℕ} (hm : 0 < m) (hn : 0 < n) (hcop : m.Coprime n) :
    f (m * n) = f m * f n := by
  unfold f
  rw [← card_product]
  symm
  refine Finset.card_bij (fun p _ => mkCanon (p.1 * p.2)) ?_ ?_ ?_
  · intro p hp
    rw [mem_product, mem_normSet, mem_normSet] at hp
    rw [mem_normSet]
    have hne : p.1 * p.2 ≠ 0 :=
      mul_ne_zero_R (canon_ne_zero hp.1.1) (canon_ne_zero hp.2.1)
    refine ⟨canon_mkCanon hne, ?_⟩
    rw [norm_mkCanon, Zsqrtd.norm_mul, hp.1.2, hp.2.2, Nat.cast_mul]
  · intro p1 hp1 p2 hp2 heq
    rw [mem_product, mem_normSet, mem_normSet] at hp1 hp2
    have hassoc : p1.1 * p1.2 = p2.1 * p2.2 ∨ p1.1 * p1.2 = -(p2.1 * p2.2) := by
      rcases mkCanon_eq_or_neg (p1.1 * p1.2) with h1 | h1 <;>
        rcases mkCanon_eq_or_neg (p2.1 * p2.2) with h2 | h2 <;> rw [h1, h2] at heq
      · left; exact heq
      · right; exact heq
      · right; linear_combination -heq
      · left; linear_combination -heq
    have hd1 : p1.1 ∣ p2.1 * p2.2 := by
      rcases hassoc with h | h
      · exact ⟨p1.2, h.symm⟩
      · exact ⟨-p1.2, by linear_combination h⟩
    have hbez : (m : ℤ) * (Nat.gcdA m n) + (n : ℤ) * (Nat.gcdB m n) = 1 := by
      have := Nat.gcd_eq_gcd_ab m n
      rw [hcop.gcd_eq_one] at this
      push_cast at this
      linarith
    have hbezR : ((m : R) * (Nat.gcdA m n : R)) + ((n : R) * (Nat.gcdB m n : R)) = 1 := by
      exact_mod_cast hbez
    have hm1 : (m : R) = p1.1 * star p1.1 := by
      rw [mul_star_self, hp1.1.2]; simp
    have hn2 : (n : R) = p2.2 * star p2.2 := by
      rw [mul_star_self, hp2.2.2]; simp
    have hd12 : p1.1 ∣ p2.1 := by
      obtain ⟨c, hc⟩ := hd1
      refine ⟨star p1.1 * (Nat.gcdA m n : R) * p2.1 + c * star p2.2 * (Nat.gcdB m n : R), ?_⟩
      calc
        p2.1 = p2.1 * 1 := (mul_one _).symm
        _ = p2.1 * ((m : R) * (Nat.gcdA m n : R) + (n : R) * (Nat.gcdB m n : R)) := by rw [hbezR]
        _ = p1.1 * (star p1.1 * (Nat.gcdA m n : R) * p2.1) +
            (p2.1 * p2.2) * (star p2.2 * (Nat.gcdB m n : R)) := by rw [hm1, hn2]; ring
        _ = p1.1 * (star p1.1 * (Nat.gcdA m n : R) * p2.1 +
            c * star p2.2 * (Nat.gcdB m n : R)) := by rw [hc]; ring
    have heq1 : p1.1 = p2.1 :=
      (canon_unique hp2.1.1 hp1.1.1
        (eq_or_eq_neg_of_dvd_and_norm_eq hd12 (by rw [hp1.1.2, hp2.1.2])
          (canon_ne_zero hp1.1.1))).symm
    have hne1 : p1.1 ≠ 0 := canon_ne_zero hp1.1.1
    have h2eq : p1.2 = p2.2 ∨ p1.2 = -p2.2 := by
      rcases hassoc with h | h
      · rw [heq1] at h
        left; exact mul_left_cancel_R (heq1 ▸ hne1) h
      · rw [heq1] at h
        have h' : p2.1 * p1.2 = p2.1 * (-p2.2) := by linear_combination h
        right; exact mul_left_cancel_R (heq1 ▸ hne1) h'
    have heq2 : p1.2 = p2.2 := canon_unique hp1.2.1 hp2.2.1 h2eq
    exact Prod.ext heq1 heq2
  · intro z hz
    rw [mem_normSet] at hz
    obtain ⟨d, u1, v1, hdz, hdm, hbez1⟩ := bezout z (m : R)
    obtain ⟨e, u2, v2, hez, hen, hbez2⟩ := bezout z (n : R)
    have hbezZ : (m : ℤ) * (Nat.gcdA m n) + (n : ℤ) * (Nat.gcdB m n) = 1 := by
      have := Nat.gcd_eq_gcd_ab m n
      rw [hcop.gcd_eq_one] at this
      push_cast at this
      linarith
    have hbezR : ((m : R) * (Nat.gcdA m n : R)) + ((n : R) * (Nat.gcdB m n : R)) = 1 := by
      exact_mod_cast hbezZ
    have hde_dvd_z : d * e ∣ z := by
      obtain ⟨md, hmd⟩ := hdm
      obtain ⟨ne', hne'⟩ := hen
      obtain ⟨zd, hzd⟩ := hdz
      obtain ⟨ze, hze⟩ := hez
      refine ⟨zd * ne' * (Nat.gcdB m n : R) + ze * md * (Nat.gcdA m n : R), ?_⟩
      calc
        z = z * 1 := (mul_one _).symm
        _ = z * ((m : R) * (Nat.gcdA m n : R) + (n : R) * (Nat.gcdB m n : R)) := by rw [hbezR]
        _ = z * (d * md) * (Nat.gcdA m n : R) + z * (e * ne') * (Nat.gcdB m n : R) := by
          rw [← hmd, ← hne']; ring
        _ = (e * ze) * (d * md) * (Nat.gcdA m n : R) +
            (d * zd) * (e * ne') * (Nat.gcdB m n : R) := by rw [← hze, ← hzd]
        _ = d * e * (zd * ne' * (Nat.gcdB m n : R) + ze * md * (Nat.gcdA m n : R)) := by ring
    have hz_dvd_de : z ∣ d * e := by
      have hzmn : z ∣ (m : R) * (n : R) := by
        refine ⟨star z, ?_⟩
        rw [mul_star_self, hz.2]
        simp
      obtain ⟨c, hc⟩ := hzmn
      refine ⟨u1 * u2 * z + u1 * v2 * (n : R) + v1 * u2 * (m : R) + v1 * v2 * c, ?_⟩
      calc
        d * e = (u1 * z + v1 * (m : R)) * (u2 * z + v2 * (n : R)) := by rw [hbez1, hbez2]
        _ = z * (u1 * u2 * z + u1 * v2 * (n : R) + v1 * u2 * (m : R)) +
            v1 * v2 * ((m : R) * (n : R)) := by ring
        _ = z * (u1 * u2 * z + u1 * v2 * (n : R) + v1 * u2 * (m : R) + v1 * v2 * c) := by
          rw [hc]; ring
    have hzde : z = d * e ∨ z = -(d * e) := eq_or_eq_neg_of_dvd_both hde_dvd_z hz_dvd_de
    have hnorm_de : d.norm * e.norm = (m : ℤ) * (n : ℤ) := by
      have h1 : (d * e).norm = z.norm := by
        rcases hzde with h | h <;> rw [h]; simp
      rw [Zsqrtd.norm_mul, hz.2, Nat.cast_mul] at h1
      exact h1
    have hd_dvd_m : d.norm.natAbs ∣ m := by
      have h1 : d.norm.natAbs ∣ m * m := by
        obtain ⟨k, hk⟩ := hdm
        have := congrArg (fun w : R => w.norm.natAbs) hk
        rw [norm_natAbs_mul, norm_natCast, Int.natAbs_pow, Int.natAbs_natCast, sq] at this
        exact ⟨k.norm.natAbs, this⟩
      have h2 : d.norm.natAbs ∣ m * n := by
        have := congrArg Int.natAbs hnorm_de
        rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at this
        exact ⟨e.norm.natAbs, this.symm⟩
      have h3 : d.norm.natAbs ∣ Nat.gcd (m * m) (m * n) := Nat.dvd_gcd h1 h2
      rw [Nat.gcd_mul_left, hcop.gcd_eq_one, mul_one] at h3
      exact h3
    have he_dvd_n : e.norm.natAbs ∣ n := by
      have h1 : e.norm.natAbs ∣ n * n := by
        obtain ⟨k, hk⟩ := hen
        have := congrArg (fun w : R => w.norm.natAbs) hk
        rw [norm_natAbs_mul, norm_natCast, Int.natAbs_pow, Int.natAbs_natCast, sq] at this
        exact ⟨k.norm.natAbs, this⟩
      have h2 : e.norm.natAbs ∣ m * n := by
        have := congrArg Int.natAbs hnorm_de
        rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at this
        exact ⟨d.norm.natAbs, by rw [mul_comm e.norm.natAbs]; exact this.symm⟩
      have h3 : e.norm.natAbs ∣ Nat.gcd (n * n) (m * n) := Nat.dvd_gcd h1 h2
      rw [mul_comm m n, Nat.gcd_mul_left, hcop.symm.gcd_eq_one, mul_one] at h3
      exact h3
    have hd_le : d.norm.natAbs ≤ m := Nat.le_of_dvd hm hd_dvd_m
    have he_le : e.norm.natAbs ≤ n := Nat.le_of_dvd hn he_dvd_n
    have hprod_nat : d.norm.natAbs * e.norm.natAbs = m * n := by
      have := congrArg Int.natAbs hnorm_de
      simpa [Int.natAbs_mul] using this
    have hd_eq : d.norm.natAbs = m := by
      by_contra hne
      have hlt : d.norm.natAbs < m := lt_of_le_of_ne hd_le hne
      have : d.norm.natAbs * e.norm.natAbs < m * n :=
        lt_of_le_of_lt (Nat.mul_le_mul_left _ he_le) (Nat.mul_lt_mul_of_pos_right hlt hn)
      omega
    have he_eq : e.norm.natAbs = n := by
      rw [hd_eq] at hprod_nat
      exact Nat.eq_of_mul_eq_mul_left hm hprod_nat
    have hd_norm : d.norm = m := by rw [← norm_natAbs_cast d, hd_eq]
    have he_norm : e.norm = n := by rw [← norm_natAbs_cast e, he_eq]
    have hd_ne : d ≠ 0 := (norm_pos_iff d).mp (by omega)
    have he_ne : e ≠ 0 := (norm_pos_iff e).mp (by omega)
    refine ⟨(mkCanon d, mkCanon e), ?_, ?_⟩
    · rw [mem_product, mem_normSet, mem_normSet]
      exact ⟨⟨canon_mkCanon hd_ne, by rw [norm_mkCanon, hd_norm]⟩,
             ⟨canon_mkCanon he_ne, by rw [norm_mkCanon, he_norm]⟩⟩
    · have hprod_assoc : mkCanon d * mkCanon e = z ∨ mkCanon d * mkCanon e = -z := by
        rcases mkCanon_eq_or_neg d with h1 | h1 <;>
          rcases mkCanon_eq_or_neg e with h2 | h2 <;>
          rcases hzde with h3 | h3 <;>
          rw [h1, h2, h3]
        · left; ring
        · right; ring
        · right; ring
        · left; ring
        · right; ring
        · left; ring
        · left; ring
        · right; ring
      have := mkCanon_eq_of_eq_or_neg hprod_assoc
      rw [this]
      simp [mkCanon, hz.1]

private lemma prime_dvd_of_neg_two_nonsquare {p : ℕ} (hp : p.Prime)
    (hns : ¬ IsSquare (-2 : ZMod p)) {z : R} (hd : (p : ℤ) ∣ z.norm) : (p : R) ∣ z := by
  have : Fact p.Prime := ⟨hp⟩
  rw [norm_eq] at hd
  have hmod : ((z.re : ZMod p)) ^ 2 + 2 * ((z.im : ZMod p)) ^ 2 = 0 := by
    have := (ZMod.intCast_zmod_eq_zero_iff_dvd (z.re ^ 2 + 2 * z.im ^ 2) p).mpr hd
    push_cast at this
    exact this
  have him0 : (z.im : ZMod p) = 0 := by
    by_contra hne
    have hsq : ((z.re : ZMod p) * (z.im : ZMod p)⁻¹) ^ 2 = -2 := by
      have h1 : ((z.re : ZMod p)) ^ 2 = -2 * ((z.im : ZMod p)) ^ 2 := by linear_combination hmod
      rw [mul_pow, h1]
      field_simp [hne]
    exact hns ⟨(z.re : ZMod p) * (z.im : ZMod p)⁻¹, by rw [← sq]; exact hsq.symm⟩
  have hre0 : (z.re : ZMod p) = 0 := by
    rw [him0] at hmod
    have : ((z.re : ZMod p)) ^ 2 = 0 := by linear_combination hmod
    exact (mul_eq_zero.mp (by rwa [sq] at this)).elim id id
  obtain ⟨a, ha⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd z.re p).mp hre0
  obtain ⟨b, hb⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd z.im p).mp him0
  refine ⟨⟨a, b⟩, ?_⟩
  ext <;> simp [ha, hb]

private lemma f_prime_pow_inert {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hchi : ZMod.χ₈' (p : ZMod 8) = -1) :
    ∀ e : ℕ, (f (p ^ e) : ℤ) = ∑ d ∈ (p ^ e).divisors, ZMod.χ₈' (d : ZMod 8) := by
  have : Fact p.Prime := ⟨hp⟩
  have hleg : legendreSym p (-2) = -1 := by
    rw [legendreSym.at_neg_two hp2, hchi]
  have hns : ¬ IsSquare (-2 : ZMod p) := by
    have hns' : ¬ IsSquare ((-2 : ℤ) : ZMod p) := (legendreSym.eq_neg_one_iff p).mp hleg
    simpa using hns'
  have hstep : ∀ e : ℕ, f (p ^ (e + 2)) = f (p ^ e) := by
    intro e
    unfold f
    symm
    refine Finset.card_bij (fun z _ => (p : R) * z) ?_ ?_ ?_
    · intro z hz
      rw [mem_normSet] at hz ⊢
      have hp0 : (0 : ℤ) < p := Nat.cast_pos.mpr hp.pos
      refine ⟨?_, ?_⟩
      · unfold Canon at hz ⊢
        rcases hz.1 with hre | ⟨hre, him⟩
        · left; simp; exact mul_pos hp0 hre
        · right; simp [hre]; exact mul_pos hp0 him
      · rw [Zsqrtd.norm_mul, norm_natCast, hz.2]
        push_cast; ring
    · intro z1 _ z2 _ heq
      have hpne : (p : R) ≠ 0 := by
        intro h
        have := congrArg Zsqrtd.re h
        simp [hp.ne_zero] at this
      exact mul_left_cancel_R hpne heq
    · intro z hz
      rw [mem_normSet] at hz
      have hpd : (p : ℤ) ∣ z.norm := by
        rw [hz.2]
        exact_mod_cast dvd_pow_self p (by omega : e + 2 ≠ 0)
      obtain ⟨w, hw⟩ := prime_dvd_of_neg_two_nonsquare hp hns hpd
      have hwn : w.norm = (p ^ e : ℕ) := by
        have h1 : (p : ℤ) ^ 2 * w.norm = (p : ℤ) ^ 2 * (p ^ e : ℕ) := by
          calc
            (p : ℤ) ^ 2 * w.norm = ((p : R) * w).norm := by rw [Zsqrtd.norm_mul, norm_natCast]
            _ = z.norm := by rw [← hw]
            _ = (p ^ (e + 2) : ℕ) := hz.2
            _ = (p : ℤ) ^ 2 * (p ^ e : ℕ) := by push_cast; ring
        have hp2pos : (0 : ℤ) < (p : ℤ) ^ 2 := pow_pos (Nat.cast_pos.mpr hp.pos) 2
        nlinarith
      have hwc : Canon w := by
        have hp0 : (0 : ℤ) < p := Nat.cast_pos.mpr hp.pos
        have hz' := hz.1
        rw [hw] at hz'
        unfold Canon at hz' ⊢
        rcases hz' with hre | ⟨hre, him⟩
        · simp at hre
          left; nlinarith
        · simp at hre him
          have hwre : w.re = 0 := hre.resolve_left hp.ne_zero
          right; exact ⟨hwre, by nlinarith⟩
      exact ⟨w, mem_normSet.mpr ⟨hwc, hwn⟩, hw.symm⟩
  have hf1 : f p = 0 := by
    unfold f
    rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
    intro z hz
    rw [mem_normSet] at hz
    have hpd : (p : ℤ) ∣ z.norm := by rw [hz.2]
    obtain ⟨w, hw⟩ := prime_dvd_of_neg_two_nonsquare hp hns hpd
    have := congrArg Zsqrtd.norm hw
    rw [Zsqrtd.norm_mul, norm_natCast, hz.2] at this
    have hwn := norm_nonneg w
    have hwn0 : w.norm = 0 ∨ 1 ≤ w.norm := by omega
    have hp2Z : (2 : ℤ) ≤ p := by exact_mod_cast hp.two_le
    rcases hwn0 with h0 | h1 <;> nlinarith
  have hsum : ∀ e : ℕ, ∑ d ∈ (p ^ e).divisors, ZMod.χ₈' (d : ZMod 8) =
      if Even e then 1 else 0 := by
    intro e
    rw [Nat.divisors_prime_pow hp, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk, Nat.cast_pow, map_pow, hchi]
    induction e with
    | zero => simp
    | succ k ih =>
      rw [Finset.sum_range_succ, ih]
      by_cases hk : Even k
      · rw [if_pos hk, if_neg (by simpa [Nat.even_add_one] using hk)]
        obtain ⟨t, rfl⟩ := hk
        rw [show t + t + 1 = 2 * t + 1 by omega, pow_succ, pow_mul]
        norm_num
      · rw [if_neg hk, if_pos (by simpa [Nat.even_add_one] using hk)]
        have hodd : Odd k := Nat.not_even_iff_odd.mp hk
        obtain ⟨t, rfl⟩ := hodd
        rw [show 2 * t + 1 + 1 = 2 * (t + 1) by omega, pow_mul]
        norm_num
  intro e
  rw [hsum e]
  induction e using Nat.twoStepInduction with
  | zero => simp [f_one]
  | one => simp [hf1]
  | more k ih _ =>
    rw [hstep k, ih]
    simp [Nat.even_add]

private lemma prime_dvd_mul_of_norm_prime {π x y : R} {p : ℕ} (hp : p.Prime)
    (hπ : π.norm = p) (hd : π ∣ x * y) : π ∣ x ∨ π ∣ y := by
  obtain ⟨g, u, v, hgπ, hgx, hbez⟩ := bezout π x
  have hg_dvd : g.norm.natAbs ∣ p := by
    obtain ⟨c, hc⟩ := hgπ
    have := congrArg (fun w : R => w.norm.natAbs) hc
    rw [norm_natAbs_mul, hπ, Int.natAbs_natCast] at this
    exact ⟨c.norm.natAbs, this⟩
  rcases hp.eq_one_or_self_of_dvd g.norm.natAbs hg_dvd with h1 | hp'
  · right
    have hgn : g.norm = 1 := by rw [← norm_natAbs_cast g, h1]; simp
    rcases (norm_eq_one_iff g).mp hgn with hg1 | hg1
    · obtain ⟨c, hc⟩ := hd
      refine ⟨u * y + v * c, ?_⟩
      calc
        y = 1 * y := (one_mul y).symm
        _ = (u * π + v * x) * y := by rw [hbez, hg1]
        _ = π * (u * y) + v * (x * y) := by ring
        _ = π * (u * y + v * c) := by rw [hc]; ring
    · obtain ⟨c, hc⟩ := hd
      refine ⟨-(u * y + v * c), ?_⟩
      calc
        y = -(-1 * y) := by ring
        _ = -((u * π + v * x) * y) := by rw [hbez, hg1]
        _ = -(π * (u * y) + v * (x * y)) := by ring
        _ = π * -(u * y + v * c) := by rw [hc]; ring
  · left
    have hgn : g.norm = π.norm := by rw [← norm_natAbs_cast g, hp', hπ]
    have hgne : g ≠ 0 := (norm_pos_iff g).mp (by rw [hgn, hπ]; exact Nat.cast_pos.mpr hp.pos)
    rcases eq_or_eq_neg_of_dvd_and_norm_eq hgπ hgn hgne with rfl | hneg
    · exact hgx
    · rw [hneg]
      exact neg_dvd.mpr hgx

private lemma exists_split_prime {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hchi : ZMod.χ₈' (p : ZMod 8) = 1) :
    ∃ π : R, π.norm = p ∧ ¬ (π ∣ star π) := by
  have : Fact p.Prime := ⟨hp⟩
  have hleg : legendreSym p (-2) = 1 := by
    rw [legendreSym.at_neg_two hp2, hchi]
  have hsq : IsSquare ((-2 : ℤ) : ZMod p) :=
    (legendreSym.eq_one_iff p (by
      intro h0
      have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd (-2) p).mp h0
      have h2 : p ∣ 2 := Int.ofNat_dvd.mp (by simpa using hd)
      have := Nat.le_of_dvd (by decide) h2
      have := hp.two_le
      omega)).mp hleg
  obtain ⟨r, hr⟩ := hsq
  let t : ℤ := (r.val : ℤ)
  have ht : (p : ℤ) ∣ t ^ 2 + 2 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd (t ^ 2 + 2) p).mp
    have hrt : (t : ZMod p) = r := by simp [t]
    have hr' : r * r = (-2 : ZMod p) := by simpa using hr.symm
    push_cast
    rw [hrt, sq, hr']
    ring
  obtain ⟨π, u, v, hπp, hπt, hbez⟩ := bezout (p : R) ⟨t, 1⟩
  have hπ_dvd : π.norm.natAbs ∣ p ^ 2 := by
    obtain ⟨c, hc⟩ := hπp
    have := congrArg (fun w : R => w.norm.natAbs) hc
    rw [norm_natAbs_mul, norm_natCast, Int.natAbs_pow, Int.natAbs_natCast] at this
    exact ⟨c.norm.natAbs, this⟩
  have hπ_norm : π.norm = p := by
    rw [Nat.dvd_prime_pow hp] at hπ_dvd
    obtain ⟨k, hk2, hkn⟩ := hπ_dvd
    have hk_cases : k = 0 ∨ k = 1 ∨ k = 2 := by omega
    rcases hk_cases with rfl | rfl | rfl
    · exfalso
      have h1 : π.norm = 1 := by rw [← norm_natAbs_cast π, hkn]; simp
      have hdiv : (p : R) ∣ ⟨t, -1⟩ := by
        obtain ⟨c, hc⟩ := ht
        have hmul : (⟨t, 1⟩ : R) * ⟨t, -1⟩ = ((t ^ 2 + 2 : ℤ) : R) := by
          generalize hk : t ^ 2 + 2 = k
          ext
          · simp; rw [← hk]; ring
          · simp
        have hp_dvd_prod : (p : R) ∣ (⟨t, 1⟩ : R) * ⟨t, -1⟩ := by
          rw [hmul, hc]
          exact ⟨(c : R), by push_cast; ring⟩
        obtain ⟨w, hw⟩ := hp_dvd_prod
        rcases (norm_eq_one_iff π).mp h1 with hπ1 | hπ1
        · refine ⟨u * ⟨t, -1⟩ + v * w, ?_⟩
          calc
            (⟨t, -1⟩ : R) = 1 * ⟨t, -1⟩ := (one_mul _).symm
            _ = (u * (p : R) + v * ⟨t, 1⟩) * ⟨t, -1⟩ := by rw [hbez, hπ1]
            _ = (p : R) * (u * ⟨t, -1⟩) + v * (⟨t, 1⟩ * ⟨t, -1⟩) := by ring
            _ = (p : R) * (u * ⟨t, -1⟩ + v * w) := by rw [hw]; ring
        · refine ⟨-(u * ⟨t, -1⟩ + v * w), ?_⟩
          calc
            (⟨t, -1⟩ : R) = -(-1 * ⟨t, -1⟩) := by ring
            _ = -((u * (p : R) + v * ⟨t, 1⟩) * ⟨t, -1⟩) := by rw [hbez, hπ1]
            _ = -((p : R) * (u * ⟨t, -1⟩) + v * (⟨t, 1⟩ * ⟨t, -1⟩)) := by ring
            _ = (p : R) * -(u * ⟨t, -1⟩ + v * w) := by rw [hw]; ring
      obtain ⟨w, hw⟩ := hdiv
      have him := congrArg Zsqrtd.im hw
      simp at him
      have hp1 : (p : ℤ) ∣ ((1 : ℕ) : ℤ) := ⟨-w.im, by push_cast; linarith⟩
      have h1' : p ∣ 1 := Int.ofNat_dvd.mp hp1
      have := Nat.le_of_dvd (by decide) h1'
      have := hp.two_le
      omega
    · rw [← norm_natAbs_cast π, hkn]; simp
    · exfalso
      have hnp : π.norm = (p : R).norm := by
        rw [← norm_natAbs_cast π, hkn, norm_natCast]; simp
      have hπne : π ≠ 0 := (norm_pos_iff π).mp (by
        rw [hnp, norm_natCast]
        exact pow_pos (Nat.cast_pos.mpr hp.pos) 2)
      rcases eq_or_eq_neg_of_dvd_and_norm_eq hπp hnp hπne with hpeq | hpeq
      · rw [← hpeq] at hπt
        obtain ⟨w, hw⟩ := hπt
        have him := congrArg Zsqrtd.im hw
        simp at him
        have hp1 : (p : ℤ) ∣ ((1 : ℕ) : ℤ) := ⟨w.im, by push_cast; linarith⟩
        have h1' : p ∣ 1 := Int.ofNat_dvd.mp hp1
        have := Nat.le_of_dvd (by decide) h1'
        have := hp.two_le
        omega
      · have hpt : (p : R) ∣ ⟨t, 1⟩ := by
          rw [hpeq]
          exact neg_dvd.mpr hπt
        obtain ⟨w, hw⟩ := hpt
        have him := congrArg Zsqrtd.im hw
        simp at him
        have hp1 : (p : ℤ) ∣ ((1 : ℕ) : ℤ) := ⟨w.im, by push_cast; linarith⟩
        have h1' : p ∣ 1 := Int.ofNat_dvd.mp hp1
        have := Nat.le_of_dvd (by decide) h1'
        have := hp.two_le
        omega
  refine ⟨π, hπ_norm, ?_⟩
  intro hdiv
  have hπne : π ≠ 0 := (norm_pos_iff π).mp (by rw [hπ_norm]; exact Nat.cast_pos.mpr hp.pos)
  rcases eq_or_eq_neg_of_dvd_and_norm_eq hdiv (by rw [norm_star]) hπne with h1 | h1
  · have him := congrArg Zsqrtd.im h1
    simp at him
    have him0 : π.im = 0 := by omega
    rw [norm_eq, him0] at hπ_norm
    have hsq : π.re.natAbs * π.re.natAbs = p := by
      have : (π.re.natAbs : ℤ) ^ 2 = p := by simpa [sq] using hπ_norm
      exact_mod_cast (by simpa [sq] using this : (π.re.natAbs * π.re.natAbs : ℤ) = p)
    rcases hp.eq_one_or_self_of_dvd π.re.natAbs ⟨π.re.natAbs, hsq.symm⟩ with h | h <;>
      rw [h] at hsq
    · have := hp.two_le; omega
    · have := hp.two_le; nlinarith
  · have hre := congrArg Zsqrtd.re h1
    simp at hre
    have hre0 : π.re = 0 := by omega
    rw [norm_eq, hre0] at hπ_norm
    have h2 : (2 : ℤ) ∣ (p : ℤ) := ⟨π.im ^ 2, by linarith⟩
    have h2n : 2 ∣ p := Int.ofNat_dvd.mp h2
    rcases hp.eq_one_or_self_of_dvd 2 h2n with h | h
    · omega
    · exact hp2 h.symm

private lemma f_prime_pow_split {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hchi : ZMod.χ₈' (p : ZMod 8) = 1) :
    ∀ e : ℕ, (f (p ^ e) : ℤ) = ∑ d ∈ (p ^ e).divisors, ZMod.χ₈' (d : ZMod 8) := by
  obtain ⟨π, hπn, hπns⟩ := exists_split_prime hp hp2 hchi
  have hπne : π ≠ 0 := (norm_pos_iff π).mp (by rw [hπn]; exact Nat.cast_pos.mpr hp.pos)
  have hsπn : (star π).norm = p := by rw [norm_star, hπn]
  have hsπne : star π ≠ 0 := (norm_pos_iff (star π)).mp (by rw [hsπn]; exact Nat.cast_pos.mpr hp.pos)
  have hpow_dvd : ∀ (k : ℕ), π ∣ (star π) ^ k → k = 0 := by
    intro k
    induction k with
    | zero => intro _; rfl
    | succ m ih =>
      intro hd
      rw [pow_succ] at hd
      rcases prime_dvd_mul_of_norm_prime hp hπn hd with h1 | h2
      · exfalso
        have := ih h1
        subst this
        simp at h1
        have := congrArg (fun w : R => w.norm.natAbs) (Classical.choose_spec h1)
        rw [norm_natAbs_mul, hπn] at this
        have h1' : p ∣ 1 := ⟨(Classical.choose h1).norm.natAbs, by simpa using this⟩
        have := Nat.le_of_dvd (by decide) h1'
        have := hp.two_le
        omega
      · exact (hπns h2).elim
  have hrep : ∀ (e : ℕ) (z : R), z.norm = (p ^ e : ℕ) →
      ∃ j ≤ e, z = π ^ j * star π ^ (e - j) ∨ z = -(π ^ j * star π ^ (e - j)) := by
    intro e
    induction e with
    | zero =>
      intro z hz
      simp only [pow_zero, Nat.cast_one] at hz
      refine ⟨0, le_rfl, ?_⟩
      simpa using (norm_eq_one_iff z).mp hz
    | succ e ih =>
      intro z hz
      have hp_dvd : (p : R) ∣ z * star z := by
        rw [mul_star_self, hz]
        refine ⟨((p ^ e : ℕ) : R), ?_⟩
        push_cast; ring
      have hπ_dvd : π ∣ z * star z :=
        (show π ∣ (p : R) from ⟨star π, by rw [mul_star_self, hπn]; simp⟩).trans hp_dvd
      rcases prime_dvd_mul_of_norm_prime hp hπn hπ_dvd with h1 | h2
      · obtain ⟨w, rfl⟩ := h1
        have hwn : w.norm = (p ^ e : ℕ) := by
          rw [Zsqrtd.norm_mul, hπn] at hz
          have hp0 : (0 : ℤ) < p := Nat.cast_pos.mpr hp.pos
          have : (p : ℤ) * w.norm = (p : ℤ) * (p ^ e : ℕ) := by
            rw [hz]; push_cast; ring
          nlinarith
        obtain ⟨j, hje, hw⟩ := ih w hwn
        refine ⟨j + 1, by omega, ?_⟩
        rw [Nat.succ_sub_succ]
        rcases hw with rfl | rfl
        · left; ring
        · right; ring
      · have hs_dvd : star π ∣ z := by
          obtain ⟨w, hw⟩ := h2
          refine ⟨star w, ?_⟩
          have := congrArg star hw
          simpa [star_mul, mul_comm] using this
        obtain ⟨w, rfl⟩ := hs_dvd
        have hwn : w.norm = (p ^ e : ℕ) := by
          rw [Zsqrtd.norm_mul, hsπn] at hz
          have hp0 : (0 : ℤ) < p := Nat.cast_pos.mpr hp.pos
          have : (p : ℤ) * w.norm = (p : ℤ) * (p ^ e : ℕ) := by
            rw [hz]; push_cast; ring
          nlinarith
        obtain ⟨j, hje, hw⟩ := ih w hwn
        refine ⟨j, by omega, ?_⟩
        rw [show e + 1 - j = (e - j) + 1 by omega]
        rcases hw with rfl | rfl
        · left; ring
        · right; ring
  have hfe : ∀ e : ℕ, f (p ^ e) = e + 1 := by
    intro e
    unfold f
    rw [← Finset.card_range (e + 1)]
    symm
    refine Finset.card_bij (fun j _ => mkCanon (π ^ j * star π ^ (e - j))) ?_ ?_ ?_
    · intro j hj
      rw [mem_range] at hj
      rw [mem_normSet]
      have hne : π ^ j * star π ^ (e - j) ≠ 0 :=
        mul_ne_zero_R (pow_ne_zero_R j hπne) (pow_ne_zero_R (e - j) hsπne)
      refine ⟨canon_mkCanon hne, ?_⟩
      rw [norm_mkCanon, Zsqrtd.norm_mul, norm_pow, norm_pow, hπn, hsπn, ← pow_add]
      rw [show j + (e - j) = e by omega]
      push_cast; rfl
    · intro j1 hj1 j2 hj2 heq
      rw [mem_range] at hj1 hj2
      have hassoc : π ^ j1 * star π ^ (e - j1) = π ^ j2 * star π ^ (e - j2) ∨
          π ^ j1 * star π ^ (e - j1) = -(π ^ j2 * star π ^ (e - j2)) := by
        rcases mkCanon_eq_or_neg (π ^ j1 * star π ^ (e - j1)) with h1 | h1 <;>
          rcases mkCanon_eq_or_neg (π ^ j2 * star π ^ (e - j2)) with h2 | h2 <;>
          rw [h1, h2] at heq
        · left; exact heq
        · right; exact heq
        · right; linear_combination -heq
        · left; linear_combination -heq
      by_contra hne
      wlog hlt : j1 < j2 generalizing j1 j2
      · exact this j2 hj2 j1 hj1 heq.symm (by
          rcases hassoc with h | h
          · exact Or.inl h.symm
          · exact Or.inr (by rw [h, neg_neg])) (Ne.symm hne) (by omega)
      have hcancel : star π ^ (j2 - j1) = π ^ (j2 - j1) ∨ star π ^ (j2 - j1) = -(π ^ (j2 - j1)) := by
        have h1 : π ^ j1 * star π ^ (e - j1) =
            (π ^ j1 * star π ^ (e - j2)) * star π ^ (j2 - j1) := by
          rw [mul_assoc, ← pow_add, show e - j2 + (j2 - j1) = e - j1 by omega]
        have h2 : π ^ j2 * star π ^ (e - j2) =
            (π ^ j1 * star π ^ (e - j2)) * π ^ (j2 - j1) := by
          rw [mul_comm (π ^ j1), mul_assoc, ← pow_add, show j1 + (j2 - j1) = j2 by omega, mul_comm]
        have hnz : π ^ j1 * star π ^ (e - j2) ≠ 0 :=
          mul_ne_zero_R (pow_ne_zero_R _ hπne) (pow_ne_zero_R _ hsπne)
        rcases hassoc with h | h
        · rw [h1, h2] at h
          left; exact mul_left_cancel_R hnz h
        · rw [h1, h2] at h
          have h' : (π ^ j1 * star π ^ (e - j2)) * star π ^ (j2 - j1) =
              (π ^ j1 * star π ^ (e - j2)) * -(π ^ (j2 - j1)) := by linear_combination h
          right; exact mul_left_cancel_R hnz h'
      have hdvd : π ∣ star π ^ (j2 - j1) := by
        have hd1 : π ∣ π ^ (j2 - j1) := dvd_pow_self π (by omega)
        rcases hcancel with h | h
        · rw [h]; exact hd1
        · rw [h]; exact dvd_neg.mpr hd1
      have := hpow_dvd (j2 - j1) hdvd
      omega
    · intro z hz
      rw [mem_normSet] at hz
      obtain ⟨j, hje, hzj⟩ := hrep e z hz.2
      refine ⟨j, mem_range.mpr (by omega), ?_⟩
      have := mkCanon_eq_of_eq_or_neg (by
        rcases hzj with h | h
        · exact Or.inl h.symm
        · exact Or.inr (by rw [h, neg_neg]))
      rw [this]
      simp [mkCanon, hz.1]
  intro e
  rw [hfe e, Nat.divisors_prime_pow hp, Finset.sum_map]
  simp only [Function.Embedding.coeFn_mk, Nat.cast_pow, map_pow, hchi, one_pow,
    Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]

private def chiSum (n : ℕ) : ℤ :=
  ∑ d ∈ n.divisors, ZMod.χ₈' (d : ZMod 8)

private lemma chiSum_mul_coprime {m n : ℕ} (hcop : m.Coprime n) :
    chiSum (m * n) = chiSum m * chiSum n := by
  by_cases hm0 : m = 0
  · subst hm0; simp [chiSum]
  by_cases hn0 : n = 0
  · subst hn0; simp [chiSum]
  unfold chiSum
  rw [Finset.sum_mul_sum, ← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun p _ => p.1 * p.2) ?_ ?_ ?_ ?_
  · intro p hp
    rw [mem_product, Nat.mem_divisors, Nat.mem_divisors] at hp
    rw [Nat.mem_divisors]
    exact ⟨mul_dvd_mul hp.1.1 hp.2.1, mul_ne_zero hm0 hn0⟩
  · intro p1 hp1 p2 hp2 heq
    rw [mem_product, Nat.mem_divisors, Nat.mem_divisors] at hp1 hp2
    have hcop12 : p1.1.Coprime p2.2 := hcop.coprime_dvd_left hp1.1.1 |>.coprime_dvd_right hp2.2.1
    have hcop21 : p2.1.Coprime p1.2 := hcop.coprime_dvd_left hp2.1.1 |>.coprime_dvd_right hp1.2.1
    have h1 : p1.1 ∣ p2.1 := hcop12.dvd_of_dvd_mul_right ⟨p1.2, heq.symm⟩
    have h2 : p2.1 ∣ p1.1 := hcop21.dvd_of_dvd_mul_right ⟨p2.2, heq⟩
    have ha : p1.1 = p2.1 := Nat.dvd_antisymm h1 h2
    have ha_ne : p1.1 ≠ 0 := by
      intro hz; rw [hz] at hp1; exact hm0 (zero_dvd_iff.mp hp1.1.1)
    have hb : p1.2 = p2.2 := Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero ha_ne) (by rwa [← ha] at heq)
    exact Prod.ext ha hb
  · intro d hd
    rw [Nat.mem_divisors] at hd
    let a := d.gcd m
    let b := d.gcd n
    have hab_cop : a.Coprime b :=
      hcop.coprime_dvd_left (Nat.gcd_dvd_right d m) |>.coprime_dvd_right (Nat.gcd_dvd_right d n)
    have hab_dvd : a * b ∣ d :=
      hab_cop.mul_dvd_of_dvd_of_dvd (Nat.gcd_dvd_left d m) (Nat.gcd_dvd_left d n)
    have hd_dvd : d ∣ a * b := by
      have hda : (a : ℤ) = (d : ℤ) * Nat.gcdA d m + (m : ℤ) * Nat.gcdB d m :=
        Nat.gcd_eq_gcd_ab d m
      have hdb : (b : ℤ) = (d : ℤ) * Nat.gcdA d n + (n : ℤ) * Nat.gcdB d n :=
        Nat.gcd_eq_gcd_ab d n
      obtain ⟨c, hc⟩ := hd.1
      have hdZ : (d : ℤ) ∣ (a : ℤ) * (b : ℤ) := by
        refine ⟨(d : ℤ) * Nat.gcdA d m * Nat.gcdA d n +
            (n : ℤ) * Nat.gcdA d m * Nat.gcdB d n +
            (m : ℤ) * Nat.gcdB d m * Nat.gcdA d n +
            (c : ℤ) * Nat.gcdB d m * Nat.gcdB d n, ?_⟩
        have hcZ : (m : ℤ) * (n : ℤ) = (d : ℤ) * (c : ℤ) := by exact_mod_cast hc
        rw [hda, hdb]
        linear_combination Nat.gcdB d m * Nat.gcdB d n * hcZ
      exact Int.ofNat_dvd.mp (by simpa [Nat.cast_mul] using hdZ)
    refine ⟨(a, b), mem_product.mpr ⟨Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_right d m, hm0⟩,
        Nat.mem_divisors.mpr ⟨Nat.gcd_dvd_right d n, hn0⟩⟩, Nat.dvd_antisymm hab_dvd hd_dvd⟩
  · intro p _
    rw [Nat.cast_mul, map_mul]

private lemma f_eq_chiSum_of_odd : ∀ n : ℕ, Odd n → (f n : ℤ) = chiSum n := by
  intro n
  induction n using Nat.recOnPosPrimePosCoprime with
  | zero => intro h; exact absurd h (by decide)
  | one =>
    intro _
    simp [f_one, chiSum]
  | prime_pow p e hp he =>
    intro hodd
    have hp2 : p ≠ 2 := by
      rintro rfl
      have : Even (2 ^ e) := even_iff_two_dvd.mpr (dvd_pow_self 2 he.ne')
      exact (Nat.not_even_iff_odd.mpr hodd) this
    have hp_odd : p % 2 = 1 := Nat.Prime.eq_two_or_odd hp |>.resolve_left hp2
    have hval := ZMod.χ₈'_nat_eq_if_mod_eight p
    rw [if_neg (by omega : p % 2 ≠ 0)] at hval
    by_cases h13 : p % 8 = 1 ∨ p % 8 = 3
    · rw [if_pos h13] at hval
      exact f_prime_pow_split hp hp2 hval e
    · rw [if_neg h13] at hval
      exact f_prime_pow_inert hp hp2 hval e
  | coprime a b ha hb hcop iha ihb =>
    intro hodd
    obtain ⟨ha_odd, hb_odd⟩ := Nat.odd_mul.mp hodd
    rw [f_mul_coprime (by omega) (by omega) hcop, Nat.cast_mul,
      iha ha_odd, ihb hb_odd, chiSum_mul_coprime hcop]

private lemma odd_and_even_of_norm_eq {m : ℕ} {a b : ℤ} (h : a ^ 2 + 2 * b ^ 2 = 8 * m + 1) :
    a % 2 = 1 ∧ b % 2 = 0 := by
  have ha : a % 2 = 1 := by
    by_contra h0
    have ha2 : a % 2 = 0 := by omega
    obtain ⟨k, rfl⟩ : ∃ k, a = 2 * k := ⟨a / 2, by omega⟩
    have : (2 * k) ^ 2 + 2 * b ^ 2 = 2 * (2 * k ^ 2 + b ^ 2) := by ring
    omega
  obtain ⟨k, rfl⟩ : ∃ k, a = 2 * k + 1 := ⟨a / 2, by omega⟩
  have hb : b % 2 = 0 := by
    by_contra h1
    have hb2 : b % 2 = 1 := by omega
    obtain ⟨l, rfl⟩ : ∃ l, b = 2 * l + 1 := ⟨b / 2, by omega⟩
    have : (2 * k + 1) ^ 2 + 2 * (2 * l + 1) ^ 2 =
        4 * (k ^ 2 + k + 2 * l ^ 2 + 2 * l) + 3 := by ring
    omega
  exact ⟨by omega, hb⟩

private lemma two_mul_tri (z : ℕ) : 2 * Nat.triangular z = z * (z + 1) := by
  unfold Nat.triangular
  have hd : 2 ∣ z * (z + 1) := Nat.even_mul_succ_self z |>.two_dvd
  exact Nat.mul_div_cancel' hd

private lemma square_8m1_iff (m : ℕ) :
    IsSquare (8 * m + 1) ↔ ∃ z ∈ range (m + 1), Nat.triangular z = m := by
  constructor
  · rintro ⟨u, hu⟩
    have hu_odd : u % 2 = 1 := by
      by_contra h
      have hu2 : u % 2 = 0 := by omega
      obtain ⟨k, rfl⟩ : ∃ k, u = 2 * k := ⟨u / 2, by omega⟩
      have : (2 * k) * (2 * k) = 2 * (2 * k ^ 2) := by ring
      omega
    let z := u / 2
    have hu_eq : u = 2 * z + 1 := by omega
    have htri : Nat.triangular z = m := by
      have h2 := two_mul_tri z
      nlinarith
    have hz_le : z ≤ m := by
      have h2 := two_mul_tri z
      nlinarith
    exact ⟨z, mem_range.mpr (by omega), htri⟩
  · rintro ⟨z, _, hz⟩
    refine ⟨2 * z + 1, ?_⟩
    have h2 := two_mul_tri z
    nlinarith

private lemma square_m_iff (m : ℕ) :
    IsSquare m ↔ ∃ y ∈ range (m + 1), y ^ 2 = m := by
  constructor
  · rintro ⟨y, rfl⟩
    refine ⟨y, mem_range.mpr ?_, by ring⟩
    have : y ≤ y * y := Nat.le_mul_self y
    omega
  · rintro ⟨y, _, hy⟩
    exact ⟨y, by rw [← sq]; exact hy.symm⟩

private lemma card_S0_eq_N0 (m : ℕ) :
    ((((range (m + 1)) ×ˢ (range (m + 1))).filter
        (fun p => p.1 ^ 2 + Nat.triangular p.2 = m)).filter (fun p => p.1 = 0)).card =
      ((normSet (8 * m + 1)).filter (fun z => z.im = 0)).card := by
  refine Finset.card_bij (fun p _ => (⟨2 * (p.2 : ℤ) + 1, 0⟩ : R)) ?_ ?_ ?_
  · intro p hp
    simp only [mem_filter, mem_product, mem_range, mem_normSet] at hp ⊢
    obtain ⟨⟨_, heq⟩, hp0⟩ := hp
    have h2 := two_mul_tri p.2
    refine ⟨⟨Or.inl (by simp only; omega), ?_⟩, trivial⟩
    rw [norm_eq]; simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero, add_zero]
    have : (2 * p.2 + 1) ^ 2 = 8 * m + 1 := by nlinarith
    exact_mod_cast this
  · intro p1 hp1 p2 hp2 h
    simp only [mem_filter] at hp1 hp2
    have hre := congrArg Zsqrtd.re h
    simp only at hre
    exact Prod.ext (by omega) (by omega)
  · intro z hz
    simp only [mem_filter, mem_normSet] at hz
    obtain ⟨⟨hc, hn⟩, him0⟩ := hz
    have hodd := (odd_and_even_of_norm_eq (by rw [← norm_eq]; exact_mod_cast hn)).1
    have hre : 0 < z.re := by
      unfold Canon at hc
      rcases hc with h | ⟨h, _⟩
      · exact h
      · omega
    let znat := (z.re.toNat) / 2
    have hreq : z.re = 2 * (znat : ℤ) + 1 := by omega
    have htri : Nat.triangular znat = m := by
      rw [norm_eq, him0, hreq] at hn
      have h2 := two_mul_tri znat
      have hsq : (2 * znat + 1) ^ 2 = 8 * m + 1 := by
        have hsqZ : ((2 * znat + 1 : ℕ) : ℤ) ^ 2 = ((8 * m + 1 : ℕ) : ℤ) := by
          push_cast at hn ⊢; linarith
        exact_mod_cast hsqZ
      nlinarith
    have hzle : znat ≤ m := by
      have h2 := two_mul_tri znat
      nlinarith
    refine ⟨(0, znat), ?_, ?_⟩
    · simp only [mem_filter, mem_product, mem_range]
      exact ⟨⟨⟨by omega, by omega⟩, by simpa using htri⟩, trivial⟩
    · ext
      · simpa using hreq.symm
      · simpa using him0.symm

private lemma card_Sp_eq_Npos (m : ℕ) :
    ((((range (m + 1)) ×ˢ (range (m + 1))).filter
        (fun p => p.1 ^ 2 + Nat.triangular p.2 = m)).filter (fun p => p.1 ≠ 0)).card =
      ((normSet (8 * m + 1)).filter (fun z => 0 < z.im)).card := by
  refine Finset.card_bij (fun p _ => (⟨2 * (p.2 : ℤ) + 1, 2 * (p.1 : ℤ)⟩ : R)) ?_ ?_ ?_
  · intro p hp
    simp only [mem_filter, mem_product, mem_range, mem_normSet] at hp ⊢
    obtain ⟨⟨_, heq⟩, hp0⟩ := hp
    have h2 := two_mul_tri p.2
    refine ⟨⟨Or.inl (by dsimp only; omega), ?_⟩, by omega⟩
    rw [norm_eq]; simp only
    have : (2 * p.2 + 1) ^ 2 + 2 * (2 * p.1) ^ 2 = 8 * m + 1 := by nlinarith
    exact_mod_cast this
  · intro p1 _ p2 _ h
    have hre := congrArg Zsqrtd.re h
    have him := congrArg Zsqrtd.im h
    simp only at hre him
    exact Prod.ext (by omega) (by omega)
  · intro z hz
    simp only [mem_filter, mem_normSet] at hz
    obtain ⟨⟨hc, hn⟩, him⟩ := hz
    have hpar := odd_and_even_of_norm_eq (by rw [← norm_eq]; exact_mod_cast hn)
    have hre : 0 < z.re := by
      unfold Canon at hc
      rcases hc with h | ⟨h, _⟩
      · exact h
      · omega
    let znat := (z.re.toNat) / 2
    let ynat := (z.im.toNat) / 2
    have hreq : z.re = 2 * (znat : ℤ) + 1 := by omega
    have himeq : z.im = 2 * (ynat : ℤ) := by omega
    have heq : ynat ^ 2 + Nat.triangular znat = m := by
      rw [norm_eq, hreq, himeq] at hn
      have h2 := two_mul_tri znat
      have hsq : (2 * znat + 1) ^ 2 + 2 * (2 * ynat) ^ 2 = 8 * m + 1 := by
        have hsqZ : ((2 * znat + 1 : ℕ) : ℤ) ^ 2 + 2 * ((2 * ynat : ℕ) : ℤ) ^ 2 =
            ((8 * m + 1 : ℕ) : ℤ) := by push_cast at hn ⊢; linarith
        exact_mod_cast hsqZ
      nlinarith
    have hyle : ynat ≤ m := by
      have : ynat ≤ ynat ^ 2 := Nat.le_self_pow (by decide) _
      omega
    have hzle : znat ≤ m := by
      have h2 := two_mul_tri znat
      nlinarith
    refine ⟨(ynat, znat), ?_, ?_⟩
    · simp only [mem_filter, mem_product, mem_range]
      exact ⟨⟨⟨by omega, by omega⟩, heq⟩, by omega⟩
    · ext
      · simpa using hreq.symm
      · simpa using himeq.symm

private lemma normSet_8m1_count (m : ℕ) :
    (2 : ℤ) * ((∑ y ∈ range (m + 1), ∑ z ∈ range (m + 1),
        if y ^ 2 + Nat.triangular z = m then 1 else 0 : ℕ) : ℤ) =
      (f (8 * m + 1) : ℤ) + (if IsSquare (8 * m + 1) then 1 else 0) := by
  let S := ((range (m + 1)) ×ˢ (range (m + 1))).filter (fun p => p.1 ^ 2 + Nat.triangular p.2 = m)
  have hS : (∑ y ∈ range (m + 1), ∑ z ∈ range (m + 1),
      if y ^ 2 + Nat.triangular z = m then 1 else 0) = S.card := by
    rw [Finset.card_filter, Finset.sum_product]
  rw [hS]
  let S0 := S.filter (fun p => p.1 = 0)
  let Sp := S.filter (fun p => p.1 ≠ 0)
  have hSsplit : S.card = S0.card + Sp.card :=
    (Finset.card_filter_add_card_filter_not (s := S) (fun p => p.1 = 0)).symm
  have hS0 : (S0.card : ℤ) = if IsSquare (8 * m + 1) then 1 else 0 := by
    by_cases hsq : IsSquare (8 * m + 1)
    · rw [if_pos hsq]
      obtain ⟨z0, hz0r, hz0t⟩ := (square_8m1_iff m).mp hsq
      have huniq : S0 = {(0, z0)} := by
        ext p
        simp only [S0, S, mem_filter, mem_product, mem_range, mem_singleton]
        constructor
        · rintro ⟨⟨⟨_, _⟩, heq⟩, hp0⟩
          have h2a := two_mul_tri p.2
          have h2b := two_mul_tri z0
          have hz_eq : p.2 = z0 := by nlinarith
          exact Prod.ext hp0 hz_eq
        · rintro rfl
          exact ⟨⟨⟨by omega, by exact mem_range.mp hz0r⟩, by simpa using hz0t⟩, rfl⟩
      simp [huniq]
    · rw [if_neg hsq]
      have hemp : S0 = ∅ := by
        rw [Finset.eq_empty_iff_forall_notMem]
        intro p hp
        simp only [S0, S, mem_filter, mem_product] at hp
        apply hsq
        rw [square_8m1_iff]
        exact ⟨p.2, hp.1.1.2, by simpa [hp.2] using hp.1.2⟩
      simp [hemp]
  let N0 := (normSet (8 * m + 1)).filter (fun z => z.im = 0)
  let Npos := (normSet (8 * m + 1)).filter (fun z => 0 < z.im)
  let Nneg := (normSet (8 * m + 1)).filter (fun z => z.im < 0)
  have hNsplit : f (8 * m + 1) = N0.card + Npos.card + Nneg.card := by
    unfold f
    have h1 : (normSet (8 * m + 1)).card =
        N0.card + ((normSet (8 * m + 1)).filter (fun z => z.im ≠ 0)).card :=
      (Finset.card_filter_add_card_filter_not (s := normSet (8 * m + 1)) (fun z => z.im = 0)).symm
    have h2 : ((normSet (8 * m + 1)).filter (fun z => z.im ≠ 0)).card =
        Npos.card + Nneg.card := by
      have hdis : Disjoint Npos Nneg := by
        rw [Finset.disjoint_left]
        intro z hz1 hz2
        have h1' := (mem_filter.mp hz1).2
        have h2' := (mem_filter.mp hz2).2
        omega
      rw [← Finset.card_union_of_disjoint hdis]
      congr 1
      ext z
      simp only [Npos, Nneg, mem_union, mem_filter]
      constructor
      · rintro ⟨hz, hne⟩
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · right; exact ⟨hz, hlt⟩
        · left; exact ⟨hz, hgt⟩
      · rintro (⟨hz, hgt⟩ | ⟨hz, hlt⟩)
        · exact ⟨hz, by omega⟩
        · exact ⟨hz, by omega⟩
    omega
  have hpos_neg : Npos.card = Nneg.card := by
    refine Finset.card_bij (fun z _ => star z) ?_ ?_ ?_
    · intro z hz
      simp only [Npos, Nneg, mem_filter, mem_normSet] at hz ⊢
      obtain ⟨⟨hc, hn⟩, him⟩ := hz
      have hodd := (odd_and_even_of_norm_eq (by rw [← norm_eq]; exact_mod_cast hn)).1
      have hre : 0 < z.re := by
        unfold Canon at hc
        rcases hc with h | ⟨h, _⟩
        · exact h
        · omega
      refine ⟨⟨Or.inl (by simpa using hre), by rw [norm_star]; exact hn⟩, by simp; omega⟩
    · intro z1 _ z2 _ h
      exact star_injective h
    · intro z hz
      simp only [Npos, Nneg, mem_filter, mem_normSet] at hz ⊢
      obtain ⟨⟨hc, hn⟩, him⟩ := hz
      have hodd := (odd_and_even_of_norm_eq (by rw [← norm_eq]; exact_mod_cast hn)).1
      have hre : 0 < z.re := by
        unfold Canon at hc
        rcases hc with h | ⟨h, _⟩
        · exact h
        · omega
      exact ⟨star z, ⟨⟨Or.inl (by simpa using hre), by rw [norm_star]; exact hn⟩, by simp; omega⟩,
        star_star z⟩
  have hS0N0 : S0.card = N0.card := card_S0_eq_N0 m
  have hSpNpos : Sp.card = Npos.card := card_Sp_eq_Npos m
  omega

theorem h1_proof : OMA.R_OeisA262813_conjecture_2_R2.H1 := by
  intro m
  have hodd : Odd (8 * m + 1) := ⟨4 * m, by ring⟩
  have hf := f_eq_chiSum_of_odd (8 * m + 1) hodd
  have hcnt := normSet_8m1_count m
  have hsplit : (∑ y ∈ range (m + 1), ∑ z ∈ range (m + 1),
        if y ^ 2 + Nat.triangular z = m then 1 else 0) =
      (∑ y ∈ range (m + 1), if y ^ 2 = m then 1 else 0) +
      (∑ y ∈ range (m + 1), ∑ z ∈ Ico 1 (m + 1),
        if y ^ 2 + Nat.triangular z = m then 1 else 0) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro y _
    have hr : range (m + 1) = insert 0 (Ico 1 (m + 1)) := by
      ext z
      simp only [mem_range, mem_insert, mem_Ico]
      omega
    rw [hr, Finset.sum_insert (by simp)]
    simp [Nat.triangular]
  have hsq_m : ((∑ y ∈ range (m + 1), if y ^ 2 = m then 1 else 0 : ℕ) : ℤ) =
      if IsSquare m then 1 else 0 := by
    by_cases hsq : IsSquare m
    · rw [if_pos hsq]
      obtain ⟨y0, hy0r, hy0sq⟩ := (square_m_iff m).mp hsq
      have h1 : (∑ y ∈ range (m + 1), if y ^ 2 = m then 1 else 0) = 1 := by
        rw [Finset.sum_eq_single y0]
        · rw [if_pos hy0sq]
        · intro y _ hne
          rw [if_neg]
          intro heq
          apply hne
          nlinarith
        · intro hnot
          exact (hnot hy0r).elim
      exact_mod_cast h1
    · rw [if_neg hsq]
      have h0 : (∑ y ∈ range (m + 1), if y ^ 2 = m then 1 else 0) = 0 := by
        apply Finset.sum_eq_zero
        intro y hy
        rw [if_neg]
        intro heq
        exact hsq ((square_m_iff m).mpr ⟨y, hy, heq⟩)
      exact_mod_cast h0
  rw [hsplit, Nat.cast_add, mul_add, hsq_m, hf] at hcnt
  unfold chiSum at hcnt
  linarith

end Proof_OeisA262813_H1

theorem OMA.solution : OMA.R_OeisA262813_conjecture_2_R2.H1 :=
  Proof_OeisA262813_H1.h1_proof
