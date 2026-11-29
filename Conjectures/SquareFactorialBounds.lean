import Conjectures.SquareFactorialNewton

/-!
Adapted from RoaringRagnar's Lean proof of the square-power factorial denominator formula
in LeftToSolve PR #91381 at revision ee47bc1f1c2544a736967c855269aa102d1bd958.
The proof credits the family argument in PR #89825. Apache License 2.0, copyright 2026
Guillaume Baud and the Left to Solve contributors. This edition divides the prerequisite
into modules and retains the lemmas needed for the prime-row corollaries.
-/

open Finset PowerSeries
open scoped PowerSeries

open PowerSeries Finset
open scoped PowerSeries

namespace SquareFactorial

variable {R : Type*} [CommRing R] [Algebra ℚ R]

noncomputable def expFactor (j : ℕ) (b : R) : R⟦X⟧ :=
  (rescale b (exp R)).subst ((X : R⟦X⟧)^j)

theorem coeff_expFactor {j : ℕ} (hj : j ≠ 0) (b : R) (k : ℕ) :
    coeff k (expFactor j b) = if j ∣ k then
      b^(k/j) * algebraMap ℚ R (1 / (k/j).factorial) else 0 := by
  simp [expFactor, coeff_subst_X_pow hj, coeff_rescale]

lemma deriv_rescale_exp (b : R) :
    derivative R (rescale b (exp R)) = rescale b (exp R) * C b := by
  ext n
  have h := congrArg (coeff n) (derivative_exp R)
  rw [coeff_derivative] at h
  rw [coeff_derivative, coeff_mul_C, coeff_rescale, coeff_rescale, pow_succ]
  linear_combination (b ^ n * b) * h

lemma deriv_expFactor {j : ℕ} (hj : j≠0) (b : R) :
    derivative R (expFactor j b) = expFactor j b * (C ((j : R)*b) * X^(j-1)) := by
  have hg : HasSubst ((X : R⟦X⟧)^j) := .X_pow hj
  rw [expFactor, derivative_subst hg, deriv_rescale_exp, subst_mul hg, show (C b).subst (X^j : R⟦X⟧) = C b from subst_C b]
  simp [Derivation.leibniz_pow, smul_eq_mul, nsmul_eq_mul, map_mul]
  ring

