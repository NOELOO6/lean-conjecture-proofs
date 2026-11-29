import Conjectures.SquareFactorialReduction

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

lemma large_prime_block_degrees (p d : ℕ) [Fact p.Prime] (hp : 5≤p) (hd : 2*d+1=p) :
    (reducePoly p ⟨_,odd_square_block p d 1 (by omega) hd (by decide)⟩).natDegree = 3 ∧
    (reducePoly p ⟨_,odd_square_block p d d (by omega) hd (by omega)⟩).natDegree = 2*d+1 := by
  have hd0 : 0<d := by omega
  constructor
  · have hdiv : 1/d=0 := Nat.div_eq_of_lt (by omega)
    simp only [hdiv]
    exact scaledBlock_degree_exact p 0 1 3 _
      (Nat.not_dvd_of_pos_of_lt (by decide) (by omega)) (by norm_num)
  · simp only [Nat.div_self hd0]
    have hp0 : (p:ℚ) ≠ 0 := by exact_mod_cast (Fact.out : p.Prime).ne_zero
    apply scaledBlock_degree_exact p 1 d d _ (Nat.not_dvd_of_pos_of_lt hd0 (by omega))
    rw [show 2*(d:ℚ)+1 = p by exact_mod_cast hd,pow_one]
    field_simp

end SquareFactorial


namespace SquareFactorial

noncomputable def squarePartition (n : ℕ) (l : ℕ →₀ ℕ) : Polynomial ℚ :=
  ∏ j ∈ Icc 1 n, if j ∣ l j then blockWeight j^(l j/j) *
    algebraMap ℚ (Polynomial ℚ) (1/(l j/j).factorial) else 0

lemma squarePartition_eq (n : ℕ) (l : ℕ →₀ ℕ) (h : ∀ j∈Icc 1 n, j∣l j) :
    squarePartition n l = partitionWeight (Icc 1 n) (fun j => l j/j) := by
  unfold squarePartition partitionWeight
  apply Finset.prod_congr rfl
  intro j hj
  simp [h j hj, Polynomial.algebraMap_eq, one_div]

lemma squarePartition_zero (n : ℕ) (l : ℕ →₀ ℕ) (h : ¬∀ j∈Icc 1 n, j∣l j) :
    squarePartition n l = 0 := by
  push Not at h
  obtain ⟨j,hj,h⟩ := h
  exact Finset.prod_eq_zero hj (if_neg h)

lemma squarePartition_multiplicities (n : ℕ) (l : ℕ →₀ ℕ)
    (hl : l ∈ (Icc 1 n).finsuppAntidiag n) (h : ∀ j∈Icc 1 n, j∣l j) :
    (∑ j∈Icc 1 n, j*(l j/j)) = n ∧ ∀ j, j∉Icc 1 n → l j/j=0 := by
  have hsum := (Finset.mem_finsuppAntidiag.mp hl).1
  refine ⟨?_,?_⟩
  · convert hsum using 1
    exact Finset.sum_congr rfl fun j hj => Nat.mul_div_cancel' (h j hj)
  · intro j hj
    have hz : l j=0 := Finsupp.notMem_support_iff.mp fun hmem =>
      hj ((Finset.mem_finsuppAntidiag.mp hl).2 hmem)
    simp [hz]

