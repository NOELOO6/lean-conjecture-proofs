import Mathlib.NumberTheory.Bernoulli
import Mathlib.NumberTheory.Padics.PadicNumbers
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution
import Mathlib.RingTheory.LocalRing.ResidueField.Basic
import Mathlib.Tactic

/-!
Adapted from RoaringRagnar's Lean proof of the square-power factorial denominator formula
in LeftToSolve PR #91381 at revision ee47bc1f1c2544a736967c855269aa102d1bd958.
The proof credits the family argument in PR #89825. Apache License 2.0, copyright 2026
Guillaume Baud and the Left to Solve contributors. This edition divides the prerequisite
into modules and retains the lemmas needed for the prime-row corollaries.
-/

/-!
The square-power generalized factorial of Shevelev and Moses.
The Newton expansion gives a pole bound for each partition, and the
extremal coefficient in the residue field makes the bound exact.
-/
open Finset PowerSeries
open scoped PowerSeries

namespace SquareFactorial

noncomputable def geom (c : ℚ) : ℚ⟦X⟧ := PowerSeries.mk (fun n => c^n)

lemma geom_mul (c : ℚ) : geom c * (1 - C c * X) = 1 := by
  ext n
  rw [mul_sub, mul_one, ← mul_assoc]
  cases n with
  | zero => simp [geom]
  | succ j => simp [coeff_succ_mul_X, geom, pow_succ]

lemma geom_deriv (c : ℚ) : derivative ℚ (geom c) = C c * geom c * geom c := by
  have h := congrArg (derivative ℚ) (geom_mul c)
  simp [Derivation.leibniz, smul_eq_mul] at h
  calc
    derivative ℚ (geom c) = (derivative ℚ (geom c) * (1 - C c * X)) * geom c := by
      rw [mul_assoc, mul_comm (1 - C c * X), geom_mul, mul_one]
    _ = _ := by linear_combination geom c * h

noncomputable def values (Q : ℕ → Polynomial ℚ) (k : ℕ) : ℚ⟦X⟧ :=
  PowerSeries.mk fun n => (Q n).eval k

noncomputable def moments (k : ℕ) : ℚ⟦X⟧ :=
  PowerSeries.mk fun n => ∑ i ∈ Icc 1 k, ((i : ℚ)^2)^(n+1)

lemma values_step (Q : ℕ → Polynomial ℚ) (h0 : Q 0 = 1)
    (hQ : ∀ n k : ℕ, (Q (n+1)).eval (k : ℚ) =
      ∑ i ∈ Icc 1 k, (i : ℚ)^2 * (Q n).eval (i : ℚ)) (k : ℕ) :
    values Q (k+1) = values Q k * geom (((k+1 : ℕ) : ℚ)^2) := by
  let c : ℚ := ((k+1 : ℕ) : ℚ)^2
  have h : values Q (k+1) * (1 - C c * X) = values Q k := by
    ext n
    rw [mul_sub, mul_one, ← mul_assoc]
    cases n with
    | zero => simp [values, h0]
    | succ j =>
      simp only [map_sub, coeff_succ_mul_X, coeff_mul_C, values, coeff_mk]
      rw [hQ, hQ, sum_Icc_succ_top (by omega : 1 ≤ k+1)]
      dsimp [c]; ring
  change _ = _ * geom c
  rw [← h, mul_assoc, mul_comm (1 - C c * X), geom_mul, mul_one]

lemma moments_step (k : ℕ) :
    moments (k+1) = moments k + C (((k+1 : ℕ) : ℚ)^2) * geom (((k+1 : ℕ) : ℚ)^2) := by
  ext n
  simp only [map_add, coeff_C_mul, moments, geom, coeff_mk]
  rw [sum_Icc_succ_top (by omega : 1 ≤ k+1), pow_succ]; ring