theorem deriv_expProduct (s : Finset ℕ) (b : ℕ → R) (hs : 0 ∉ s) :
    derivative R (∏ j ∈ s, expFactor j (b j)) =
      (∏ j ∈ s, expFactor j (b j)) *
        ∑ j ∈ s, C ((j : R)*b j) * X^(j-1) := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert j s hj ih =>
    have hne : j≠0 := by rintro rfl; simp at hs
    have hs' : 0 ∉ s := fun h => hs (Finset.mem_insert_of_mem h)
    rw [prod_insert hj, sum_insert hj, Derivation.leibniz, deriv_expFactor hne, ih hs']
    simp only [smul_eq_mul]; ring

omit [Algebra ℚ R] in
lemma coeff_log_poly (a : ℕ → R) {k N : ℕ} (hk : k<N) :
    coeff k (∑ j ∈ Icc 1 N, C (a j) * X^(j-1)) = a (k+1) := by
  rw [map_sum, Finset.sum_eq_single (k+1)]
  · simp [coeff_C_mul]
  · intro j hj hne
    have hj' := (Finset.mem_Icc.mp hj).1
    rw [coeff_C_mul, coeff_X_pow, if_neg (by omega), mul_zero]
  · simp [show k+1 ≤ N by omega]

/-- A Newton recurrence determines the coefficients through the chosen truncation order. -/
theorem coeff_product_of_newton [IsDomain R] [CharZero R] (a b : ℕ → R)
    (h0 : a 0=1)
    (hrec : ∀ k, a (k+1) * (k+1 : R) =
      ∑ ij ∈ antidiagonal k, a ij.1 * ((ij.2+1 : ℕ) * b (ij.2+1)))
    (N k : ℕ) (hk : k≤N) :
    coeff k (∏ j ∈ Icc 1 N, expFactor j (b j)) = a k := by
  let P := ∏ j ∈ Icc 1 N, expFactor j (b j)
  change coeff k P = a k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    cases k with
    | zero =>
      rw [h0, coeff_zero_eq_constantCoeff, show P = _ by rfl, map_prod]
      apply Finset.prod_eq_one; intro j hj
      have hj' := (Finset.mem_Icc.mp hj).1
      rw [← coeff_zero_eq_constantCoeff, coeff_expFactor (by omega)]
      simp
    | succ k =>
      apply mul_right_cancel₀ (show (k : R)+1≠0 by exact_mod_cast (Nat.succ_ne_zero k))
      rw [← coeff_derivative, hrec]
      have h := deriv_expProduct (Icc 1 N) b (by simp)
      change derivative R P = P * _ at h
      rw [h, coeff_mul]
      apply Finset.sum_congr rfl; intro ij hij
      have he : ij.1+ij.2=k := by simpa using hij
      rw [ih _ (by omega) (by omega), coeff_log_poly (fun j => (j : R)*b j) (by omega)]
      
theorem expansion_of_newton [IsDomain R] [CharZero R] (a b : ℕ → R)
    (h0 : a 0=1)
    (hrec : ∀ k, a (k+1) * (k+1 : R) =
      ∑ ij ∈ antidiagonal k, a ij.1 * ((ij.2+1 : ℕ) * b (ij.2+1)))
    (n : ℕ) :
    a n = ∑ l ∈ (Icc 1 n).finsuppAntidiag n, ∏ j ∈ Icc 1 n,
      if j ∣ l j then b j^(l j / j) * algebraMap ℚ R (1/(l j / j).factorial) else 0 := by
  rw [← coeff_product_of_newton a b h0 hrec n n le_rfl, PowerSeries.coeff_prod]
  apply Finset.sum_congr rfl; intro l hl
  apply Finset.prod_congr rfl; intro j hj
  exact coeff_expFactor (by have := (Finset.mem_Icc.mp hj).1; omega) _ _

omit [CommRing R] [Algebra ℚ R] in
theorem factorial_budget (p d s t q : ℕ) [Fact p.Prime]
    (hd : d ≤ p-1) (hs : s ≤ q) (ht : t < d*(q-s+1)) :
    s + padicValNat p s.factorial + padicValNat p t.factorial ≤
    q + padicValNat p q.factorial := by
  have hs' : padicValNat p s.factorial ≤ padicValNat p q.factorial := by
    rw [← Nat.factorization_def _ Fact.out, ← Nat.factorization_def _ Fact.out]
    exact (Nat.factorization_le_iff_dvd (Nat.factorial_ne_zero _) (Nat.factorial_ne_zero _)).mpr
      (Nat.factorial_dvd_factorial hs) p
  have ht' : padicValNat p t.factorial ≤ q-s := by
    rcases Nat.eq_zero_or_pos t with rfl | htpos
    · simp
    · have hl := sub_one_mul_padicValNat_factorial_lt_of_ne_zero p htpos.ne'
      have hb := Nat.mul_le_mul_right (q-s+1) hd
      by_contra! hh
      have hm := Nat.mul_le_mul_left (p-1) hh
      change (p-1)*(q-s+1) ≤ (p-1)*padicValNat p t.factorial at hm
      exact (not_lt_of_ge hm) (lt_of_lt_of_le (lt_trans hl ht) hb)
  omega

/-- Predicted odd-prime pole order at total weight n. -/
def poleBudget (p d n : ℕ) : ℕ :=
  n/d + padicValNat p (n/d).factorial

theorem factorial_valuation_mono (p : ℕ) [Fact p.Prime] {a b : ℕ} (h : a≤b) :
    padicValNat p a.factorial ≤ padicValNat p b.factorial := by
  rw [← Nat.factorization_def _ Fact.out, ← Nat.factorization_def _ Fact.out]
  exact (Nat.factorization_le_iff_dvd (Nat.factorial_ne_zero _) (Nat.factorial_ne_zero _)).mpr
    (Nat.factorial_dvd_factorial h) p

theorem poleBudget_add (p d a b : ℕ) [Fact p.Prime] :
    poleBudget p d a + poleBudget p d b ≤ poleBudget p d (a+b) := by
  have hq : a/d+b/d ≤ (a+b)/d := Nat.div_add_div_le_add_div
  have hprod : (a/d).factorial * (b/d).factorial ∣ ((a+b)/d).factorial :=
    (Nat.factorial_mul_factorial_dvd_factorial_add _ _).trans (Nat.factorial_dvd_factorial hq)
  have hval := (Nat.factorization_le_iff_dvd (Nat.mul_ne_zero (Nat.factorial_ne_zero _) (Nat.factorial_ne_zero _))
    (Nat.factorial_ne_zero _)).mpr hprod p
  simp only [Nat.factorization_def _ (Fact.out : p.Prime), padicValNat.mul (Nat.factorial_ne_zero _)
    (Nat.factorial_ne_zero _)] at hval
  unfold poleBudget; omega

theorem multiplicity_budget (p d j m : ℕ) [Fact p.Prime] (hd : 0<d) (hsmall : d ≤ p-1)
    (hj : 0<j) :
    (j/d)*m + padicValNat p m.factorial ≤ poleBudget p d (j*m) := by
  let q := (j*m)/d
  have hq : (j/d)*m ≤ q := by
    apply (Nat.le_div_iff_mul_le hd).2
    calc
      j / d * m * d = (j / d * d) * m := by ring
      _ ≤ j*m := Nat.mul_le_mul_right _ (Nat.div_mul_le_self _ _)
  by_cases h : j<d
  · rw [Nat.div_eq_of_lt h, zero_mul, zero_add]
    have ht : m < d*(q-0+1) := by
      simp only [Nat.sub_zero, Nat.mul_add, Nat.mul_one]
      have he := Nat.mod_add_div (j*m) d
      have hr := Nat.mod_lt (j*m) hd
      have hm : m ≤ j*m := Nat.le_mul_of_pos_left _ hj
      dsimp [q]; omega
    simpa [poleBudget,q] using factorial_budget p d 0 m q hsmall (Nat.zero_le _) ht
  · have hk : 1 ≤ j/d := (Nat.le_div_iff_mul_le hd).2 (by omega)
    have hm : m ≤ q := (Nat.le_mul_of_pos_left _ hk).trans hq
    exact Nat.add_le_add hq (factorial_valuation_mono p hm)

theorem partition_budget {ι : Type*} (p d : ℕ) [Fact p.Prime] (hd : 0<d) (hsmall : d≤p-1)
    (s : Finset ι) (j m : ι → ℕ) (hj : ∀ i ∈ s, 0<j i) :
    (∑ i ∈ s, (((j i)/d)*(m i) + padicValNat p (m i).factorial)) ≤
      poleBudget p d (∑ i ∈ s, j i*m i) := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert i s hi ih =>
    rw [sum_insert hi, sum_insert hi]
    exact (Nat.add_le_add (multiplicity_budget p d _ _ hd hsmall (hj _ (mem_insert_self _ _)))
      (ih fun t ht => hj t (mem_insert_of_mem ht))).trans (poleBudget_add p d _ _)

lemma factorialVal_add_le (p a b : ℕ) [Fact p.Prime] :
    padicValNat p a.factorial + padicValNat p b.factorial ≤ padicValNat p (a+b).factorial := by
  have h := (Nat.factorization_le_iff_dvd (Nat.mul_ne_zero (Nat.factorial_ne_zero _) (Nat.factorial_ne_zero _))
    (Nat.factorial_ne_zero _)).mpr (Nat.factorial_mul_factorial_dvd_factorial_add a b) p
  simpa only [Nat.factorization_def _ (Fact.out : p.Prime), padicValNat.mul (Nat.factorial_ne_zero _)
    (Nat.factorial_ne_zero _)] using h

theorem replacement_factorial_bound {ι : Type*} (p : ℕ) [Fact p.Prime] (u : Finset ι)
    (m s t : ι → ℕ) (h : ∀ i ∈ u, m i ≤ s i ∨ m i ≤ t i) :
    (∑ i ∈ u, padicValNat p (m i).factorial) ≤
      padicValNat p (∑ i ∈ u, s i).factorial + padicValNat p (∑ i ∈ u, t i).factorial := by
  classical
  induction u using Finset.induction with
  | empty => simp
  | insert i u hi ih =>
    rw [sum_insert hi, sum_insert hi, sum_insert hi]
    have hprev := ih (fun a ha => h a (mem_insert_of_mem ha))
    have hs := factorialVal_add_le p (s i) (∑ a ∈ u, s a)
    have ht := factorialVal_add_le p (t i) (∑ a ∈ u, t a)
    rcases h i (mem_insert_self i u) with h | h
    · have := factorial_valuation_mono p h; omega
    · have := factorial_valuation_mono p h; omega

lemma replaced_count {j d : ℕ} (hj : 0<j) (hd : 2≤d) :
    1 ≤ j/d+j%d ∧ (j/d+j%d=1 ↔ j=1 ∨ j=d) := by
  have he := Nat.mod_add_div j d
  constructor
  · by_cases h : j<d
    · rw [Nat.div_eq_of_lt h,Nat.mod_eq_of_lt h,zero_add]; omega
    · have hq : 1≤j/d := (Nat.le_div_iff_mul_le (by omega : 0<d)).2 (by omega)
      exact hq.trans (Nat.le_add_right _ _)
  · constructor
    · intro h
      rcases Nat.eq_zero_or_pos (j/d) with z | hp
      · rw [z, mul_zero, add_zero] at he
        omega
      · have hq : j/d=1 := by omega
        have hr : j%d=0 := by omega
        rw [hq,hr,mul_one,zero_add] at he
        exact Or.inr he.symm
    · rintro (rfl|rfl)
      · rw [Nat.div_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)]
      · simp [Nat.div_self (by omega : 0<j)]

