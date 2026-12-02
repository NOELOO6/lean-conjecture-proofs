import OMAReductions.R_mo_514686_R1

open Complex Real MeasureTheory Filter Topology

namespace ProofMo514686R1H1

private lemma integral_re_mul_exp_eq_zero {m : ℕ} (hm : 1 ≤ m) (a : ℂ) :
    ∫ x in (0 : ℝ)..(2 * Real.pi), (a * Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I)).re = 0 := by
  have hm_ne : ((m : ℂ) * I) ≠ 0 :=
    mul_ne_zero (Nat.cast_ne_zero.mpr (by omega)) Complex.I_ne_zero
  let F : ℝ → ℝ := fun x =>
    (a / ((m : ℂ) * I) * Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I)).re
  have hderiv : ∀ x ∈ Set.uIcc (0 : ℝ) (2 * Real.pi),
      HasDerivAt F (a * Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I)).re x := by
    intro x _
    have h1 : HasDerivAt (fun t : ℝ => ((((m : ℝ) * t : ℝ) : ℂ) * I)) ((m : ℂ) * I) x := by
      have hid : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 x := Complex.ofRealCLM.hasDerivAt
      have hmul : HasDerivAt (fun t : ℝ => ((m : ℂ) * I) * (t : ℂ)) (((m : ℂ) * I) * 1) x :=
        hid.const_mul ((m : ℂ) * I)
      rw [mul_one] at hmul
      refine hmul.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => ?_)
      push_cast; ring
    have h2 : HasDerivAt (fun t : ℝ => Complex.exp ((((m : ℝ) * t : ℝ) : ℂ) * I))
        (Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I) * ((m : ℂ) * I)) x := h1.cexp
    have h3 : HasDerivAt (fun t : ℝ => a / ((m : ℂ) * I) * Complex.exp ((((m : ℝ) * t : ℝ) : ℂ) * I))
        (a / ((m : ℂ) * I) * (Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I) * ((m : ℂ) * I))) x :=
      h2.const_mul (a / ((m : ℂ) * I))
    have h4 : a / ((m : ℂ) * I) * (Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I) * ((m : ℂ) * I)) =
        a * Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I) := by
      have hm_c : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      field_simp [hm_c, Complex.I_ne_zero]
    rw [h4] at h3
    exact Complex.reCLM.hasFDerivAt.comp_hasDerivAt x h3
  have hint : IntervalIntegrable (fun x : ℝ => (a * Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I)).re)
      volume 0 (2 * Real.pi) :=
    (Continuous.intervalIntegrable (by fun_prop) 0 (2 * Real.pi))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint]
  have hper : Complex.exp ((((m : ℝ) * (2 * Real.pi) : ℝ) : ℂ) * I) = 1 := by
    have heq : ((((m : ℝ) * (2 * Real.pi) : ℝ) : ℂ) * I) = (m : ℂ) * (2 * Real.pi * I) := by
      push_cast; ring
    rw [heq, Complex.exp_nat_mul, Complex.exp_two_pi_mul_I, one_pow]
  have h0 : Complex.exp ((((m : ℝ) * (0 : ℝ) : ℝ) : ℂ) * I) = 1 := by simp
  simp only [F, hper, h0, sub_self]