theorem newton_series (Q : ℕ → Polynomial ℚ) (h0 : Q 0 = 1)
    (hQ : ∀ n k : ℕ, (Q (n+1)).eval (k : ℚ) =
      ∑ i ∈ Icc 1 k, (i : ℚ)^2 * (Q n).eval (i : ℚ)) (k : ℕ) :
    derivative ℚ (values Q k) = values Q k * moments k := by
  induction k with
  | zero =>
    have h : values Q 0 = 1 := by
      ext n
      cases n with
      | zero => simp [values, h0]
      | succ j => simpa [values] using hQ j 0
    have hm : moments 0 = 0 := by ext; simp [moments]
    rw [h, hm, mul_zero, derivative_one]
  | succ k ih =>
    rw [values_step Q h0 hQ, moments_step, Derivation.leibniz, ih, geom_deriv]
    simp only [smul_eq_mul]
    ring

noncomputable def powerSum (e : ℕ) : Polynomial ℚ :=
  ∑ i ∈ range (e+1), Polynomial.C (bernoulli' i * (e+1).choose i / (e+1)) *
    Polynomial.X^(e+1-i)

lemma eval_powerSum (k e : ℕ) : (powerSum e).eval (k : ℚ) = ∑ i ∈ Icc 1 k, (i : ℚ)^e := by
  have hset : Icc 1 k = Ico 1 (k+1) := by ext i; simp
  rw [hset, sum_Ico_pow]
  simp only [powerSum, Polynomial.eval_finsetSum, Polynomial.eval_mul,
    Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
  apply sum_congr rfl; intro i hi; ring

theorem newton_poly (Q : ℕ → Polynomial ℚ) (h0 : Q 0 = 1)
    (hQ : ∀ n k : ℕ, (Q (n+1)).eval (k : ℚ) =
      ∑ i ∈ Icc 1 k, (i : ℚ)^2 * (Q n).eval (i : ℚ)) (n : ℕ) :
    Q (n+1) * Polynomial.C (n+1 : ℚ) =
      ∑ ab ∈ antidiagonal n, Q ab.1 * powerSum (2*(ab.2+1)) := by
  apply Polynomial.eq_of_infinite_eval_eq
  apply (Set.infinite_range_of_injective (Nat.cast_injective (R := ℚ))).mono
  rintro _ ⟨k, rfl⟩
  have h := congrArg (PowerSeries.coeff n) (newton_series Q h0 hQ k)
  rw [coeff_derivative, coeff_mul] at h
  simp only [Set.mem_ofPred_eq, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_finsetSum, eval_powerSum]
  simpa only [values, moments, coeff_mk, ← pow_mul] using h

/-- The denominator of each Bernoulli number contains any fixed prime at most once. -/
lemma integral_prime_bernoulli (p : ℕ) [Fact p.Prime] (j : ℕ) :
    (p : ℚ) * bernoulli' j ∈ (Rat.padicValuation p).integer := by
  let A := (Rat.padicValuation p).integer
  change _ ∈ A
  rcases Nat.even_or_odd j with ⟨k,hk⟩ | hodd
  · rw [show j = 2*k by omega, bernoulli'_eq_bernoulli]
    simp only [pow_mul, neg_one_sq, one_pow, one_mul]
    obtain ⟨z,hz⟩ := Bernoulli.vonStaudt_clausen k
    set I := (range (2*k+2)).filter (fun q => q.Prime ∧ (q-1) ∣ 2*k) with hI
    have he : bernoulli (2*k) = (z : ℚ) - ∑ q ∈ I, (1 : ℚ) / q := by
      rw [eq_sub_iff_add_eq]; exact hz.symm
    rw [he, mul_sub, mul_sum]
    apply A.sub_mem (A.mul_mem (natCast_mem A _) (intCast_mem A _))
    apply A.sum_mem; intro q hq
    have hp : p.Prime := Fact.out
    have hqp := (Finset.mem_filter.mp hq).2.1
    by_cases h : p = q
    · subst q
      have hne : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
      simp [hne]
    · apply A.mul_mem (natCast_mem A _)
      apply Rat.padicValuation_le_one_iff.mpr
      rw [one_div, Rat.inv_natCast_den, if_neg hqp.ne_zero]
      exact fun hd => h ((Nat.prime_dvd_prime_iff_eq hp hqp).mp hd)
  · by_cases h1 : j = 1
    · subst j; rw [bernoulli'_one]
      by_cases h : p = 2
      · subst p; norm_num
      · apply A.mul_mem (natCast_mem A _)
        apply Rat.padicValuation_le_one_iff.mpr
        norm_num
        exact fun hd => h ((Nat.prime_dvd_prime_iff_eq Fact.out Nat.prime_two).mp hd)
    · rw [bernoulli'_eq_zero_of_odd hodd (by rcases hodd with ⟨k,hk⟩; omega), mul_zero]
      exact A.zero_mem

noncomputable def localPolys (p : ℕ) [Fact p.Prime] : Subring (Polynomial ℚ) :=
  (Polynomial.mapRingHom (Rat.padicValuation p).integer.subtype).range

lemma constant_local (p : ℕ) [Fact p.Prime] (a : ℚ)
    (ha : a ∈ (Rat.padicValuation p).integer) : Polynomial.C a ∈ localPolys p :=
  ⟨Polynomial.C ⟨a,ha⟩, by simp⟩

lemma x_local (p : ℕ) [Fact p.Prime] : Polynomial.X ∈ localPolys p :=
  ⟨Polynomial.X, by simp⟩

lemma local_coeff (p : ℕ) [Fact p.Prime] {P : Polynomial ℚ} (hP : P ∈ localPolys p) (i : ℕ) :
    P.coeff i ∈ (Rat.padicValuation p).integer := by
  obtain ⟨P, rfl⟩ := hP
  simp

noncomputable def coeffDen (P : Polynomial ℚ) : ℕ :=
  (Finset.range (P.natDegree+1)).lcm (fun j => (P.coeff j).den)

lemma coeffDen_ne_zero (P : Polynomial ℚ) : coeffDen P ≠ 0 :=
  Finset.lcm_ne_zero_iff.mpr (fun _ _ => Rat.den_nz _)

lemma coeffDen_bound (p : ℕ) [Fact p.Prime] (P : Polynomial ℚ) (D : ℕ) (hD : D ≠ 0)
    (hP : Polynomial.C (D : ℚ) * P ∈ localPolys p) :
    (coeffDen P).factorization p ≤ D.factorization p := by
  rw [coeffDen, Finset.factorization_lcm (fun _ _ => Rat.den_nz _)]
  apply Finset.sup_le; intro i hi
  have hlocal := local_coeff p hP i
  rw [Polynomial.coeff_C_mul] at hlocal
  let c := P.coeff i
  have hunit : ¬ p ∣ ((D : ℚ) * c).den := Rat.padicValuation_le_one_iff.mp hlocal
  have hDq : (D : ℚ) ≠ 0 := by exact_mod_cast hD
  have he : ((D : ℚ) * c) * (D : ℚ)⁻¹ = c := by field_simp
  have hd := Rat.mul_den_dvd ((D : ℚ) * c) (D : ℚ)⁻¹
  rw [he, Rat.inv_natCast_den, if_neg hD] at hd
  have hf := (Nat.factorization_le_iff_dvd (Rat.den_nz c) (Nat.mul_ne_zero (Rat.den_nz _) hD)).mpr hd p
  simpa [Nat.factorization_mul (Rat.den_nz _) hD, Nat.factorization_eq_zero_of_not_dvd hunit] using hf

lemma inv_local (p q : ℕ) [Fact p.Prime] (hq : ¬p ∣ q) :
    (q : ℚ)⁻¹ ∈ (Rat.padicValuation p).integer := by
  apply Rat.padicValuation_le_one_iff.mpr
  have h0 : q ≠ 0 := by rintro rfl; simp at hq
  rwa [Rat.inv_natCast_den, if_neg h0]

lemma good_bernoulli (p i : ℕ) [Fact p.Prime] (hp : 3 ≤ p) (hi : ¬(p-1) ∣ i) :
    bernoulli' i ∈ (Rat.padicValuation p).integer := by
  let A := (Rat.padicValuation p).integer
  change _ ∈ A
  rcases Nat.even_or_odd i with ⟨k,hk⟩ | ho
  · have hik : i = 2*k := by omega
    rw [hik] at hi ⊢
    rw [bernoulli'_eq_bernoulli]
    simp only [pow_mul, neg_one_sq, one_pow, one_mul]
    obtain ⟨z,hz⟩ := Bernoulli.vonStaudt_clausen k
    set I := (range (2*k+2)).filter (fun q => q.Prime ∧ (q-1) ∣ 2*k)
    have he : bernoulli (2*k) = (z : ℚ) - ∑ q ∈ I, (1 : ℚ) / q := by
      rw [eq_sub_iff_add_eq]; exact hz.symm
    rw [he]
    apply A.sub_mem (intCast_mem A _); apply A.sum_mem; intro q hq
    rcases (Finset.mem_filter.mp hq).2 with ⟨hq',hq''⟩
    rw [one_div]
    apply inv_local
    intro hd
    have h := (Nat.prime_dvd_prime_iff_eq Fact.out hq').mp hd
    exact hi (h ▸ hq'')
  · by_cases h : i = 1
    · subst i; rw [bernoulli'_one, one_div]
      exact inv_local p 2 (Nat.not_dvd_of_pos_of_lt (by decide) (by omega))
    · rw [bernoulli'_eq_zero_of_odd ho (by rcases ho with ⟨a,ha⟩; omega)]
      exact A.zero_mem

lemma clear_small_divisor (p u n : ℕ) [Fact p.Prime] (hn : 0<n) (hsize : n<p^(u+1)) :
    ((p : ℚ)^u / n) ∈ (Rat.padicValuation p).integer := by
  have hp : p.Prime := Fact.out
  obtain ⟨e,m,hpm,he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn.ne' p hp.ne_one
  have hmp : 0 < m := by apply Nat.pos_of_ne_zero; rintro rfl; exact hpm (dvd_zero p)
  have heu : e≤u := by
    have hle : p^e ≤ n := he ▸ Nat.le_mul_of_pos_right _ hmp
    have := (pow_lt_pow_iff_right₀ hp.one_lt).mp (lt_of_le_of_lt hle hsize)
    omega
  obtain ⟨v,rfl⟩ := Nat.exists_eq_add_of_le heu
  have hpq : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have hmq : (m : ℚ) ≠ 0 := by exact_mod_cast hmp.ne'
  have hrewrite : ((p : ℚ)^(e+v)/n) = p^v * (m : ℚ)⁻¹ := by
    rw [he, Nat.cast_mul, Nat.cast_pow, pow_add]; field_simp
  rw [hrewrite]
  exact Subring.mul_mem _ (Subring.pow_mem _ (natCast_mem _ p) _) (inv_local p m hpm)

noncomputable def scaledBlock (p k j : ℕ) : Polynomial ℚ :=
  Polynomial.C ((p : ℚ)^k / j) * powerSum (2*j)

lemma scaled_block_of_terms (p k j : ℕ) [Fact p.Prime]
    (h : ∀ i < 2*j+1, (p : ℚ)^k / (j * (2*j+1)) *
      (bernoulli' i * (↑((2*j+1).choose i) : ℚ)) ∈ (Rat.padicValuation p).integer) :
    scaledBlock p k j ∈ localPolys p := by
  rw [scaledBlock, powerSum, Finset.mul_sum]
  apply (localPolys p).sum_mem; intro i hi
  rw [← mul_assoc, ← map_mul]
  apply (localPolys p).mul_mem _ ((localPolys p).pow_mem (x_local p) _)
  apply constant_local
  convert h i (Finset.mem_range.mp hi) using 1
  push_cast; simp only [div_eq_mul_inv, mul_inv_rev]; ring

lemma crude_block (p k j : ℕ) [Fact p.Prime] (hj : 0<j)
    (hb : (p : ℚ)^k / (j * (2*j+1)) ∈ (Rat.padicValuation p).integer) :
    scaledBlock p (k+1) j ∈ localPolys p := by
  apply scaled_block_of_terms; intro i hi
  have h := Subring.mul_mem _ (Subring.mul_mem _ hb (integral_prime_bernoulli p i))
    (natCast_mem (Rat.padicValuation p).integer ((2*j+1).choose i))
  convert h using 1; rw [pow_succ]; ring

lemma bernoulli_mul_choose (p N i : ℕ) [Fact p.Prime] (hp : 3≤p)
    (hbad : i ≠ 0 → (p-1) ∣ i → p ∣ N.choose i) :
    bernoulli' i * (N.choose i : ℚ) ∈ (Rat.padicValuation p).integer := by
  by_cases h0 : i=0
  · subst i; simp [bernoulli'_zero]
  by_cases h : (p-1) ∣ i
  · obtain ⟨t,ht⟩ := hbad h0 h
    rw [ht,Nat.cast_mul,←mul_assoc,mul_comm (bernoulli' _)]
    exact Subring.mul_mem _ (integral_prime_bernoulli p i) (natCast_mem _ _)
  · exact Subring.mul_mem _ (good_bernoulli p i hp h) (natCast_mem _ _)

lemma block_of_small_factors (p k j : ℕ) [Fact p.Prime] (hj : 0<j)
    (hjlt : j<p^(k+1)) (hNlt : 2*j+1<p^(k+1)) :
    scaledBlock p (k+1) j ∈ localPolys p := by
  apply crude_block p k j hj
  have he : ((2*j+1 : ℕ) : ℚ) = 2*(j : ℚ)+1 := by push_cast; ring
  by_cases hd : p ∣ j
  · have hN : ¬p ∣ 2*j+1 := by
      rw [Nat.dvd_add_right (dvd_mul_of_dvd_right hd 2)]
      exact (Fact.out : p.Prime).not_dvd_one
    rw [← he, div_mul_eq_div_div, div_eq_mul_inv _ (↑(2*j+1) : ℚ)]
    exact Subring.mul_mem _ (clear_small_divisor p k j hj hjlt) (inv_local p _ hN)
  · rw [← he, mul_comm (j:ℚ), div_mul_eq_div_div, div_eq_mul_inv _ (j:ℚ)]
    exact Subring.mul_mem _ (clear_small_divisor p k _ (by omega) hNlt) (inv_local p j hd)


lemma double_index_unit (p j : ℕ) [Fact p.Prime] (h : p ∣ j) :
    ¬ p ∣ 2*j+1 := by
  rw [Nat.dvd_add_right (dvd_mul_of_dvd_right h 2)]
  exact (Fact.out : p.Prime).not_dvd_one

lemma unscaled_factor (p j : ℕ) [Fact p.Prime] (hj : ¬p ∣ j) (hN : ¬p ∣ 2*j+1) :
    (p : ℚ)^0 / (j*(2*j+1)) ∈ (Rat.padicValuation p).integer := by
  have he : (p : ℚ)^0 / (j*(2*j+1)) = (j : ℚ)⁻¹ * ((2*j+1 : ℕ) : ℚ)⁻¹ := by
    push_cast
    simp [mul_comm]
  rw [he]
  exact Subring.mul_mem _ (inv_local p j hj) (inv_local p _ hN)

lemma square_first_block (p d : ℕ) [Fact p.Prime] (hp : 3≤p) (hd : 2*d+1=p) :
    scaledBlock p 1 d ∈ localPolys p := by
  have hden : (p : ℚ)^1 / (d*(2*d+1)) ∈ (Rat.padicValuation p).integer := by
    have he : 2*(d : ℚ)+1 = p := by exact_mod_cast hd
    have hpq : (p : ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
    rw [he,pow_one,div_mul_eq_div_div_swap,div_self hpq,one_div]
    exact inv_local p d (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))
  apply scaled_block_of_terms
  intro i hi
  apply Subring.mul_mem _ hden
  apply bernoulli_mul_choose p _ i hp
  rw [hd] at hi ⊢
  intro hi0 _
  exact (Fact.out : p.Prime).dvd_choose_self hi0 hi

lemma odd_square_exp_bound (p k : ℕ) (hp : 3≤p) (hk : 2≤k) : (k+1)*p ≤ p^k := by
  induction k, hk using Nat.le_induction with
  | base => rw [pow_two]; exact Nat.mul_le_mul_right p hp
  | succ k hk ih =>
    rw [pow_succ]
    calc
      (k+1+1)*p ≤ ((k+1)*p)*2 := by nlinarith
      _ ≤ _ := Nat.mul_le_mul ih (by omega)

theorem odd_square_block (p d j : ℕ) [Fact p.Prime] (hp : 3≤p) (hd : 2*d+1=p) (hj : 0<j) :
    scaledBlock p (j/d) j ∈ localPolys p := by
  have hd0 : 0<d := by omega
  have hm := Nat.mod_add_div j d
  have hr := Nat.mod_lt j hd0
  generalize hk : j/d = k
  rw [hk] at hm
  rcases k with _|k
  · have hjd : j<d := by simp at hm; omega
    have hN : 2*j+1<p := by omega
    have hden := unscaled_factor p j (Nat.not_dvd_of_pos_of_lt hj (by omega))
      (Nat.not_dvd_of_pos_of_lt (by omega) hN)
    apply scaled_block_of_terms
    intro i hi
    apply Subring.mul_mem _ hden
    apply bernoulli_mul_choose p _ i hp
    intro hi0 h
    exact False.elim (Nat.not_dvd_of_pos_of_lt (Nat.pos_of_ne_zero hi0) (by omega : i<p-1) h)
  · cases k with
    | zero =>
      change scaledBlock p 1 j ∈ _
      by_cases he : j=d
      · subst j; exact square_first_block p d hp hd
      have hjlt : j<p := by simp at hm; omega
      have hNlt : 2*j+1 < 2*p := by simp at hm; omega
      have hNu : ¬p ∣ 2*j+1 := by
        rintro ⟨b,hb⟩
        have hb2 : b<2 := by by_contra! h; have hm := Nat.mul_le_mul_left p h; omega
        interval_cases b <;> simp_all <;> omega
      exact crude_block p 0 j hj
        (unscaled_factor p j (Nat.not_dvd_of_pos_of_lt hj hjlt) hNu)
    | succ k =>
      have hb : j < (k+3)*d := by
        calc
          j = j%d + (k+2)*d := by simpa [Nat.mul_comm] using hm.symm
          _ < d + (k+2)*d := Nat.add_lt_add_right hr _
          _ = _ := by ring
      have hbound : 2*j+1 < p^(k+2) := by
        apply lt_of_lt_of_le _ (odd_square_exp_bound p (k+2) hp (by omega))
        rw [show k+2+1=k+3 by omega]
        have h : (k+3)*p = 2*((k+3)*d)+(k+3) := by rw [←hd]; ring
        omega
      exact block_of_small_factors p (k+1) j hj (lt_trans (by omega : j<2*j+1) hbound) hbound

lemma dyadic_square_local (j : ℕ) (hj : 0<j) : scaledBlock 2 j j ∈ localPolys 2 := by
  have hpow : j<2^j := by
    induction j, hj using Nat.le_induction with
    | base => decide
    | succ j hj ih =>
      rw [pow_succ]
      omega
  have he : j-1+1=j := by omega
  have hn : ¬2 ∣ 2*j+1 := by omega
  have hden :
      (2 : ℚ)^(j-1)/(j*(2*j+1)) ∈ (Rat.padicValuation 2).integer := by
    have he' : ((2*j+1 : ℕ):ℚ) = 2*(j:ℚ)+1 := by push_cast; ring
    rw [←he',div_mul_eq_div_div,div_eq_mul_inv _ (↑(2*j+1) : ℚ)]
    exact Subring.mul_mem _ (clear_small_divisor 2 (j-1) j hj (he ▸ hpow)) (inv_local 2 _ hn)
  simpa [he] using crude_block 2 (j-1) j hj hden

local instance threePrime : Fact (Nat.Prime 3) := ⟨by decide⟩

lemma ternary_square_strict (j : ℕ) (hj : 2≤j) :
    scaledBlock 3 (j-1) j ∈ localPolys 3 := by
  by_cases h : j=2
  · subst j
    exact crude_block 3 0 2 (by decide) (unscaled_factor 3 2 (by decide) (by decide))
  have hsize : 2*j+1 < 3^(j-1) := by
    have hj3 : 3≤j := by omega
    induction j, hj3 using Nat.le_induction with
    | base => decide
    | succ j hj ih =>
      rw [show j+1-1=(j-1)+1 by omega,pow_succ]
      omega
  have he : j-2+1=j-1 := by omega
  have hsize' : 2*j+1 < 3^(j-2+1) := by rwa [he]
  simpa [he] using block_of_small_factors 3 (j-2) j (by omega)
    (lt_trans (by omega : j<2*j+1) hsize') hsize'


end SquareFactorial