lemma squarePartition_inj (n : ℕ) (a b : ℕ →₀ ℕ)
    (ha : a ∈ (Icc 1 n).finsuppAntidiag n) (hb : b ∈ (Icc 1 n).finsuppAntidiag n)
    (had : ∀ j∈Icc 1 n, j∣a j) (hbd : ∀ j∈Icc 1 n, j∣b j)
    (he : (fun j => a j/j) = fun j => b j/j) : a=b := by
  ext j
  by_cases hj : j∈Icc 1 n
  · calc
      a j = j*(a j/j) := (Nat.mul_div_cancel' (had j hj)).symm
      _ = j*(b j/j) := congrArg (j*·) (congrFun he j)
      _ = b j := Nat.mul_div_cancel' (hbd j hj)
  · have hz (l : ℕ →₀ ℕ) (hl : l ∈ (Icc 1 n).finsuppAntidiag n) : l j=0 :=
      Finsupp.notMem_support_iff.mp fun hm => hj ((Finset.mem_finsuppAntidiag.mp hl).2 hm)
    rw [hz a ha,hz b hb]

lemma twoPart_mem (d n a b : ℕ) (hd : 2≤d) (hw : d*a+b=n) :
    (a≠0 → d ∈ Icc 1 n) ∧ (b≠0 → 1 ∈ Icc 1 n) := by
  constructor
  · intro ha
    have hl := Nat.le_mul_of_pos_right d (Nat.pos_of_ne_zero ha)
    exact mem_Icc.mpr ⟨by omega,by omega⟩
  · intro hb
    exact mem_Icc.mpr ⟨le_rfl,by omega⟩

lemma realize_twoPart (d n a b : ℕ) (hd : 2≤d) (hw : d*a+b=n) :
    ∃ l ∈ (Icc 1 n).finsuppAntidiag n,
      (∀ j∈Icc 1 n, j∣l j) ∧ (fun j => l j/j) = twoPart d 1 a b := by
  classical
  obtain ⟨ha,hb⟩ := twoPart_mem d n a b hd hw
  let m := twoPart d 1 a b
  have hs : ∀ j, j*m j≠0 → j∈Icc 1 n := by
    intro j hj
    by_cases h : j=d
    · subst j; apply ha; intro h; simp [m,twoPart,h] at hj
    by_cases h1 : j=1
    · subst j; apply hb; intro hh; simp [m,twoPart,h,hh] at hj
    · simp [m,twoPart,h,h1] at hj
  refine ⟨Finsupp.onFinset (Icc 1 n) (fun j => j*m j) hs, ?_, ?_, ?_⟩
  · apply Finset.mem_finsuppAntidiag.mpr
    refine ⟨?_,Finsupp.support_onFinset_subset⟩
    change (∑ j∈Icc 1 n, j*(twoPart d 1 a b j)) = n
    rw [twoPart_sum (Icc 1 n) d 1 a b (by omega) ha hb (fun j c => j*c) (by simp),one_mul,hw]
  · intro j hj
    exact dvd_mul_right j (m j)
  · funext j
    change (j*m j)/j = m j
    rcases Nat.eq_zero_or_pos j with rfl|h
    · simp [m,twoPart,show 0≠d by omega]
    · rw [Nat.mul_div_cancel_left _ h]

lemma twoPart_pole (p d n a b : ℕ) (hd : 2≤d) (hw : d*a+b=n) :
    partitionPole p (Icc 1 n) (fun j => j/d) (twoPart d 1 a b) =
      a + padicValNat p a.factorial + padicValNat p b.factorial := by
  obtain ⟨ha,hb⟩ := twoPart_mem d n a b hd hw
  unfold partitionPole
  rw [twoPart_sum _ d 1 a b (by omega) ha hb
    (fun j c => (j/d)*c + padicValNat p c.factorial) (by simp)]
  simp [Nat.div_self (by omega : 0<d),Nat.div_eq_of_lt (by omega : 1<d)]

lemma normalized_upper_sum (p d n : ℕ) [Fact p.Prime]
    (hd : 0<d) (hdp : d≤p-1) (hb : ∀ j, 0<j → scaledBlock p (j/d) j ∈ localPolys p)
    (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j k : ℕ, (Q (j+1)).eval (k : ℚ) =
      ∑ i ∈ Icc 1 k, (i : ℚ)^2 * (Q j).eval (i : ℚ)) :
    ∃ h : (p : Polynomial ℚ)^(poleBudget p d n)*Q n ∈ localPolys p,
      reducePoly p ⟨_,h⟩ = ∑ l ∈ ((Icc 1 n).finsuppAntidiag n).attach,
        reducePoly p ⟨_,partition_local p d n hd hdp hb l l.property⟩ := by
  let A := ((Icc 1 n).finsuppAntidiag n).attach.sum fun l =>
      (⟨_,partition_local p d n hd hdp hb l l.property⟩ : localPolys p)
  have hA : (A : Polynomial ℚ) = (p : Polynomial ℚ)^(poleBudget p d n)*Q n := by
    change (localPolys p).subtype A = _
    unfold A
    rw [map_sum,squareExpansion Q h0 hQ n,Finset.mul_sum]
    change (∑ l ∈ ((Icc 1 n).finsuppAntidiag n).attach,
      (p : Polynomial ℚ)^(poleBudget p d n)*squarePartition n l.val) =
      ∑ l ∈ (Icc 1 n).finsuppAntidiag n,
      (p : Polynomial ℚ)^(poleBudget p d n)*squarePartition n l
    exact Finset.sum_attach _ (fun l => (p : Polynomial ℚ)^(poleBudget p d n)*squarePartition n l)
  refine ⟨hA ▸ A.property,?_⟩
  have he : (⟨_,hA ▸ A.property⟩ : localPolys p) = A := Subtype.ext hA.symm
  rw [he]
  exact map_sum _ _ _

end SquareFactorial

namespace SquareFactorial

lemma squarePartition_scaled_residue (p d n : ℕ) [Fact p.Prime]
    (hd : 0<d) (hdp : d≤p-1)
    (hb : ∀ j, 0<j → scaledBlock p (j/d) j ∈ localPolys p)
    (k : ℕ → ℕ) (hk : ∀ j, scaledBlock p (k j) j ∈ localPolys p)
    (l : ℕ →₀ ℕ) (hl : l ∈ (Icc 1 n).finsuppAntidiag n)
    (hgood : ∀ j∈Icc 1 n, j∣l j)
    (hle : partitionPole p (Icc 1 n) k (fun j => l j/j) ≤ poleBudget p d n) :
    reducePoly p ⟨_,partition_local p d n hd hdp hb l hl⟩ =
      if poleBudget p d n = partitionPole p (Icc 1 n) k (fun j => l j/j)
      then reducePoly p (normalizedPartition p (Icc 1 n) k (fun j => l j/j) (fun j _ => hk j))
      else 0 := by
  obtain ⟨h,he⟩ := residue_from_pole p (Icc 1 n) k (fun j => l j/j)
    (fun j _ => hk j) (poleBudget p d n) hle
  have hc : (⟨_,partition_local p d n hd hdp hb l hl⟩ : localPolys p) =
      ⟨_,h⟩ := Subtype.ext (congrArg ((p : Polynomial ℚ)^(poleBudget p d n) * ·)
        (squarePartition_eq n l hgood))
  exact hc.symm ▸ he

theorem large_prime_denom_exact (p d : ℕ) [Fact p.Prime] (hp : 5≤p)
    (hd : 2*d+1=p)
    (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j k : ℕ, (Q (j+1)).eval (k : ℚ) =
      ∑ i ∈ Icc 1 k, (i : ℚ)^2 * (Q j).eval (i : ℚ)) (n : ℕ) :
    (coeffDen (Q n)).factorization p = poleBudget p d n := by
  classical
  have hd2 : 2≤d := by omega
  have hd0 : 0<d := by omega
  have hdp : d≤p-1 := by omega
  have hb (j : ℕ) (hj : 0<j) := odd_square_block p d j (by omega) hd hj
  let k := fun j => j/d
  have hk (j : ℕ) : scaledBlock p (k j) j ∈ localPolys p := by
    rcases Nat.eq_zero_or_pos j with rfl|hj
    · exact scaledBlock_zero_index _ _
    · exact hb j hj
  obtain ⟨hQloc,hQsum⟩ := normalized_upper_sum p d n hd0 hdp hb Q h0 hQ
  apply exact_denom_of_nonzero_reduction p _ (Q n) hQloc
  rw [hQsum]
  let s := Nat.find (tight_twoPart_exists p d n hd0 hdp)
  let t := n-d*s
  let D := 2*n+s+t
  have hspec : s≤n/d ∧ s + padicValNat p s.factorial + padicValNat p t.factorial =
      poleBudget p d n := Nat.find_spec (tight_twoPart_exists p d n hd0 hdp)
  have hwt : d*s+t=n := Nat.add_sub_of_le (by
    rw [Nat.mul_comm]
    exact (Nat.le_div_iff_mul_le hd0).mp hspec.1)
  obtain ⟨v,hv,hvdiv,hvm⟩ := realize_twoPart d n s t hd2 hwt
  let V : {l // l ∈ (Icc 1 n).finsuppAntidiag n} := ⟨v,hv⟩
  let R (l : {l // l ∈ (Icc 1 n).finsuppAntidiag n}) :=
    reducePoly p ⟨_,partition_local p d n hd0 hdp hb l l.property⟩
  have hR (l : {l // l ∈ (Icc 1 n).finsuppAntidiag n})
      (hgood : ∀ j∈Icc 1 n, j∣l.val j) :
      R l = if poleBudget p d n = partitionPole p (Icc 1 n) k (fun j => l.val j/j)
        then reducePoly p (normalizedPartition p (Icc 1 n) k (fun j => l.val j/j) (fun j _ => hk j))
        else 0 := by
    have hwt := (squarePartition_multiplicities n l l.property hgood).1
    apply squarePartition_scaled_residue p d n hd0 hdp hb k hk l l.property hgood
    simpa only [partitionPole,k,id_eq,hwt] using
      partition_budget p d hd0 hdp (Icc 1 n) id (fun j => l.val j/j) (fun j hj => (mem_Icc.mp hj).1)
  have htop : (R V).coeff D ≠ 0 := by
    have hspec' := (twoPart_pole p d n s t hd2 hwt).trans hspec.2
    have hRV := hR V hvdiv
    change R V = _ at hRV
    dsimp only [V] at hRV
    rw [hvm] at hRV
    change partitionPole p (Icc 1 n) k (twoPart d 1 s t) = poleBudget p d n at hspec'
    rw [if_pos hspec'.symm] at hRV
    obtain ⟨hs,ht⟩ := twoPart_mem d n s t hd2 hwt
    obtain ⟨h1,hdg⟩ := large_prime_block_degrees p d hp hd
    change (reducePoly p ⟨_,hk 1⟩).natDegree = 3 at h1
    change (reducePoly p ⟨_,hk d⟩).natDegree = 2*d+1 at hdg
    have hn1 : reducePoly p ⟨_,hk 1⟩ ≠ 0 := by intro hz; simp [hz] at h1
    have hnd : reducePoly p ⟨_,hk d⟩ ≠ 0 := by intro hz; simp [hz] at hdg
    obtain ⟨hne,hdeg⟩ := twoPart_residue_degree p (Icc 1 n) k hk d 1 s t (by omega) hs ht hnd hn1
    rw [hdg,h1] at hdeg
    have hD : s*(2*d+1)+t*3 = D := by
      dsimp [D]
      rw [←hwt]
      ring
    rw [hD] at hdeg
    rw [hRV,←hdeg,Polynomial.coeff_natDegree]
    exact Polynomial.leadingCoeff_ne_zero.mpr hne
  suffices hcoeff : (∑ l ∈ ((Icc 1 n).finsuppAntidiag n).attach, R l).coeff D ≠ 0 by
    intro hz
    apply hcoeff
    simpa only [R,Polynomial.coeff_zero] using congrArg (fun P : Polynomial (residueK p) => P.coeff D) hz
  simp only [Polynomial.finsetSum_coeff]
  change (∑ l∈((Icc 1 n).finsuppAntidiag n).attach, (R l).coeff D) ≠ 0
  rw [Finset.sum_eq_single_of_mem V (Finset.mem_attach _ _)]; exact htop
  intro l hl hne
  by_cases hgood : ∀ j∈Icc 1 n, j∣l.val j
  · rw [hR l hgood]
    split_ifs with he
    · have ⟨hn,hsupp⟩ := squarePartition_multiplicities n l l.property hgood
      rcases large_prime_degree_isolation p d n hd2 hdp (Icc 1 n) (fun j => l.val j/j)
          hsupp (fun j hj => (mem_Icc.mp hj).1) hn he.symm with hcanon | hlt
      · exact False.elim (hne (Subtype.ext (squarePartition_inj n l v l.property hv hgood hvdiv (hcanon.trans hvm.symm))))
      · apply Polynomial.coeff_eq_zero_of_natDegree_lt
        refine lt_of_le_of_lt ((reducePoly_degree_bound p _).trans ?_) hlt
        rw [normalizedPartition_eq]
        exact local_powerScalar_mul _ _ _
    · simp
  · have hr : (⟨_,partition_local p d n hd0 hdp hb l l.property⟩ : localPolys p)=0 := by
      apply Subtype.ext
      change (p : Polynomial ℚ)^(poleBudget p d n)*squarePartition n l=0
      rw [squarePartition_zero n l hgood,mul_zero]
    change (reducePoly p ⟨_,partition_local p d n hd0 hdp hb l l.property⟩).coeff D = 0
    rw [hr,map_zero,Polynomial.coeff_zero]

end SquareFactorial