private lemma integral_log_norm_one_add_exp_eq_zero {c : ℂ} (hc : ‖c‖ < 1) :
    ∫ x in (0 : ℝ)..(2 * Real.pi), Real.log ‖1 + c * Complex.exp ((x : ℂ) * I)‖ = 0 := by
  let f : ℝ → ℝ := fun x => Real.log ‖1 + c * Complex.exp ((x : ℂ) * I)‖
  let t : ℕ → ℝ → ℝ := fun m x =>
    ((-1 : ℂ) ^ (m + 1) * (c * Complex.exp ((x : ℂ) * I)) ^ m / (m : ℂ)).re
  let S : ℕ → ℝ → ℝ := fun N x => ∑ m ∈ Finset.range N, t m x
  have hz_norm : ∀ x : ℝ, ‖c * Complex.exp ((x : ℂ) * I)‖ = ‖c‖ := fun x => by
    rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]
  have hf_cont : Continuous f := by
    refine Continuous.log (Continuous.norm (by fun_prop)) ?_
    intro x
    have h1 : ‖c * Complex.exp ((x : ℂ) * I)‖ < 1 := by rw [hz_norm]; exact hc
    have hne : (1 : ℂ) + c * Complex.exp ((x : ℂ) * I) ≠ 0 := by
      intro h0
      have h2 : c * Complex.exp ((x : ℂ) * I) = -1 := eq_neg_of_add_eq_zero_right h0
      rw [h2, norm_neg, norm_one] at h1
      linarith
    exact (norm_pos_iff.mpr hne).ne'
  have ht_bound : ∀ m (x : ℝ), |t m x| ≤ ‖c‖ ^ m := fun m x => by
    rcases m.eq_zero_or_pos with rfl | hm
    · simp [t]
    · calc |t m x|
          ≤ ‖(-1 : ℂ) ^ (m + 1) * (c * Complex.exp ((x : ℂ) * I)) ^ m / (m : ℂ)‖ :=
            Complex.abs_re_le_norm _
        _ = ‖c‖ ^ m / (m : ℝ) := by
            rw [norm_div, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul,
              norm_pow, hz_norm, Complex.norm_natCast]
        _ ≤ ‖c‖ ^ m := by
            have hm1 : (1 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hm
            exact div_le_self (pow_nonneg (norm_nonneg c) m) hm1
  have hf_hasSum : ∀ x : ℝ, HasSum (fun m => t m x) (f x) := fun x => by
    have hC := Complex.hasSum_taylorSeries_log (z := c * Complex.exp ((x : ℂ) * I))
      (by rw [hz_norm]; exact hc)
    have hre := Complex.reCLM.hasSum hC
    simpa only [Complex.reCLM_apply, Complex.log_re, t, f] using hre
  have hS_int_zero : ∀ N : ℕ, ∫ x in (0 : ℝ)..(2 * Real.pi), S N x = 0 := fun N => by
    have hcont_t : ∀ m ∈ Finset.range N, IntervalIntegrable (t m) volume 0 (2 * Real.pi) :=
      fun m _ => Continuous.intervalIntegrable (by unfold t; fun_prop) 0 (2 * Real.pi)
    change ∫ x in (0 : ℝ)..(2 * Real.pi), ∑ m ∈ Finset.range N, t m x = 0
    rw [intervalIntegral.integral_finsetSum hcont_t]
    refine Finset.sum_eq_zero fun m _ => ?_
    rcases m.eq_zero_or_pos with rfl | hm
    · simp [t]
    · have hteq : t m = fun x : ℝ =>
          (((-1 : ℂ) ^ (m + 1) * c ^ m / (m : ℂ)) *
            Complex.exp ((((m : ℝ) * x : ℝ) : ℂ) * I)).re := by
        ext x
        simp only [t, mul_pow, ← Complex.exp_nat_mul]
        congr 1
        have : (m : ℂ) * ((x : ℂ) * I) = ((((m : ℝ) * x : ℝ) : ℂ) * I) := by push_cast; ring
        rw [this]; ring
      rw [hteq]
      exact integral_re_mul_exp_eq_zero hm _
  have hdiff_bound : ∀ N : ℕ, ∀ x : ℝ, |f x - S N x| ≤ ‖c‖ ^ N / (1 - ‖c‖) := fun N x => by
    have htail : HasSum (fun k : ℕ => t (k + N) x) (f x - S N x) := by
      have h1 := (hasSum_nat_add_iff' (f := fun m => t m x) N).mpr (hf_hasSum x)
      simpa only [S] using h1
    have hgeom_sum : HasSum (fun k : ℕ => ‖c‖ ^ N * ‖c‖ ^ k) (‖c‖ ^ N * (1 - ‖c‖)⁻¹) :=
      (hasSum_geometric_of_lt_one (norm_nonneg c) hc).mul_left (‖c‖ ^ N)
    have hle : ∀ k : ℕ, ‖t (k + N) x‖ ≤ ‖c‖ ^ N * ‖c‖ ^ k := fun k => by
      rw [Real.norm_eq_abs, ← pow_add, add_comm N k]
      exact ht_bound (k + N) x
    have htsum_eq : f x - S N x = ∑' k : ℕ, t (k + N) x := htail.tsum_eq.symm
    have hsumm : Summable (fun k : ℕ => ‖t (k + N) x‖) :=
      Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hle hgeom_sum.summable
    calc |f x - S N x|
        = ‖∑' k : ℕ, t (k + N) x‖ := by rw [← htsum_eq, Real.norm_eq_abs]
      _ ≤ ∑' k : ℕ, ‖t (k + N) x‖ := norm_tsum_le_tsum_norm hsumm
      _ ≤ ∑' k : ℕ, ‖c‖ ^ N * ‖c‖ ^ k := hsumm.tsum_le_tsum hle hgeom_sum.summable
      _ = ‖c‖ ^ N * (1 - ‖c‖)⁻¹ := hgeom_sum.tsum_eq
      _ = ‖c‖ ^ N / (1 - ‖c‖) := by rw [div_eq_mul_inv]
  have hInt_bound : ∀ N : ℕ,
      |∫ x in (0 : ℝ)..(2 * Real.pi), f x| ≤ (‖c‖ ^ N / (1 - ‖c‖)) * (2 * Real.pi) := fun N => by
    have hS_int : IntervalIntegrable (S N) volume 0 (2 * Real.pi) :=
      Continuous.intervalIntegrable (by unfold S t; fun_prop) 0 (2 * Real.pi)
    have hf_int : IntervalIntegrable f volume 0 (2 * Real.pi) :=
      hf_cont.intervalIntegrable 0 (2 * Real.pi)
    have hsub : ∫ x in (0 : ℝ)..(2 * Real.pi), f x =
        ∫ x in (0 : ℝ)..(2 * Real.pi), (f x - S N x) := by
      rw [intervalIntegral.integral_sub hf_int hS_int, hS_int_zero N, sub_zero]
    rw [hsub, ← Real.norm_eq_abs]
    have hb := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0 : ℝ)) (b := 2 * Real.pi)
      (C := ‖c‖ ^ N / (1 - ‖c‖)) (f := fun x => f x - S N x)
      (fun x _ => by rw [Real.norm_eq_abs]; exact hdiff_bound N x)
    rwa [sub_zero, abs_of_pos (by positivity)] at hb
  have htend : Tendsto (fun N : ℕ => (‖c‖ ^ N / (1 - ‖c‖)) * (2 * Real.pi)) atTop (𝓝 0) := by
    have hpow : Tendsto (fun N : ℕ => ‖c‖ ^ N) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg c) hc
    simpa using (hpow.div_const (1 - ‖c‖)).mul_const (2 * Real.pi)
  have hle0 : |∫ x in (0 : ℝ)..(2 * Real.pi), f x| ≤ 0 :=
    ge_of_tendsto htend (Filter.Eventually.of_forall hInt_bound)
  exact abs_nonpos_iff.mp hle0