end SquareFactorial


namespace SquareFactorial

noncomputable def blockWeight (j : ℕ) : Polynomial ℚ :=
    Polynomial.C (j : ℚ)⁻¹ * powerSum (2*j)

theorem squareExpansion (Q : ℕ → Polynomial ℚ) (h0 : Q 0 = 1)
    (hQ : ∀ j k : ℕ, (Q (j+1)).eval (k : ℚ) =
      ∑ i ∈ Finset.Icc 1 k, (i : ℚ)^2 * (Q j).eval (i : ℚ)) (n : ℕ) :
    Q n = ∑ l ∈ (Finset.Icc 1 n).finsuppAntidiag n, ∏ j ∈ Finset.Icc 1 n,
      if j ∣ l j then blockWeight j^(l j / j) *
        algebraMap ℚ (Polynomial ℚ) (1/(l j/j).factorial) else 0 := by
  apply expansion_of_newton Q blockWeight h0
  intro k
  convert newton_poly Q h0 hQ k using 1
  · simp [map_add, Polynomial.C_eq_natCast]
  · apply Finset.sum_congr rfl; intro ij hij
    have he : (↑(ij.2+1) : Polynomial ℚ) * blockWeight (ij.2+1) =
        powerSum (2*(ij.2+1)) := by
      unfold blockWeight
      rw [← mul_assoc, ← Polynomial.C_eq_natCast, ← map_mul]
      rw [mul_inv_cancel₀ (by positivity), map_one, one_mul]
    rw [he]
