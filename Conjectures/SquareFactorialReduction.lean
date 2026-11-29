import Conjectures.SquareFactorialBounds

/-!
Adapted from RoaringRagnar's Lean proof of the square-power factorial denominator formula
in LeftToSolve PR #91381 at revision ee47bc1f1c2544a736967c855269aa102d1bd958.
The proof credits the family argument in PR #89825. Apache License 2.0, copyright 2026
Guillaume Baud and the Left to Solve contributors. This edition divides the prerequisite
into modules and retains the lemmas needed for the prime-row corollaries.
-/

open Finset PowerSeries
open scoped PowerSeries

namespace SquareFactorial

open Polynomial in
lemma powerSum_degree_bound (e : ℕ) : (powerSum e).natDegree ≤ e+1 := by
  unfold powerSum
  apply natDegree_sum_le_of_forall_le
  intro i hi
  exact (natDegree_C_mul_le _ _).trans ((natDegree_X_pow_le _).trans (Nat.sub_le _ _))

lemma powerSum_top (e : ℕ) : (powerSum e).coeff (e+1) = 1/(e+1) := by
  unfold powerSum
  simp only [Polynomial.finsetSum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
  rw [Finset.sum_eq_single 0]
  · simp [bernoulli'_zero]
  · intro i hi hi0
    have hne : e+1-i ≠ e+1 := by omega
    simp [hne, Ne.symm hne]
  · intro h
    exact False.elim (h (mem_range.mpr (by omega)))

lemma block_degree_bound (j : ℕ) : (blockWeight j).natDegree ≤ 2*j+1 :=
  (Polynomial.natDegree_C_mul_le _ _).trans (powerSum_degree_bound _)

lemma block_top (j : ℕ) :
    (blockWeight j).coeff (2*j+1) = ((j : ℚ)*(2*j+1))⁻¹ := by
  rw [blockWeight, Polynomial.coeff_C_mul, powerSum_top]
  push_cast
  simp [one_div,mul_comm]

noncomputable def partitionWeight (u : Finset ℕ) (m : ℕ → ℕ) : Polynomial ℚ :=
  ∏ j ∈ u, blockWeight j^(m j) * Polynomial.C ((m j).factorial : ℚ)⁻¹

lemma partitionWeight_degree_bound (u : Finset ℕ) (m : ℕ → ℕ) :
    (partitionWeight u m).natDegree ≤ (∑ j ∈ u, (2*(j*m j)+m j)) := by
  unfold partitionWeight
  apply (Polynomial.natDegree_prod_le _ _).trans
  apply Finset.sum_le_sum
  intro j hj
  rw [mul_comm]
  refine (Polynomial.natDegree_C_mul_le _ _).trans
    ((Polynomial.natDegree_pow_le_of_le (m j) (block_degree_bound j)).trans ?_)
  exact le_of_eq (by ring)

lemma replacement_weight (u : Finset ℕ) (d : ℕ) (m : ℕ → ℕ) :
    d*(∑ j ∈ u, (j/d)*m j) + (∑ j ∈ u, (j%d)*m j) = ∑ j ∈ u, j*m j := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  rw [←mul_assoc, ←add_mul, add_comm, Nat.mod_add_div]

lemma replacement_amount (u : Finset ℕ) (d : ℕ) (m : ℕ → ℕ)
    (hd : 2≤d) (hu : ∀ j∈u, 0<j) :
    (∑ j∈u, m j) ≤ (∑ j∈u, (j/d)*m j) + (∑ j∈u, (j%d)*m j) := by
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro j hj
  rw [←add_mul]
  exact Nat.le_mul_of_pos_left _ (replaced_count (hu j hj) hd).1

lemma replacement_amount_strict (u : Finset ℕ) (d : ℕ) (m : ℕ → ℕ)
    (hd : 2≤d) (hu : ∀ j∈u, 0<j)
    (h : ∃ j : ℕ, j ∈ u ∧ 0 < m j ∧ j≠1 ∧ j≠d) :
    (∑ j∈u, m j) < (∑ j∈u, (j/d)*m j) + (∑ j∈u, (j%d)*m j) := by
  obtain ⟨j,hj,hm,h1,hdd⟩ := h
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_lt_sum
  · intro i hi
    rw [←add_mul]
    exact Nat.le_mul_of_pos_left _ (replaced_count (hu i hi) hd).1
  · refine ⟨j,hj,?_⟩
    rw [←add_mul]
    have hc := replaced_count (hu j hj) hd
    have hne : j/d+j%d≠1 := fun he => (hc.2.mp he).elim h1 hdd
    simpa using Nat.mul_lt_mul_of_pos_right (lt_of_le_of_ne hc.1 hne.symm) hm

def partitionPole (p : ℕ) (u : Finset ℕ) (k m : ℕ → ℕ) : ℕ :=
  ∑ j ∈ u, (k j*m j + padicValNat p (m j).factorial)

lemma replacement_pole (p d : ℕ) [Fact p.Prime] (u : Finset ℕ) (m : ℕ → ℕ)
    (hu : ∀ j∈u, 0<j) :
    let s := ∑ j∈u, (j/d)*m j
    let t := ∑ j∈u, (j%d)*m j
    partitionPole p u (fun j => j/d) m ≤ s + padicValNat p s.factorial + padicValNat p t.factorial := by
  dsimp [partitionPole]
  rw [Finset.sum_add_distrib, add_assoc]
  apply Nat.add_le_add_left
  apply replacement_factorial_bound
  intro j hj
  by_cases hd : j<d
  · exact Or.inr (Nat.le_mul_of_pos_left _ (by rw [Nat.mod_eq_of_lt hd]; exact hu j hj))
  · rcases Nat.eq_zero_or_pos d with rfl|hd0
    · exact Or.inr (by simpa using Nat.le_mul_of_pos_left (m j) (hu j hj))
    · exact Or.inl (Nat.le_mul_of_pos_left _ ((Nat.le_div_iff_mul_le hd0).2 (by omega)))

lemma replacement_pole_tight (p d n : ℕ) [Fact p.Prime]
    (hd : 0<d) (hdp : d≤p-1) (u : Finset ℕ) (m : ℕ → ℕ)
    (hu : ∀ j∈u, 0<j) (hn : ∑ j∈u, j*m j = n)
    (he : partitionPole p u (fun j => j/d) m = poleBudget p d n) :
    let s := ∑ j∈u, (j/d)*m j
    let t := ∑ j∈u, (j%d)*m j
    s + padicValNat p s.factorial + padicValNat p t.factorial = poleBudget p d n := by
  dsimp
  have hw := replacement_weight u d m
  rw [hn] at hw
  let s := ∑ j∈u, (j/d)*m j
  let t := ∑ j∈u, (j%d)*m j
  change d*s+t=n at hw
  change s + padicValNat p s.factorial + padicValNat p t.factorial = _
  have hlo := replacement_pole p d u m hu
  rw [he] at hlo
  refine le_antisymm ?_ hlo
  have hs : s≤n/d := (Nat.le_div_iff_mul_le hd).2 (by rw [Nat.mul_comm, ←hw]; omega)
  have hq := Nat.mod_add_div n d
  have hr := Nat.mod_lt n hd
  have hdsub : d*(n/d-s)=d*(n/d)-d*s := Nat.mul_sub ..
  have ht : t<d*(n/d-s+1) := by
    rw [Nat.mul_add, mul_one,hdsub]
    omega
  exact factorial_budget p d s t (n/d) hdp hs ht

end SquareFactorial


namespace SquareFactorial

noncomputable def normalizedFactorial (p m : ℕ) [Fact p.Prime] : localPolys p :=
  ⟨_,constant_local p _ (valuation_clear p m.factorial (Nat.factorial_ne_zero _))⟩

noncomputable def normalizedPartition (p : ℕ) [Fact p.Prime] (u : Finset ℕ)
    (k m : ℕ → ℕ) (hb : ∀ j∈u, scaledBlock p (k j) j ∈ localPolys p) : localPolys p :=
  u.attach.prod fun j =>
    (⟨_,hb j j.property⟩ : localPolys p)^(m j) * normalizedFactorial p (m j)

lemma normalizedFactorial_eq (p m : ℕ) [Fact p.Prime] :
    (normalizedFactorial p m : Polynomial ℚ) =
      Polynomial.C ((Nat.divMaxPow m.factorial p : ℚ)⁻¹) := by
  have hp : p.Prime := Fact.out
  have he : (p : ℚ)^padicValNat p m.factorial * (Nat.divMaxPow m.factorial p : ℚ) = m.factorial := by
    exact_mod_cast Nat.pow_padicValNat_mul_divMaxPow p m.factorial
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  change Polynomial.C ((p : ℚ)^padicValNat p m.factorial / m.factorial) = _
  rw [←he, div_mul_eq_div_div, div_self (pow_ne_zero _ hp0), one_div]

lemma normalizedPartition_eq (p : ℕ) [Fact p.Prime] (u : Finset ℕ)
    (k m : ℕ → ℕ) (hb : ∀ j∈u, scaledBlock p (k j) j ∈ localPolys p) :
    (normalizedPartition p u k m hb : Polynomial ℚ) =
      (p : Polynomial ℚ)^(partitionPole p u k m) * partitionWeight u m := by
  change ((localPolys p).subtype (normalizedPartition p u k m hb)) = _
  unfold normalizedPartition partitionPole partitionWeight
  rw [map_prod]
  rw [← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
  rw [← Finset.prod_attach u]
  apply Finset.prod_congr rfl
  intro j hj
  simp only [map_mul,map_pow]
  change (scaledBlock p (k j) j)^(m j) * Polynomial.C ((p : ℚ)^padicValNat p (m j).factorial /
    (m j).factorial) = _
  rw [scaledBlock_eq, mul_pow, ←pow_mul, div_eq_mul_inv, map_mul,map_pow,
    Polynomial.C_eq_natCast, pow_add]
  ring

lemma residue_from_pole (p : ℕ) [Fact p.Prime] (u : Finset ℕ) (k m : ℕ → ℕ)
    (hb : ∀ j∈u, scaledBlock p (k j) j ∈ localPolys p)
    (e : ℕ) (he : partitionPole p u k m ≤ e) :
    ∃ h : (p : Polynomial ℚ)^e * partitionWeight u m ∈ localPolys p,
      reducePoly p ⟨_,h⟩ =
        if e = partitionPole p u k m then reducePoly p (normalizedPartition p u k m hb) else 0 := by
  classical
  have hv := normalizedPartition_eq p u k m hb
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le he
  let A := normalizedPartition p u k m hb
  let B := (p : localPolys p)^t*A
  have heq : (B : Polynomial ℚ) = (p : Polynomial ℚ)^e*partitionWeight u m := by
    change (p : Polynomial ℚ)^t * (A : Polynomial ℚ) = _
    rw [hv, ht, pow_add]; ring
  refine ⟨heq ▸ B.property,?_⟩
  have hB : (⟨_,heq ▸ B.property⟩ : localPolys p)=B := Subtype.ext heq.symm
  rw [hB]
  cases t with
  | zero => simp [B,A,ht]
  | succ t =>
    have hne : e ≠ partitionPole p u k m := by omega
    rw [if_neg hne]
    change reducePoly p ((p : localPolys p)^(t+1)*A) = 0
    rw [pow_succ', mul_assoc, reducePoly_prime_mul]

lemma reducePoly_degree_bound (p : ℕ) [Fact p.Prime] (P : localPolys p) :
    (reducePoly p P).natDegree ≤ P.val.natDegree := by
  apply Polynomial.natDegree_le_iff_coeff_eq_zero.mpr
  intro i hi
  rw [reducePoly_coeff]
  have hz : (⟨P.val.coeff i,local_coeff p P.property i⟩ : pIntegers p) = 0 :=
    Subtype.ext (Polynomial.coeff_eq_zero_of_natDegree_lt hi)
  rw [hz,map_zero]

lemma scalar_inverse_residue_nonzero (p n : ℕ) [Fact p.Prime] (hn : ¬p ∣ n)
    (h : (n : ℚ)⁻¹ ∈ pIntegers p) :
    IsLocalRing.residue (pIntegers p) ⟨(n : ℚ)⁻¹,h⟩ ≠ 0 := by
  intro hz
  have hval := Valuation.Integer.not_isUnit_iff_valuation_lt_one.mp
    ((IsLocalRing.mem_maximalIdeal _).mp ((IsLocalRing.residue_eq_zero_iff _).mp hz))
  have hu : Rat.padicValuation p (n : ℚ) = 1 := by
    exact (Int.padicValuation_eq_one_iff (p:=p) (x:=(n : ℤ))).mpr (by exact_mod_cast hn)
  change Rat.padicValuation p ((n : ℚ)⁻¹) < 1 at hval
  rw [map_inv₀,hu,inv_one] at hval
  exact (lt_irrefl 1) hval

end SquareFactorial


namespace SquareFactorial

def twoPart (i j a b k : ℕ) : ℕ := if k=i then a else if k=j then b else 0

lemma twoPart_prod {M : Type*} [CommMonoid M] (u : Finset ℕ) (i j a b : ℕ)
    (hij : i≠j) (hi : a≠0 → i∈u) (hj : b≠0 → j∈u)
    (f : ℕ → ℕ → M) (hf : ∀ k, f k 0 = 1) :
    (∏ k ∈ u, f k (twoPart i j a b k)) = f i a * f j b := by
  classical
  calc
    (∏ k ∈ u, f k (twoPart i j a b k)) =
        ∏ k∈u, ((if k=i then f i a else 1) * (if k=j then f j b else 1)) := by
      apply Finset.prod_congr rfl
      intro k hk
      by_cases hki : k=i
      · subst k; simp [twoPart,hij]
      by_cases hkj : k=j
      · subst k; simp [twoPart,hij.symm]
      · simp [twoPart,hki,hkj,hf]
    _ = _ := by
      rw [Finset.prod_mul_distrib,Finset.prod_ite_eq',Finset.prod_ite_eq']
      split_ifs with h₁ h₂ h₂ <;> simp_all

lemma twoPart_sum {M : Type*} [AddCommMonoid M] (u : Finset ℕ) (i j a b : ℕ)
    (hij : i≠j) (hi : a≠0 → i∈u) (hj : b≠0 → j∈u)
    (f : ℕ → ℕ → M) (hf : ∀ k, f k 0 = 0) :
    (∑ k ∈ u, f k (twoPart i j a b k)) = f i a + f j b :=
  twoPart_prod (M:=Multiplicative M) u i j a b hij hi hj f hf

lemma pure_replacement (u : Finset ℕ) (d : ℕ) (m : ℕ → ℕ)
    (hd : 2≤d) (hsupport : ∀ j, j∉u → m j=0)
    (hpure : ∀ j∈u, j≠1 → j≠d → m j=0) :
    m = twoPart d 1 (∑ j∈u, (j/d)*m j) (∑ j∈u, (j%d)*m j) := by
  have hf : m = twoPart d 1 (m d) (m 1) := by
    funext j
    by_cases hjd : j=d
    · subst j; simp [twoPart]
    by_cases hj1 : j=1
    · subst j; simp [twoPart,show 1≠d by omega]
    · by_cases hj : j∈u
      · simp [twoPart,hjd,hj1,hpure j hj hj1 hjd]
      · simp [twoPart,hjd,hj1,hsupport j hj]
  have hdu : m d ≠ 0 → d∈u := fun h => not_not.mp (mt (hsupport d) h)
  have h1u : m 1 ≠ 0 → 1∈u := fun h => not_not.mp (mt (hsupport 1) h)
  have ha : (∑ j∈u, (j/d)*m j)=m d := by
    conv_lhs => arg 2; intro j; rw [congrFun hf j]
    rw [twoPart_sum u d 1 (m d) (m 1) (by omega) hdu h1u (fun j x => j/d*x) (by simp)]
    simp [Nat.div_self (by omega : 0<d),Nat.div_eq_of_lt (by omega : 1<d)]
  have hb : (∑ j∈u, (j%d)*m j)=m 1 := by
    conv_lhs => arg 2; intro j; rw [congrFun hf j]
    rw [twoPart_sum u d 1 (m d) (m 1) (by omega) hdu h1u (fun j x => j%d*x) (by simp)]
    simp [Nat.mod_eq_of_lt (by omega : 1<d)]
  rwa [ha,hb]

lemma tight_twoPart_exists (p d n : ℕ) [Fact p.Prime] (hd : 0<d) (hdp : d≤p-1) :
    ∃ s≤n/d, s + padicValNat p s.factorial + padicValNat p (n-d*s).factorial = poleBudget p d n := by
  refine ⟨n/d,le_rfl,?_⟩
  have he : n-d*(n/d) = n%d := by
    have hm := Nat.mod_add_div n d
    omega
  have hp : p.Prime := Fact.out
  have hunit : ¬p ∣ (n%d).factorial :=
    fun h => (not_le.mpr (by have := Nat.mod_lt n hd; omega)) (hp.dvd_factorial.mp h)
  rw [he, padicValNat.eq_zero_of_not_dvd hunit, add_zero, poleBudget]

lemma large_prime_degree_isolation (p d n : ℕ) [Fact p.Prime]
    (hd : 2≤d) (hdp : d≤p-1)
    (u : Finset ℕ) (m : ℕ → ℕ) (hsupport : ∀ j, j∉u → m j=0)
    (hpos : ∀ j∈u, 0<j) (hn : ∑ j∈u, j*m j=n)
    (he : partitionPole p u (fun j=>j/d) m = poleBudget p d n) :
    let s := Nat.find (tight_twoPart_exists p d n (by omega) hdp)
    m = twoPart d 1 s (n-d*s) ∨
      (partitionWeight u m).natDegree < 2*n+s+(n-d*s) := by
  dsimp only
  let s := Nat.find (tight_twoPart_exists p d n (by omega) hdp)
  let a := ∑ j∈u, (j/d)*m j
  let b := ∑ j∈u, (j%d)*m j
  change m = twoPart d 1 s (n-d*s) ∨
    (partitionWeight u m).natDegree < 2*n+s+(n-d*s)
  have hwt : d*a+b=n := by simpa [a,b,hn] using replacement_weight u d m
  have hat : a≤n/d := (Nat.le_div_iff_mul_le (by omega : 0<d)).2 (by rw [mul_comm,←hwt]; omega)
  have hb : b=n-d*a := by omega
  have hav := replacement_pole_tight p d n (by omega) hdp u m hpos hn he
  change a + padicValNat p a.factorial + padicValNat p b.factorial = _ at hav
  have hsa : s≤a := by
    apply Nat.find_min'
    exact ⟨hat,hb ▸ hav⟩
  have hsum : (partitionWeight u m).natDegree ≤ 2*n+(∑ j∈u,m j) := by
    simpa only [Finset.sum_add_distrib, ←Finset.mul_sum, hn] using partitionWeight_degree_bound u m
  have hcount : (∑ j∈u,m j) ≤ a+b := replacement_amount u d m hd hpos
  have hsd : d*s ≤ n := by
    have h := Nat.mul_le_mul_left d hsa
    omega
  by_cases hlt : s<a
  · have hdiff : a-s<d*(a-s) :=
      lt_mul_of_one_lt_left (by omega) (by omega)
    rw [Nat.mul_sub] at hdiff
    exact Or.inr (by omega)
  have hsa' : a=s := by omega
  have heqwt : d*a=d*s := congrArg (d*·) hsa'
  by_cases h : ∃ j : ℕ, j ∈ u ∧ 0 < m j ∧ j≠1 ∧ j≠d
  · have hc : (∑ j∈u,m j) < a+b := replacement_amount_strict u d m hd hpos h
    exact Or.inr (by omega)
  · have hz : ∀ j∈u, j≠1 → j≠d → m j=0 := by
      intro j hj h1 h2
      by_contra! hn
      exact h ⟨j,hj,by omega,h1,h2⟩
    have heq := pure_replacement u d m hd hsupport hz
    change m=twoPart d 1 a b at heq
    rw [heq,hb,hsa']
    exact Or.inl rfl

end SquareFactorial


namespace SquareFactorial

lemma local_powerScalar_mul (p e : ℕ) [Fact p.Prime] (P : Polynomial ℚ) :
    ((p : Polynomial ℚ)^e * P).natDegree ≤ P.natDegree := by
  rw [←Polynomial.C_eq_natCast,←map_pow]
  exact Polynomial.natDegree_C_mul_le _ _

lemma scaledBlock_top (p e j : ℕ) :
    (scaledBlock p e j).coeff (2*j+1) = (p : ℚ)^e * ((j : ℚ)*(2*j+1))⁻¹ := by
  rw [scaledBlock_eq,←Polynomial.C_eq_natCast,←map_pow, Polynomial.coeff_C_mul,block_top]

lemma scaledBlock_degree_bound (p e j : ℕ) [Fact p.Prime]
    (hb : scaledBlock p e j ∈ localPolys p) :
    (reducePoly p ⟨_,hb⟩).natDegree ≤ 2*j+1 := by
  refine (reducePoly_degree_bound p ⟨_,hb⟩).trans ?_
  change (scaledBlock p e j).natDegree ≤ _
  rw [scaledBlock_eq]
  exact (local_powerScalar_mul p e _).trans (block_degree_bound j)

lemma scaledBlock_degree_exact (p e j n : ℕ) [Fact p.Prime]
    (hb : scaledBlock p e j ∈ localPolys p)
    (hn : ¬p ∣ n) (ht : (p : ℚ)^e * ((j : ℚ)*(2*j+1))⁻¹ = (n : ℚ)⁻¹) :
    (reducePoly p ⟨_,hb⟩).natDegree = 2*j+1 := by
  refine le_antisymm (scaledBlock_degree_bound p e j hb) (Polynomial.le_natDegree_of_ne_zero ?_)
  rw [reducePoly_coeff]
  have h := scalar_inverse_residue_nonzero p n hn (inv_local p n hn)
  convert h using 2
  apply Subtype.ext
  exact (scaledBlock_top p e j).trans ht

lemma residue_normalizedFactorial (p m : ℕ) [Fact p.Prime] :
    ∃ a : residueK p, a≠0 ∧ reducePoly p (normalizedFactorial p m) = Polynomial.C a := by
  let n := Nat.divMaxPow m.factorial p
  have hn : ¬p ∣ n := Nat.not_dvd_divMaxPow (Fact.out : p.Prime).one_lt (Nat.factorial_ne_zero _)
  let a : pIntegers p := ⟨_,inv_local p n hn⟩
  have he : (normalizedFactorial p m) = liftEquiv p (Polynomial.C a) := by
    apply Subtype.ext
    rw [normalizedFactorial_eq]
    change Polynomial.C ((n : ℚ)⁻¹) = (Polynomial.C a).map (pIntegers p).subtype
    simp [a]
  refine ⟨IsLocalRing.residue _ a,scalar_inverse_residue_nonzero p n hn _,?_⟩
  rw [he]
  simp [reducePoly]

lemma reduce_normalizedPartition (p : ℕ) [Fact p.Prime] (u : Finset ℕ)
    (k m : ℕ → ℕ) (hb : ∀ j, scaledBlock p (k j) j ∈ localPolys p) :
    reducePoly p (normalizedPartition p u k m (fun j _ => hb j)) =
      ∏ j ∈ u, (reducePoly p ⟨_,hb j⟩)^(m j) * reducePoly p (normalizedFactorial p (m j)) := by
  unfold normalizedPartition
  rw [map_prod,← Finset.prod_attach u (fun j : ℕ =>
    (reducePoly p ⟨_,hb j⟩)^(m j) * reducePoly p (normalizedFactorial p (m j)))]
  simp only [map_mul,map_pow]

lemma scaledBlock_zero_index (p e : ℕ) [Fact p.Prime] :
    scaledBlock p e 0 ∈ localPolys p := by
  simp [scaledBlock]

lemma twoPart_residue_degree (p : ℕ) [Fact p.Prime] (u : Finset ℕ) (k : ℕ → ℕ)
    (hb : ∀ j, scaledBlock p (k j) j ∈ localPolys p)
    (i j a b : ℕ) (hij : i≠j) (hi : a≠0 → i∈u) (hj : b≠0 → j∈u)
    (hni : reducePoly p ⟨_,hb i⟩≠0) (hnj : reducePoly p ⟨_,hb j⟩≠0) :
    let R := reducePoly p (normalizedPartition p u k (twoPart i j a b) (fun l _ => hb l))
    R ≠ 0 ∧ R.natDegree =
      a*(reducePoly p ⟨_,hb i⟩).natDegree + b*(reducePoly p ⟨_,hb j⟩).natDegree := by
  dsimp only
  rw [reduce_normalizedPartition, twoPart_prod u i j a b hij hi hj
    (fun l c => (reducePoly p ⟨_,hb l⟩)^c * reducePoly p (normalizedFactorial p c))]
  · obtain ⟨c,hc,hC⟩ := residue_normalizedFactorial p a
    obtain ⟨d,hd,hD⟩ := residue_normalizedFactorial p b
    rw [hC,hD]
    constructor
    · exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hni) (Polynomial.C_ne_zero.mpr hc))
        (mul_ne_zero (pow_ne_zero _ hnj) (Polynomial.C_ne_zero.mpr hd))
    · rw [Polynomial.natDegree_mul (mul_ne_zero (pow_ne_zero _ hni) (Polynomial.C_ne_zero.mpr hc))
        (mul_ne_zero (pow_ne_zero _ hnj) (Polynomial.C_ne_zero.mpr hd))]
      rw [Polynomial.natDegree_mul_C_of_isUnit (isUnit_iff_ne_zero.mpr hc),
        Polynomial.natDegree_mul_C_of_isUnit (isUnit_iff_ne_zero.mpr hd)]
      simp only [Polynomial.natDegree_pow]
  · intro l
    have h : normalizedFactorial p 0 = 1 := by
      apply Subtype.ext
      simp [normalizedFactorial]
    simp only [pow_zero, h, map_one, mul_one]

end SquareFactorial