private lemma integral_log_norm_one_add_exp_neg_eq_zero {c : ℂ} (hc : ‖c‖ < 1) :
    ∫ x in (0 : ℝ)..(2 * Real.pi), Real.log ‖1 + c * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ = 0 := by
  have heq : (fun x : ℝ => Real.log ‖1 + c * Complex.exp ((-(x : ℝ) : ℂ) * I)‖) =
      fun x : ℝ => Real.log ‖1 + starRingEnd ℂ c * Complex.exp ((x : ℂ) * I)‖ := by
    ext x
    congr 1
    rw [← Complex.norm_conj]
    congr 1
    rw [map_add, map_one, map_mul, ← Complex.exp_conj]
    congr 2
    simp [Complex.conj_ofReal, Complex.conj_I]
  rw [heq]
  exact integral_log_norm_one_add_exp_eq_zero (by simpa using hc)

private lemma pow_add_pow_eq_prod_roots {n : ℕ} (hn_odd : Odd n) (hn_pos : 0 < n)
    {ζ : ℂ} (hζ : IsPrimitiveRoot ζ n) (a b : ℂ) :
    a ^ n + b ^ n = ∏ j : Fin n, (a + ζ ^ (j : ℕ) * b) := by
  by_cases hb : b = 0
  · subst hb
    simp [Finset.prod_const, hn_pos.ne']
  · -- Polynomial factorization: X^n - 1 = ∏_{j : Fin n} (X - ζ^j)
    open Polynomial in
    have hpoly : (X : Polynomial ℂ) ^ n - 1 =
        ∏ j : Fin n, (X - C (ζ ^ (j : ℕ))) := by
      have hmon1 : ((X : Polynomial ℂ) ^ n - 1).Monic := Polynomial.monic_X_pow_sub_C 1 hn_pos.ne'
      have hmon2 : (∏ j : Fin n, ((X : Polynomial ℂ) - C (ζ ^ (j : ℕ)))).Monic :=
        Polynomial.monic_prod_of_monic _ _ fun j _ => Polynomial.monic_X_sub_C _
      have hdvd : (∏ j : Fin n, ((X : Polynomial ℂ) - C (ζ ^ (j : ℕ)))) ∣ ((X : Polynomial ℂ) ^ n - 1) := by
        refine Finset.prod_dvd_of_coprime ?_ ?_
        · intro i _ j _ hij
          refine Polynomial.isCoprime_X_sub_C_of_isUnit_sub ?_
          apply isUnit_iff_ne_zero.mpr
          intro h0
          have heq : ζ ^ (i : ℕ) = ζ ^ (j : ℕ) := sub_eq_zero.mp h0
          have := hζ.injOn_pow (Finset.mem_coe.mpr (Finset.mem_range.mpr i.isLt))
            (Finset.mem_coe.mpr (Finset.mem_range.mpr j.isLt)) heq
          exact hij (Fin.ext this)
        · intro j _
          rw [Polynomial.dvd_iff_isRoot, Polynomial.IsRoot.def, Polynomial.eval_sub,
            Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one, ← pow_mul, mul_comm,
            pow_mul, hζ.pow_eq_one, one_pow, sub_self]
      have hdeg1 : ((X : Polynomial ℂ) ^ n - 1).natDegree = n :=
        Polynomial.natDegree_X_pow_sub_C
      have hdeg2 : (∏ j : Fin n, ((X : Polynomial ℂ) - C (ζ ^ (j : ℕ)))).natDegree = n := by
        rw [Polynomial.natDegree_prod_of_monic _ _ (fun j _ => Polynomial.monic_X_sub_C _)]
        simp_rw [Polynomial.natDegree_X_sub_C]
        simp
      exact Polynomial.eq_of_monic_of_dvd_of_natDegree_le hmon2 hmon1 hdvd (by omega)
    have heval := congrArg (Polynomial.eval (-a / b)) hpoly
    simp only [Polynomial.eval_sub, Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_one,
      Polynomial.eval_prod, Polynomial.eval_C] at heval
    have hmul := congrArg (· * (-b ^ n)) heval
    have hneg1 : (-1 : ℂ) ^ n = -1 := Odd.neg_one_pow hn_odd
    have hlhs : ((-a / b) ^ n - 1) * (-b ^ n) = a ^ n + b ^ n := by
      rw [div_pow, show (-a) ^ n = (-1 : ℂ) ^ n * a ^ n by rw [← mul_pow]; ring, hneg1]
      field_simp [hb]
      ring
    have hrhs : (∏ j : Fin n, (-a / b - ζ ^ (j : ℕ))) * (-b ^ n) =
        ∏ j : Fin n, (a + ζ ^ (j : ℕ) * b) := by
      have hbn : (-b ^ n) = ∏ _j : Fin n, (-b) := by
        rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin,
          show (-b) ^ n = (-1 : ℂ) ^ n * b ^ n by rw [← mul_pow]; ring, hneg1]
        ring
      rw [hbn, ← Finset.prod_mul_distrib]
      refine Finset.prod_congr rfl fun j _ => ?_
      field_simp [hb]
      ring
    rw [hlhs, hrhs] at hmul
    exact hmul

end ProofMo514686R1H1