end SquareFactorial


namespace SquareFactorial

lemma primePow_local (p k : ℕ) [Fact p.Prime] :
    (p : Polynomial ℚ)^k ∈ localPolys p :=
  (localPolys p).pow_mem (natCast_mem _ p) _

lemma valuation_clear (p n : ℕ) [Fact p.Prime] (hn : n≠0) :
    (p : ℚ)^(padicValNat p n) / n ∈ (Rat.padicValuation p).integer := by
  have hp : p.Prime := Fact.out
  have he : (p : ℚ)^padicValNat p n * (Nat.divMaxPow n p : ℚ) = n := by
    exact_mod_cast Nat.pow_padicValNat_mul_divMaxPow p n
  have hu := inv_local p _ (Nat.not_dvd_divMaxPow hp.one_lt hn)
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  rw [←he, div_mul_eq_div_div, div_self (pow_ne_zero _ hp0), one_div]
  exact hu

lemma scaledBlock_eq (p k j : ℕ) :
    scaledBlock p k j = (p : Polynomial ℚ)^k * blockWeight j := by
  unfold scaledBlock blockWeight
  rw [←mul_assoc, ←Polynomial.C_eq_natCast, ←map_pow, ←map_mul, div_eq_mul_inv]

lemma scaledBlock_mono (p j a b : ℕ) [Fact p.Prime] (hab : a≤b)
    (h : scaledBlock p a j ∈ localPolys p) : scaledBlock p b j ∈ localPolys p := by
  obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hab
  rw [scaledBlock_eq] at h ⊢
  rw [Nat.add_comm, pow_add, mul_assoc]
  exact (localPolys p).mul_mem (primePow_local p t) h

lemma multiplicity_local (p d j m : ℕ) [Fact p.Prime]
    (h : scaledBlock p (j/d) j ∈ localPolys p) :
    (p : Polynomial ℚ)^((j/d)*m+padicValNat p m.factorial) *
      (blockWeight j^m * algebraMap ℚ (Polynomial ℚ) (1/m.factorial)) ∈ localPolys p := by
  have ha := (localPolys p).pow_mem h m
  rw [scaledBlock_eq, mul_pow, ←pow_mul] at ha
  have hb := constant_local p _ (valuation_clear p m.factorial (Nat.factorial_ne_zero _))
  rw [div_eq_mul_inv, map_mul, map_pow, Polynomial.C_eq_natCast] at hb
  have hab := (localPolys p).mul_mem ha hb
  rw [pow_add, Polynomial.algebraMap_eq, one_div]
  convert hab using 1 <;> ring

lemma partition_local (p d n : ℕ) [Fact p.Prime] (hd : 0<d) (hdp : d≤p-1)
    (hb : ∀ j, 0<j → scaledBlock p (j/d) j ∈ localPolys p)
    (l : ℕ →₀ ℕ) (hl : l ∈ (Icc 1 n).finsuppAntidiag n) :
    (p : Polynomial ℚ)^(poleBudget p d n) * (∏ j ∈ Icc 1 n, if j ∣ l j then
      blockWeight j^(l j/j) * algebraMap ℚ (Polynomial ℚ) (1/(l j/j).factorial) else 0)
      ∈ localPolys p := by
  classical
  by_cases h : ∀ j ∈ Icc 1 n, j ∣ l j
  · let m := fun j => l j/j
    let e := fun j => (j/d)*m j + padicValNat p (m j).factorial
    have hsum : (∑ j ∈ Icc 1 n, j*m j) = n := by
      convert (mem_finsuppAntidiag.mp hl).1 using 1
      exact sum_congr rfl fun j hj => Nat.mul_div_cancel' (h j hj)
    have he := partition_budget p d hd hdp (Icc 1 n) id m (fun j hj => (mem_Icc.mp hj).1)
    change (∑ j ∈ Icc 1 n, e j) ≤ poleBudget p d (∑ j ∈ Icc 1 n, j*m j) at he
    rw [hsum] at he
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le he
    rw [ht, Nat.add_comm, pow_add, mul_assoc]
    apply (localPolys p).mul_mem (primePow_local p t)
    rw [←prod_pow_eq_pow_sum, ←prod_mul_distrib]
    apply (localPolys p).prod_mem
    intro j hj
    rw [if_pos (h j hj)]
    exact multiplicity_local p d j _ (hb _ (mem_Icc.mp hj).1)
  · push_neg at h
    obtain ⟨j,hj,hbad⟩ := h
    rw [prod_eq_zero hj (if_neg hbad), mul_zero]
    exact (localPolys p).zero_mem


end SquareFactorial


namespace SquareFactorial

abbrev pIntegers (p : ℕ) [Fact p.Prime] := (Rat.padicValuation p).integer

local instance pIntegersLocal (p : ℕ) [Fact p.Prime] : IsLocalRing (pIntegers p) :=
  inferInstanceAs (IsLocalRing (Rat.padicValuation p).valuationSubring)

abbrev residueK (p : ℕ) [Fact p.Prime] := IsLocalRing.ResidueField (pIntegers p)

noncomputable def liftEquiv (p : ℕ) [Fact p.Prime] :
    Polynomial (pIntegers p) ≃+* localPolys p := by
  let f := Polynomial.mapRingHom (pIntegers p).subtype
  apply RingEquiv.ofBijective f.rangeRestrict
  constructor
  · intro a b h
    exact Polynomial.map_injective _ Subtype.val_injective (congrArg Subtype.val h)
  · rintro ⟨x,u,hu⟩
    exact ⟨u, Subtype.ext hu⟩

noncomputable def reducePoly (p : ℕ) [Fact p.Prime] :
    localPolys p →+* Polynomial (residueK p) :=
  (Polynomial.mapRingHom (IsLocalRing.residue (pIntegers p))).comp (liftEquiv p).symm.toRingHom

lemma reducePoly_coeff (p : ℕ) [Fact p.Prime] (P : localPolys p) (i : ℕ) :
    (reducePoly p P).coeff i = IsLocalRing.residue _ ⟨P.val.coeff i,local_coeff p P.property i⟩ := by
  obtain ⟨A,rfl⟩ := (liftEquiv p).surjective P
  simp only [reducePoly, RingHom.comp_apply, RingEquiv.toRingHom_eq_coe,
    RingEquiv.coe_toRingHom, RingEquiv.symm_apply_apply]
  change (A.map _).coeff i = _
  rw [Polynomial.coeff_map]
  congr 1
  apply Subtype.ext
  change (A.coeff i : ℚ) = (A.map (pIntegers p).subtype).coeff i
  simp