theorem OMA.solution : OMA.R_mo_514686_R1.H1 := by
  open ProofMo514686R1H1 in
  intro n hn_odd hn_gt α hpos hint
  have hn_pos : 0 < n := by omega
  have hn_posR : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.mpr hn_pos
  -- Step 1: α > 1 and u = α^(1/n) > 1
  have hα_gt1 : 1 < α := by
    have h := hpos Real.pi ⟨Real.pi_pos.le, le_rfl⟩
    rw [Real.cos_pi, Odd.neg_one_pow hn_odd] at h
    linarith
  let u : ℝ := α ^ ((1 : ℝ) / (n : ℝ))
  have hu_gt1 : 1 < u := Real.one_lt_rpow hα_gt1 (by positivity)
  have hu_pow : u ^ n = α := by
    dsimp only [u]
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]
    have : (1 : ℝ) / (n : ℝ) * (n : ℝ) = 1 := one_div_mul_cancel hn_posR.ne'
    rw [this, Real.rpow_one]
  -- Step 2: Primitive n-th root ζ = exp(2π i / n) and exterior roots w j
  let ζ : ℂ := Complex.exp (2 * Real.pi * I / (n : ℂ))
  have hζ : IsPrimitiveRoot ζ n := Complex.isPrimitiveRoot_exp n hn_pos.ne'
  have hζ_norm : ‖ζ‖ = 1 := by
    dsimp only [ζ]
    have : (2 * (Real.pi : ℂ) * I / (n : ℂ)) = (((2 * Real.pi / (n : ℝ) : ℝ) : ℂ) * I) := by
      push_cast; ring
    rw [this, Complex.norm_exp_ofReal_mul_I]
  have hroot_ex : ∀ j : Fin n, ∃ z : ℂ, z ^ 2 - 2 * (u : ℂ) * z + ζ ^ (j : ℕ) = 0 ∧ 1 < ‖z‖ := by
    intro j
    rcases IsAlgClosed.exists_eq_mul_self ((u : ℂ) ^ 2 - ζ ^ (j : ℕ)) with ⟨s, hs⟩
    let r₁ : ℂ := (u : ℂ) + s
    let r₂ : ℂ := (u : ℂ) - s
    have hr1 : r₁ ^ 2 - 2 * (u : ℂ) * r₁ + ζ ^ (j : ℕ) = 0 := by
      dsimp only [r₁]; linear_combination hs.symm
    have hr2 : r₂ ^ 2 - 2 * (u : ℂ) * r₂ + ζ ^ (j : ℕ) = 0 := by
      dsimp only [r₂]; linear_combination hs.symm
    have hprod : r₁ * r₂ = ζ ^ (j : ℕ) := by dsimp only [r₁, r₂]; linear_combination hs
    have hsum : r₁ + r₂ = 2 * (u : ℂ) := by dsimp only [r₁, r₂]; ring
    have hnorm_prod : ‖r₁‖ * ‖r₂‖ = 1 := by
      rw [← norm_mul, hprod, norm_pow, hζ_norm, one_pow]
    have hnorm_sum : 2 * u ≤ ‖r₁‖ + ‖r₂‖ := by
      have h1 : ‖(2 * (u : ℂ))‖ = 2 * u := by
        rw [show (2 * (u : ℂ)) = ((2 * u : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
          Real.norm_eq_abs, abs_of_pos (by linarith)]
      rw [← h1, ← hsum]
      exact norm_add_le r₁ r₂
    rcases lt_trichotomy 1 ‖r₁‖ with hlt | heq | hgt
    · exact ⟨r₁, hr1, hlt⟩
    · have hr2_eq : ‖r₂‖ = 1 := by nlinarith
      linarith
    · have hr2_gt : 1 < ‖r₂‖ := by nlinarith [norm_nonneg r₁, norm_nonneg r₂]
      exact ⟨r₂, hr2, hr2_gt⟩
  choose w hw_eq hw_norm using hroot_ex
  have hw_uniq : ∀ (j : Fin n) (z : ℂ),
      z ^ 2 - 2 * (u : ℂ) * z + ζ ^ (j : ℕ) = 0 → 1 < ‖z‖ → z = w j := by
    intro j z hz hzn
    by_contra hne
    have hfact : (z - w j) * (z + w j - 2 * (u : ℂ)) = 0 := by
      linear_combination hz - hw_eq j
    have hsum : z + w j = 2 * (u : ℂ) :=
      sub_eq_zero.mp ((mul_eq_zero.mp hfact).resolve_left (sub_ne_zero.mpr hne))
    have hprod : z * w j = ζ ^ (j : ℕ) := by
      linear_combination -hz + z * hsum
    have hnp : ‖z‖ * ‖w j‖ = 1 := by
      rw [← norm_mul, hprod, norm_pow, hζ_norm, one_pow]
    nlinarith [hw_norm j]
  -- Step 3: Conjugate symmetry shows ∏ j, w j is strictly positive real
  have hconj_ζ : ∀ j : Fin n, j.1 ≠ 0 →
      starRingEnd ℂ (ζ ^ (j : ℕ)) = ζ ^ (n - j.1) := by
    intro j hj0
    have h1 : starRingEnd ℂ (ζ ^ (j : ℕ)) * ζ ^ (j : ℕ) = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, norm_pow, hζ_norm, one_pow,
        one_pow, Complex.ofReal_one]
    have h2 : ζ ^ (n - j.1) * ζ ^ (j : ℕ) = 1 := by
      rw [← pow_add, Nat.sub_add_cancel j.isLt.le, hζ.pow_eq_one]
    have hne : ζ ^ (j : ℕ) ≠ 0 := pow_ne_zero _ (by intro h; rw [h, norm_zero] at hζ_norm; norm_num at hζ_norm)
    exact mul_right_cancel₀ hne (h1.trans h2.symm)
  have hw_conj : ∀ j : Fin n, (hj0 : j.1 ≠ 0) →
      w ⟨n - j.1, by omega⟩ = starRingEnd ℂ (w j) := by
    intro j hj0
    symm
    refine hw_uniq ⟨n - j.1, by omega⟩ (starRingEnd ℂ (w j)) ?_ (by simpa using hw_norm j)
    have h0 := congrArg (starRingEnd ℂ) (hw_eq j)
    simp only [map_add, map_sub, map_mul, map_pow, map_ofNat, Complex.conj_ofReal, map_zero,
      hconj_ζ j hj0] at h0
    exact h0
  have hw0_pos : ∃ r₀ : ℝ, 0 < r₀ ∧ w ⟨0, hn_pos⟩ = (r₀ : ℂ) := by
    have hconj0 : starRingEnd ℂ (w ⟨0, hn_pos⟩) = w ⟨0, hn_pos⟩ := by
      refine hw_uniq ⟨0, hn_pos⟩ _ ?_ (by simpa using hw_norm ⟨0, hn_pos⟩)
      have h0 := congrArg (starRingEnd ℂ) (hw_eq ⟨0, hn_pos⟩)
      simp only [map_add, map_sub, map_mul, map_pow, map_ofNat, Complex.conj_ofReal, map_zero,
        pow_zero, map_one] at h0
      exact h0
    have him0 : (w ⟨0, hn_pos⟩).im = 0 := by
      have := congrArg Complex.im hconj0
      simp only [Complex.conj_im] at this
      linarith
    have hre_eq : w ⟨0, hn_pos⟩ = ((w ⟨0, hn_pos⟩).re : ℂ) := by
      apply Complex.ext <;> simp [him0]
    have hre_pos : 0 < (w ⟨0, hn_pos⟩).re := by
      have h0c : (((w ⟨0, hn_pos⟩).re ^ 2 - 2 * u * (w ⟨0, hn_pos⟩).re + 1 : ℝ) : ℂ) = 0 := by
        have h := hw_eq ⟨0, hn_pos⟩
        rw [hre_eq] at h
        simpa [pow_zero] using h
      have h0 : (w ⟨0, hn_pos⟩).re ^ 2 - 2 * u * (w ⟨0, hn_pos⟩).re + 1 = 0 :=
        Complex.ofReal_eq_zero.mp h0c
      nlinarith [sq_nonneg (w ⟨0, hn_pos⟩).re]
    exact ⟨(w ⟨0, hn_pos⟩).re, hre_pos, hre_eq⟩
  have hprod_pos_real : ∃ R : ℝ, 0 < R ∧ ∏ j : Fin n, w j = (R : ℂ) := by
    let k := (n - 1) / 2
    have h2k : 2 * k + 1 = n := by
      rcases hn_odd with ⟨m, rfl⟩
      dsimp only [k]; omega
    let S₀ : Finset (Fin n) := {⟨0, hn_pos⟩}
    let S₁ : Finset (Fin n) := Finset.univ.filter fun j : Fin n => 1 ≤ j.1 ∧ j.1 ≤ k
    let S₂ : Finset (Fin n) := Finset.univ.filter fun j : Fin n => k < j.1
    have hdisj12 : Disjoint S₁ S₂ := by
      rw [Finset.disjoint_left]
      intro j hj1 hj2
      simp only [S₁, S₂, Finset.mem_filter, Finset.mem_univ, true_and] at hj1 hj2
      omega
    have hdisj0 : Disjoint S₀ (S₁ ∪ S₂) := by
      rw [Finset.disjoint_left]
      intro j hj0 hj12
      simp only [S₀, S₁, S₂, Finset.mem_singleton, Finset.mem_union, Finset.mem_filter,
        Finset.mem_univ, true_and] at hj0 hj12
      subst hj0
      dsimp only at hj12
      omega
    have huniv : (Finset.univ : Finset (Fin n)) = S₀ ∪ (S₁ ∪ S₂) := by
      ext j
      simp only [Finset.mem_univ, true_iff, S₀, S₁, S₂, Finset.mem_union, Finset.mem_singleton,
        Finset.mem_filter, true_and]
      by_cases h0 : j.1 = 0
      · exact Or.inl (Fin.ext h0)
      · by_cases hle : j.1 ≤ k
        · exact Or.inr (Or.inl ⟨by omega, hle⟩)
        · exact Or.inr (Or.inr (by omega))
    have hS2_prod : ∏ j ∈ S₂, w j = ∏ j ∈ S₁, starRingEnd ℂ (w j) := by
      refine Finset.prod_nbij' (fun j => ⟨(n - j.1) % n, Nat.mod_lt _ hn_pos⟩)
        (fun j => ⟨(n - j.1) % n, Nat.mod_lt _ hn_pos⟩)
        ?_ ?_ ?_ ?_ ?_
      · intro j hj
        simp only [S₁, S₂, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
        have hjlt := j.isLt
        rw [Nat.mod_eq_of_lt (by omega)]
        omega
      · intro j hj
        simp only [S₁, S₂, Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
        have hjlt := j.isLt
        rw [Nat.mod_eq_of_lt (by omega)]
        omega
      · intro j hj
        simp only [S₂, Finset.mem_filter, Finset.mem_univ, true_and] at hj
        have hjlt := j.isLt
        apply Fin.ext
        dsimp only
        have hmod1 : (n - j.1) % n = n - j.1 := Nat.mod_eq_of_lt (by omega)
        rw [hmod1, Nat.mod_eq_of_lt (by omega)]
        omega
      · intro j hj
        simp only [S₁, Finset.mem_filter, Finset.mem_univ, true_and] at hj
        have hjlt := j.isLt
        apply Fin.ext
        dsimp only
        have hmod1 : (n - j.1) % n = n - j.1 := Nat.mod_eq_of_lt (by omega)
        rw [hmod1, Nat.mod_eq_of_lt (by omega)]
        omega
      · intro j hj
        simp only [S₂, Finset.mem_filter, Finset.mem_univ, true_and] at hj
        have hjlt := j.isLt
        have hlt1 : n - j.1 < n := by omega
        have hne1 : n - j.1 ≠ 0 := by omega
        have h1 := hw_conj ⟨n - j.1, hlt1⟩ hne1
        have h2 : (⟨n - (n - j.1), by omega⟩ : Fin n) = j := Fin.ext (by dsimp; omega)
        have h3 : (⟨(n - j.1) % n, Nat.mod_lt _ hn_pos⟩ : Fin n) = ⟨n - j.1, hlt1⟩ :=
          Fin.ext (Nat.mod_eq_of_lt hlt1)
        rw [h3]
        rwa [h2] at h1
    rcases hw0_pos with ⟨r₀, hr₀, hr₀_eq⟩
    refine ⟨r₀ * ∏ j ∈ S₁, ‖w j‖ ^ 2, mul_pos hr₀ (Finset.prod_pos fun j _ => sq_pos_of_pos (by linarith [hw_norm j])), ?_⟩
    rw [huniv, Finset.prod_union hdisj0, Finset.prod_union hdisj12, Finset.prod_singleton,
      hr₀_eq, hS2_prod, ← Finset.prod_mul_distrib]
    push_cast
    congr 1
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    push_cast; rfl
  -- Step 4: Factorization of 2^n (α + cos^n x) and log-integral evaluation on [0, 2π]
  let h : ℕ := (n + 1) / 2
  have h2h : 2 * h = n + 1 := by
    rcases hn_odd with ⟨m, rfl⟩
    dsimp only [h]; omega
  let η : Fin n → ℂ := fun j => ζ ^ (h * j.1)
  have hη_sq : ∀ j : Fin n, (η j) ^ 2 = ζ ^ (j : ℕ) := fun j => by
    dsimp only [η]
    rw [← pow_mul, show h * j.1 * 2 = n * j.1 + j.1 by nlinarith [h2h], pow_add, pow_mul,
      hζ.pow_eq_one, one_pow, one_mul]
  have hη_norm : ∀ j : Fin n, ‖η j‖ = 1 := fun j => by
    dsimp only [η]; rw [norm_pow, hζ_norm, one_pow]
  have hfact_x : ∀ x : ℝ,
      ((2 ^ n * (α + Real.cos x ^ n) : ℝ) : ℂ) =
        (∏ j : Fin n, w j) *
          (∏ j : Fin n, (1 + (η j / w j) * Complex.exp ((x : ℂ) * I))) *
          (∏ j : Fin n, (1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I))) := by
    intro x
    have h1 : ((2 ^ n * (α + Real.cos x ^ n) : ℝ) : ℂ) =
        (2 * (u : ℂ)) ^ n + (2 * (Real.cos x : ℂ)) ^ n := by
      rw [← hu_pow]; push_cast; ring
    rw [h1, pow_add_pow_eq_prod_roots hn_odd hn_pos hζ]
    -- Reindex j ↦ (h * j) % n
    have hreindex : ∏ j : Fin n, (2 * (u : ℂ) + ζ ^ (j : ℕ) * (2 * (Real.cos x : ℂ))) =
        ∏ j : Fin n, (2 * (u : ℂ) + η j * (2 * (Real.cos x : ℂ))) := by
      symm
      refine Finset.prod_nbij' (fun j => ⟨(h * j.1) % n, Nat.mod_lt _ hn_pos⟩)
        (fun j => ⟨(2 * j.1) % n, Nat.mod_lt _ hn_pos⟩)
        (fun _ _ => Finset.mem_univ _) (fun _ _ => Finset.mem_univ _) ?_ ?_ ?_
      · intro j _
        apply Fin.ext
        dsimp only
        have hmod : (2 * ((h * j.1) % n)) % n = (2 * h * j.1) % n := by
          rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, mul_assoc]
        rw [hmod, h2h, show (n + 1) * j.1 = n * j.1 + j.1 by ring, Nat.mul_add_mod,
          Nat.mod_eq_of_lt j.isLt]
      · intro j _
        apply Fin.ext
        dsimp only
        have hmod : (h * ((2 * j.1) % n)) % n = (2 * h * j.1) % n := by
          rw [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← mul_assoc, mul_comm h 2]
        rw [hmod, h2h, show (n + 1) * j.1 = n * j.1 + j.1 by ring, Nat.mul_add_mod,
          Nat.mod_eq_of_lt j.isLt]
      · intro j _
        dsimp only [η]
        have hpow : ζ ^ (h * j.1) = ζ ^ ((h * j.1) % n) := by
          have hdiv := Nat.div_add_mod (h * j.1) n
          conv_lhs => rw [← hdiv]
          rw [pow_add, pow_mul, hζ.pow_eq_one, one_pow, one_mul]
        rw [hpow]
    rw [hreindex, ← Finset.prod_mul_distrib, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun j _ => ?_
    have hw_ne : w j ≠ 0 := by
      intro h0; have := hw_norm j; rw [h0, norm_zero] at this; linarith
    have hcos : (2 * (Real.cos x : ℂ)) =
        Complex.exp ((x : ℂ) * I) + Complex.exp ((-(x : ℝ) : ℂ) * I) := by
      rw [Complex.exp_mul_I, Complex.exp_mul_I]
      push_cast
      rw [Complex.cos_neg, Complex.sin_neg]
      ring
    have hexp_mul : Complex.exp ((x : ℂ) * I) * Complex.exp ((-(x : ℝ) : ℂ) * I) = 1 := by
      rw [← Complex.exp_add]
      have : (x : ℂ) * I + (-(x : ℝ) : ℂ) * I = 0 := by push_cast; ring
      rw [this, Complex.exp_zero]
    have h2u : 2 * (u : ℂ) = w j + (η j) ^ 2 / w j := by
      rw [hη_sq j]
      field_simp [hw_ne]
      linear_combination -(hw_eq j)
    rw [hcos, h2u]
    calc w j + (η j) ^ 2 / w j + η j * (Complex.exp ((x : ℂ) * I) + Complex.exp ((-(x : ℝ) : ℂ) * I))
        = w j + η j * Complex.exp ((x : ℂ) * I) + η j * Complex.exp ((-(x : ℝ) : ℂ) * I) +
            ((η j) ^ 2 / w j) * (Complex.exp ((x : ℂ) * I) * Complex.exp ((-(x : ℝ) : ℂ) * I)) := by
          rw [hexp_mul]; ring
      _ = w j * (1 + η j / w j * Complex.exp ((x : ℂ) * I)) *
            (1 + η j / w j * Complex.exp ((-(x : ℝ) : ℂ) * I)) := by
          field_simp [hw_ne]; ring
  have hlog_x : ∀ x : ℝ,
      (n : ℝ) * Real.log 2 + Real.log (α + Real.cos x ^ n) =
        Real.log ‖∏ j : Fin n, w j‖ +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖) +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖) := by
    intro x
    have hpos_x : 0 < α + Real.cos x ^ n := by
      have h1 : |Real.cos x ^ n| ≤ 1 := by
        rw [abs_pow]
        exact pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one x)
      linarith [(abs_le.mp h1).1]
    have hnorm_eq := congrArg norm (hfact_x x)
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (mul_pos (by positivity) hpos_x),
      norm_mul, norm_mul, norm_prod, norm_prod, norm_prod] at hnorm_eq
    have hlog := congrArg Real.log hnorm_eq
    have hne_p0 : ∏ j : Fin n, ‖w j‖ ≠ 0 :=
      (Finset.prod_pos fun j _ => by linarith [hw_norm j]).ne'
    have hc_lt : ∀ j : Fin n, ‖η j / w j‖ < 1 := fun j => by
      rw [norm_div, hη_norm j]
      exact (div_lt_one (by linarith [hw_norm j])).mpr (hw_norm j)
    have hne_f1 : ∀ j : Fin n, ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖ ≠ 0 := fun j => by
      have h1 : ‖(η j / w j) * Complex.exp ((x : ℂ) * I)‖ < 1 := by
        rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]; exact hc_lt j
      have hne : (1 : ℂ) + (η j / w j) * Complex.exp ((x : ℂ) * I) ≠ 0 := by
        intro h0
        have h2 := eq_neg_of_add_eq_zero_right h0
        rw [h2, norm_neg, norm_one] at h1; linarith
      exact (norm_pos_iff.mpr hne).ne'
    have hne_f2 : ∀ j : Fin n, ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ ≠ 0 := fun j => by
      have h1 : ‖(η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ < 1 := by
        rw [norm_mul]
        have hnorm_e : ‖Complex.exp ((-(x : ℝ) : ℂ) * I)‖ = 1 := by
          simpa only [Complex.ofReal_neg] using Complex.norm_exp_ofReal_mul_I (-x)
        rw [hnorm_e, mul_one]; exact hc_lt j
      have hne : (1 : ℂ) + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I) ≠ 0 := by
        intro h0
        have h2 := eq_neg_of_add_eq_zero_right h0
        rw [h2, norm_neg, norm_one] at h1; linarith
      exact (norm_pos_iff.mpr hne).ne'
    have hne_p1 : ∏ j : Fin n, ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖ ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr fun j _ => hne_f1 j
    have hne_p2 : ∏ j : Fin n, ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr fun j _ => hne_f2 j
    rw [Real.log_mul (by positivity) hpos_x.ne', Real.log_pow,
      Real.log_mul (mul_ne_zero hne_p0 hne_p1) hne_p2, Real.log_mul hne_p0 hne_p1,
      ← norm_prod,
      Real.log_prod (fun j _ => hne_f1 j), Real.log_prod (fun j _ => hne_f2 j)] at hlog
    exact hlog
  -- Step 5: Integrate over [0, 2π]
  have hint_2pi : ∫ x in (0 : ℝ)..(2 * Real.pi), Real.log (α + Real.cos x ^ n) = 0 := by
    have hcont : Continuous (fun x : ℝ => Real.log (α + Real.cos x ^ n)) := by
      refine Continuous.log (by fun_prop) fun x => ?_
      have h1 : |Real.cos x ^ n| ≤ 1 := by
        rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one x)
      linarith [(abs_le.mp h1).1]
    have hsplit := intervalIntegral.integral_add_adjacent_intervals
      (hcont.intervalIntegrable (μ := volume) 0 Real.pi)
      (hcont.intervalIntegrable (μ := volume) Real.pi (2 * Real.pi))
    have hsecond : ∫ x in Real.pi..(2 * Real.pi), Real.log (α + Real.cos x ^ n) =
        ∫ x in (0 : ℝ)..Real.pi, Real.log (α + Real.cos x ^ n) := by
      have hsub := intervalIntegral.integral_comp_sub_left
        (fun x : ℝ => Real.log (α + Real.cos x ^ n)) (2 * Real.pi) (a := Real.pi) (b := 2 * Real.pi)
      have hcos_sym : ∀ x : ℝ, Real.cos (2 * Real.pi - x) = Real.cos x := fun x => by
        rw [Real.cos_two_pi_sub]
      simp only [hcos_sym, sub_self, show 2 * Real.pi - Real.pi = Real.pi by ring] at hsub
      exact hsub
    rw [← hsplit, hsecond, hint, add_zero]
  have hc_lt : ∀ j : Fin n, ‖η j / w j‖ < 1 := fun j => by
    rw [norm_div, hη_norm j]
    exact (div_lt_one (by linarith [hw_norm j])).mpr (hw_norm j)
  have hcont_log : Continuous (fun x : ℝ => Real.log (α + Real.cos x ^ n)) := by
    refine Continuous.log (by fun_prop) fun x => ?_
    have h1 : |Real.cos x ^ n| ≤ 1 := by
      rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) (Real.abs_cos_le_one x)
    linarith [(abs_le.mp h1).1]
  have hcont_f1 : ∀ j : Fin n,
      Continuous (fun x : ℝ => Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖) := fun j => by
    refine Continuous.log (Continuous.norm (by fun_prop)) fun x => ?_
    have h1 : ‖(η j / w j) * Complex.exp ((x : ℂ) * I)‖ < 1 := by
      rw [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]; exact hc_lt j
    have hne : (1 : ℂ) + (η j / w j) * Complex.exp ((x : ℂ) * I) ≠ 0 := by
      intro h0; have h2 := eq_neg_of_add_eq_zero_right h0; rw [h2, norm_neg, norm_one] at h1; linarith
    exact (norm_pos_iff.mpr hne).ne'
  have hcont_f2 : ∀ j : Fin n,
      Continuous (fun x : ℝ => Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖) := fun j => by
    refine Continuous.log (Continuous.norm (by fun_prop)) fun x => ?_
    have h1 : ‖(η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ < 1 := by
      rw [norm_mul]
      have hnorm_e : ‖Complex.exp ((-(x : ℝ) : ℂ) * I)‖ = 1 := by
        simpa only [Complex.ofReal_neg] using Complex.norm_exp_ofReal_mul_I (-x)
      rw [hnorm_e, mul_one]; exact hc_lt j
    have hne : (1 : ℂ) + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I) ≠ 0 := by
      intro h0; have h2 := eq_neg_of_add_eq_zero_right h0; rw [h2, norm_neg, norm_one] at h1; linarith
    exact (norm_pos_iff.mpr hne).ne'
  have hInt_eq :
      ∫ x in (0 : ℝ)..(2 * Real.pi), ((n : ℝ) * Real.log 2 + Real.log (α + Real.cos x ^ n)) =
      ∫ x in (0 : ℝ)..(2 * Real.pi),
        (Real.log ‖∏ j : Fin n, w j‖ +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖) +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖)) :=
    intervalIntegral.integral_congr fun x _ => hlog_x x
  have hlhs_int :
      ∫ x in (0 : ℝ)..(2 * Real.pi), ((n : ℝ) * Real.log 2 + Real.log (α + Real.cos x ^ n)) =
      2 * Real.pi * ((n : ℝ) * Real.log 2) := by
    rw [intervalIntegral.integral_add intervalIntegrable_const (hcont_log.intervalIntegrable _ _),
      intervalIntegral.integral_const, smul_eq_mul, sub_zero, hint_2pi, add_zero]
  have hrhs_int :
      ∫ x in (0 : ℝ)..(2 * Real.pi),
        (Real.log ‖∏ j : Fin n, w j‖ +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖) +
          (∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖)) =
      2 * Real.pi * Real.log ‖∏ j : Fin n, w j‖ := by
    have hi1 : IntervalIntegrable (fun x : ℝ => ∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖)
        volume 0 (2 * Real.pi) :=
      Continuous.intervalIntegrable (continuous_finsetSum _ fun j _ => hcont_f1 j) _ _
    have hi2 : IntervalIntegrable (fun x : ℝ => ∑ j : Fin n, Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖)
        volume 0 (2 * Real.pi) :=
      Continuous.intervalIntegrable (continuous_finsetSum _ fun j _ => hcont_f2 j) _ _
    rw [intervalIntegral.integral_add (intervalIntegrable_const.add hi1) hi2,
      intervalIntegral.integral_add intervalIntegrable_const hi1,
      intervalIntegral.integral_const, smul_eq_mul, sub_zero,
      intervalIntegral.integral_finsetSum (fun j _ => (hcont_f1 j).intervalIntegrable _ _),
      intervalIntegral.integral_finsetSum (fun j _ => (hcont_f2 j).intervalIntegrable _ _)]
    have h01 : ∑ j : Fin n, ∫ x in (0 : ℝ)..(2 * Real.pi),
        Real.log ‖1 + (η j / w j) * Complex.exp ((x : ℂ) * I)‖ = 0 :=
      Finset.sum_eq_zero fun j _ => integral_log_norm_one_add_exp_eq_zero (hc_lt j)
    have h02 : ∑ j : Fin n, ∫ x in (0 : ℝ)..(2 * Real.pi),
        Real.log ‖1 + (η j / w j) * Complex.exp ((-(x : ℝ) : ℂ) * I)‖ = 0 :=
      Finset.sum_eq_zero fun j _ => integral_log_norm_one_add_exp_neg_eq_zero (hc_lt j)
    rw [h01, h02, add_zero, add_zero]
  rw [hlhs_int, hrhs_int] at hInt_eq
  have hlog_eq : Real.log ((2 : ℝ) ^ n) = Real.log ‖∏ j : Fin n, w j‖ := by
    rw [Real.log_pow]
    exact mul_left_cancel₀ (by positivity : (2 * Real.pi : ℝ) ≠ 0) hInt_eq
  have hnorm_prod_eq : ‖∏ j : Fin n, w j‖ = (2 : ℝ) ^ n := by
    have hpos_p : 0 < ‖∏ j : Fin n, w j‖ := by
      rw [norm_prod]
      exact Finset.prod_pos fun j _ => by linarith [hw_norm j]
    exact Real.log_injOn_pos (Set.mem_Ioi.mpr hpos_p) (Set.mem_Ioi.mpr (by positivity)) hlog_eq.symm
  rcases hprod_pos_real with ⟨R, hR_pos, hR_eq⟩
  have hR_val : R = (2 : ℝ) ^ n := by
    have := hnorm_prod_eq
    rw [hR_eq, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hR_pos] at this
    exact this
  refine ⟨u, hu_gt1, hu_pow, ζ, hζ, w, hw_eq, hw_norm, ?_⟩
  rw [hR_eq, hR_val]
  push_cast; rfl