lemma residue_prime_zero (p : ℕ) [Fact p.Prime] : (p : residueK p) = 0 := by
  rw [←map_natCast (IsLocalRing.residue (pIntegers p))]
  rw [IsLocalRing.residue_eq_zero_iff, IsLocalRing.mem_maximalIdeal, mem_nonunits_iff]
  apply Valuation.Integer.not_isUnit_iff_valuation_lt_one.mpr
  exact (Int.padicValuation_lt_one_iff (p:=p) (x:=(p : ℤ))).mpr (dvd_refl _)

lemma reducePoly_prime_mul (p : ℕ) [Fact p.Prime] (P : localPolys p) :
    reducePoly p ((p : localPolys p)*P) = 0 := by
  rw [map_mul, map_natCast, ← Polynomial.C_eq_natCast, residue_prime_zero, map_zero, zero_mul]

lemma denom_scaled_local (p : ℕ) [Fact p.Prime] (P : Polynomial ℚ) :
    Polynomial.C (coeffDen P : ℚ) * P ∈ localPolys p := by
  let D := coeffDen P
  change Polynomial.C (D : ℚ) * P ∈ _
  rw [P.as_sum_range_C_mul_X_pow, Finset.mul_sum]
  apply (localPolys p).sum_mem
  intro i hi
  rw [←mul_assoc, ←map_mul]
  apply (localPolys p).mul_mem _ ((localPolys p).pow_mem (x_local p) _)
  apply constant_local
  set a := P.coeff i
  have hd : a.den ∣ D := Finset.dvd_lcm hi
  obtain ⟨u,hu⟩ := hd
  have ha : (a.den : ℚ)*a = a.num := by
    have h := a.num_div_den
    exact (mul_comm _ _).trans ((eq_div_iff (by exact_mod_cast a.den_ne_zero)).mp h.symm)
  rw [hu,Nat.cast_mul,mul_right_comm,ha]
  exact Subring.mul_mem _ (intCast_mem _ _) (natCast_mem _ _)

lemma minimal_scaled_local (p : ℕ) [Fact p.Prime] (P : Polynomial ℚ) :
    (p : Polynomial ℚ)^((coeffDen P).factorization p) * P ∈ localPolys p := by
  let D := coeffDen P
  have hz : (D : ℚ) ≠ 0 := by exact_mod_cast coeffDen_ne_zero P
  have hu := constant_local p _ (valuation_clear p D (coeffDen_ne_zero P))
  have h := (localPolys p).mul_mem hu (denom_scaled_local p P)
  rw [←mul_assoc, ←map_mul] at h
  change Polynomial.C ((p : ℚ)^padicValNat p D/D * D) * P ∈ _ at h
  rwa [div_mul_cancel₀ _ hz, map_pow, Polynomial.C_eq_natCast, ←Nat.factorization_def _ (Fact.out : p.Prime)] at h

theorem exact_denom_of_nonzero_reduction (p k : ℕ) [Fact p.Prime] (P : Polynomial ℚ)
    (h : (p : Polynomial ℚ)^k * P ∈ localPolys p)
    (hne : reducePoly p ⟨_,h⟩ ≠ 0) : (coeffDen P).factorization p = k := by
  let v := (coeffDen P).factorization p
  have hupper : v≤k := by
    have h' := coeffDen_bound p P (p^k) (pow_ne_zero _ (Fact.out : p.Prime).ne_zero)
    rw [Nat.factorization_pow_self (Fact.out : p.Prime)] at h'
    apply h'; simpa using h
  by_contra! hbad
  have hv : v+1≤k := by dsimp [v] at *; omega
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le hv
  let A : localPolys p := ⟨_,minimal_scaled_local p P⟩
  have he : (⟨_,h⟩ : localPolys p) = (p : localPolys p)*(p^t*A) := by
    apply Subtype.ext
    change (p : Polynomial ℚ)^k * P = p*(p^t*(p^v*P))
    rw [ht,pow_add,pow_succ]; ring
  exact hne (he ▸ reducePoly_prime_mul p _)

lemma reducePoly_X (p : ℕ) [Fact p.Prime] :
    reducePoly p ⟨Polynomial.X,x_local p⟩ = Polynomial.X := by
  have he : (liftEquiv p) Polynomial.X = ⟨Polynomial.X,x_local p⟩ := by
    apply Subtype.ext
    change Polynomial.map (pIntegers p).subtype Polynomial.X = _
    simp
  rw [←he]
  simp [reducePoly]


end SquareFactorial
