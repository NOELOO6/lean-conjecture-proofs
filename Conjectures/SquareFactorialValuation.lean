import Conjectures.SquareFactorialLargePrime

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
private lemma factorialVal_sum {ι : Type*} (p : ℕ) [Fact p.Prime] (s : Finset ι) (w : ι → ℕ) :
    (∑ i∈s, padicValNat p (w i).factorial) ≤ padicValNat p (∑ i∈s,w i).factorial := by
  classical
  induction s using Finset.induction with
  | empty => simp
  | insert i s hi ih =>
    rw [sum_insert hi,sum_insert hi]
    exact (Nat.add_le_add_left ih _).trans (factorialVal_add_le p _ _)

/-- For any partition containing a part of size at least two, its multiplicity factorials
have strictly smaller total binary valuation than the factorial of its weight. -/
theorem dyadic_nontrivial_partition (s : Finset ℕ) (m : ℕ → ℕ)
    (hs : ∀ j∈s, 0<j) (ht : ∃ j : ℕ, j∈s ∧ 2≤j ∧ 0 < m j) :
    (∑ j∈s, padicValNat 2 (m j).factorial) <
      padicValNat 2 (∑ j∈s, j*m j).factorial := by
  obtain ⟨j,hj,hj2,hm⟩ := ht
  refine lt_of_lt_of_le ?_ (factorialVal_sum 2 s (fun j => j*m j))
  apply Finset.sum_lt_sum
  · intro i hi
    exact factorial_valuation_mono 2 (Nat.le_mul_of_pos_left _ (hs i hi))
  · refine ⟨j,hj,?_⟩
    have hval := factorial_valuation_mono 2 (Nat.mul_le_mul_right (m j) hj2)
    rw [padicValNat_factorial_mul] at hval
    omega


end SquareFactorial


namespace SquareFactorial

local instance threePrimeWork : Fact (Nat.Prime 3) := ⟨by decide⟩

lemma square_denom_at_one_exact (p : ℕ) [Fact p.Prime] (k : ℕ → ℕ)
    (hk1 : k 1=1) (hb : ∀ j, 0<j → scaledBlock p j j ∈ localPolys p)
    (hk : ∀ j, scaledBlock p (k j) j ∈ localPolys p)
    (hunit : reducePoly p ⟨_,hk 1⟩ ≠ 0)
    (hbudget : ∀ (u : Finset ℕ) (m : ℕ → ℕ), (∀ j∈u,0<j) →
      partitionPole p u k m ≤ poleBudget p 1 (∑ j∈u,j*m j))
    (hstrict : ∀ (u : Finset ℕ) (m : ℕ → ℕ), (∀ j∈u,0<j) →
      (∃ j : ℕ, j∈u ∧ 2≤j ∧ 0 < m j) →
      partitionPole p u k m < poleBudget p 1 (∑ j∈u,j*m j))
    (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j n : ℕ, (Q (j+1)).eval (n : ℚ) =
      ∑ i∈Icc 1 n, (i : ℚ)^2*(Q j).eval (i : ℚ)) (n : ℕ) :
    (coeffDen (Q n)).factorization p = poleBudget p 1 n := by
  classical
  by_cases hn : n=0
  · subst n; simp [h0,coeffDen,poleBudget]
  have hs (j : ℕ) (hj : 0<j) : scaledBlock p (j/1) j ∈ localPolys p := by simpa using hb j hj
  have hd : 1≤p-1 := by have := (Fact.out : p.Prime).two_le; omega
  let u := Icc 1 n
  have h1 : 1∈u := mem_Icc.mpr ⟨le_rfl,by omega⟩
  let v : ℕ →₀ ℕ := Finsupp.single 1 n
  have hv : v ∈ u.finsuppAntidiag n := by
    apply Finset.mem_finsuppAntidiag.mpr
    constructor
    · change (∑ j ∈ u, v j) = _
      rw [Finset.sum_eq_single_of_mem 1 h1]
      · simp [v]
      · intro j hj hjn
        simp [v,Finsupp.single_eq_of_ne hjn]
    · intro j hj
      have hj1 : j=1 := Finset.mem_singleton.mp (Finsupp.support_single_subset hj)
      simpa [hj1] using h1
  have hvdiv : ∀ j∈u, j∣v j := by
    intro j hj
    by_cases h : j=1
    · subst j; simp
    · simp [v,Finsupp.single_eq_of_ne h]
  let V : {l // l ∈ u.finsuppAntidiag n} := ⟨v,hv⟩
  obtain ⟨hlocal,hsum⟩ := normalized_upper_sum p 1 n (by decide) hd hs Q h0 hQ
  apply exact_denom_of_nonzero_reduction p _ (Q n) hlocal
  rw [hsum]
  let R (l : {l // l ∈ u.finsuppAntidiag n}) :=
    reducePoly p ⟨_,partition_local p 1 n (by decide) hd hs l l.property⟩
  change (∑ l ∈ (u.finsuppAntidiag n).attach, R l) ≠ 0
  have hu (j : ℕ) (hj : j ∈ u) : 0<j := (mem_Icc.mp hj).1
  have hR (l : {l // l ∈ u.finsuppAntidiag n})
      (hgood : ∀ j ∈ u, j∣l.val j) :
      R l = if poleBudget p 1 n = partitionPole p u k (fun j => l.val j/j) then
        reducePoly p (normalizedPartition p u k (fun j => l.val j/j) (fun j _ => hk j)) else 0 := by
    have hwt := (squarePartition_multiplicities n l l.property hgood).1
    apply squarePartition_scaled_residue p 1 n (by decide) hd hs k hk l l.property hgood
    simpa only [u,hwt] using hbudget u (fun j => l.val j/j) hu
  have hpole : partitionPole p u k (fun j => v j/j) = poleBudget p 1 n := by
    unfold partitionPole
    rw [Finset.sum_eq_single_of_mem 1 h1]
    · simp [v,hk1,poleBudget]
    · intro j hj hj1
      simp [v,Finsupp.single_eq_of_ne hj1]
  rw [Finset.sum_eq_single_of_mem V (Finset.mem_attach _ _)]
  · have he := hR V hvdiv
    dsimp only [V] at he
    rw [if_pos hpole.symm] at he
    rw [he,reduce_normalizedPartition,Finset.prod_eq_single_of_mem 1 h1]
    · obtain ⟨z,hz,hC⟩ := residue_normalizedFactorial p n
      simpa [v,hC] using mul_ne_zero (pow_ne_zero n hunit) (Polynomial.C_ne_zero.mpr hz)
    · intro j hj hj1
      have hone : normalizedFactorial p 0=1 := by
        apply Subtype.ext
        simp [normalizedFactorial]
      simp [v,Finsupp.single_eq_of_ne hj1,hone]
  · intro l hl hne
    by_cases hgood : ∀ j∈u, j∣l.val j
    · rw [hR l hgood]
      have ⟨hwt,hsupp⟩ := squarePartition_multiplicities n l l.property hgood
      have hbigger : ∃ j : ℕ, j∈u ∧ 2≤j ∧ 0 < l.val j/j := by
        by_contra! h
        have hz (j : ℕ) (hj : j∈u) (hj1 : j≠1) : l.val j/j=0 :=
          Nat.eq_zero_of_le_zero (h j hj (by have := hu j hj; omega))
        have hsingle : l.val 1/1=n := by
          change (∑ j ∈ u, j*(l.val j/j)) = n at hwt
          rw [Finset.sum_eq_single_of_mem 1 h1] at hwt
          · simpa using hwt
          · intro j hj hj1
            simp [hz j hj hj1]
        apply hne
        apply Subtype.ext
        apply squarePartition_inj n l v l.property hv hgood hvdiv
        funext j
        by_cases hj1 : j=1
        · subst j; simpa [v] using hsingle
        · rw [show v j/j=0 by simp [v,Finsupp.single_eq_of_ne hj1]]
          by_cases hj : j∈u
          · exact hz j hj hj1
          · exact hsupp j hj
      have hlt := hstrict u (fun j => l.val j/j) hu hbigger
      change (∑ j ∈ u, j*(l.val j/j)) = n at hwt
      rw [hwt] at hlt
      rw [if_neg hlt.ne']
    · have hz : (⟨_,partition_local p 1 n (by decide) hd hs l l.property⟩ : localPolys p)=0 := by
        apply Subtype.ext
        change (p : Polynomial ℚ)^(poleBudget p 1 n)*squarePartition n l=0
        rw [squarePartition_zero n l hgood,mul_zero]
      change reducePoly p ⟨_,partition_local p 1 n (by decide) hd hs l l.property⟩ = 0
      rw [hz,map_zero]

end SquareFactorial

namespace SquareFactorial

lemma small_pole_bound (p : ℕ) [Fact p.Prime] (u : Finset ℕ) (k m : ℕ → ℕ)
    (hu : ∀ j∈u,0<j) (hk : ∀ j∈u,k j≤j) :
    partitionPole p u k m ≤ poleBudget p 1 (∑ j∈u,j*m j) := by
  have hp : p.Prime := Fact.out
  have htwo := hp.two_le
  have hle := partition_budget p 1 (by decide) (by omega) u id m hu
  simp only [id_eq,Nat.div_one] at hle
  apply le_trans _ hle
  exact Finset.sum_le_sum fun j hj =>
    Nat.add_le_add_right (Nat.mul_le_mul_right _ (hk j hj)) _

lemma dyadic_square_nonzero :
    reducePoly 2 ⟨_,dyadic_square_local 1 (by decide)⟩ ≠ 0 := by
  let P : localPolys 2 := ⟨_,dyadic_square_local 1 (by decide)⟩
  have hc : (scaledBlock 2 1 1).coeff 2=1 := by
    norm_num [scaledBlock,powerSum,Finset.mul_sum,Finset.sum_range_succ,
      Polynomial.finsetSum_coeff,Polynomial.coeff_C_mul,Polynomial.coeff_X_pow,
      ←mul_assoc,bernoulli'_zero,bernoulli'_one,bernoulli'_two,Nat.choose]
  intro hz
  have he := congrArg (fun A : Polynomial (residueK 2) => A.coeff 2) hz
  change (reducePoly 2 P).coeff 2 = _ at he
  rw [reducePoly_coeff,Polynomial.coeff_zero] at he
  have hunit := scalar_inverse_residue_nonzero 2 1 (by decide) (inv_local 2 1 (by decide))
  apply hunit
  convert he using 2
  apply Subtype.ext
  simpa [P] using hc.symm

lemma dyadic_square_denom (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j n : ℕ, (Q (j+1)).eval (n : ℚ) =
      ∑ i∈Icc 1 n, (i : ℚ)^2*(Q j).eval (i : ℚ)) (n : ℕ) :
    (coeffDen (Q n)).factorization 2 = poleBudget 2 1 n := by
  have hb (j : ℕ) : scaledBlock 2 j j ∈ localPolys 2 := by
    rcases Nat.eq_zero_or_pos j with rfl|hj
    · exact scaledBlock_zero_index _ _
    · exact dyadic_square_local j hj
  apply square_denom_at_one_exact 2 id rfl dyadic_square_local hb dyadic_square_nonzero
    (fun u m hu => small_pole_bound 2 u id m hu (by simp)) _ Q h0 hQ n
  intro u m hu hj
  simp only [partitionPole, id_eq, sum_add_distrib, poleBudget, Nat.div_one]
  exact Nat.add_lt_add_left (dyadic_nontrivial_partition u m hu hj) _

def ternarySquareExponent (j : ℕ) : ℕ := if 2≤j then j-1 else j

lemma ternarySquare_local (j : ℕ) : scaledBlock 3 (ternarySquareExponent j) j ∈ localPolys 3 := by
  unfold ternarySquareExponent
  split_ifs with h
  · exact ternary_square_strict j h
  · interval_cases j
    · exact scaledBlock_zero_index _ _
    · exact square_first_block 3 1 (by decide) (by decide)

lemma ternary_square_nonzero : reducePoly 3 ⟨_,ternarySquare_local 1⟩ ≠ 0 := by
  have h := scaledBlock_degree_exact 3 1 1 1 (square_first_block 3 1 (by decide) (by decide))
    (by decide) (by norm_num)
  change (reducePoly 3 ⟨_,ternarySquare_local 1⟩).natDegree = 3 at h
  intro hz
  simp [hz] at h

lemma ternary_square_denom (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j n : ℕ, (Q (j+1)).eval (n : ℚ) =
      ∑ i∈Icc 1 n, (i : ℚ)^2*(Q j).eval (i : ℚ)) (n : ℕ) :
    (coeffDen (Q n)).factorization 3 = poleBudget 3 1 n := by
  have hb (j : ℕ) (hj : 0<j) : scaledBlock 3 j j ∈ localPolys 3 := by
    simpa only [Nat.div_one] using odd_square_block 3 1 j (by decide) (by decide) hj
  have hk (j : ℕ) : ternarySquareExponent j ≤ j := by
    unfold ternarySquareExponent
    split_ifs <;> omega
  apply square_denom_at_one_exact 3 ternarySquareExponent (by decide) hb ternarySquare_local
    ternary_square_nonzero (fun u m hu => small_pole_bound 3 u _ m hu (fun j _ => hk j)) _ Q h0 hQ n
  intro u m hu hj
  simp only [partitionPole,sum_add_distrib,poleBudget,Nat.div_one]
  have hs : (∑ j∈u, ternarySquareExponent j*m j) < ∑ j∈u,j*m j := by
    obtain ⟨a,ha,ha2,hma⟩ := hj
    apply Finset.sum_lt_sum
    · intro j hj
      exact Nat.mul_le_mul_right _ (hk j)
    · refine ⟨a,ha,?_⟩
      rw [ternarySquareExponent,if_pos ha2]
      exact Nat.mul_lt_mul_of_pos_right (by omega) hma
  have hv : (∑ j∈u, padicValNat 3 (m j).factorial) ≤
      padicValNat 3 (∑ j∈u,j*m j).factorial := by
    apply le_trans _ (factorialVal_sum 3 u (fun j => j*m j))
    exact Finset.sum_le_sum fun j hj => factorial_valuation_mono 3 (Nat.le_mul_of_pos_left _ (hu j hj))
  exact Nat.add_lt_add_of_lt_of_le hs hv

theorem square_denom_at_prime (Q : ℕ → Polynomial ℚ) (h0 : Q 0=1)
    (hQ : ∀ j n : ℕ, (Q (j+1)).eval (n : ℚ) =
      ∑ i∈Icc 1 n, (i : ℚ)^2*(Q j).eval (i : ℚ)) (n p : ℕ) (hp : p.Prime) :
    (coeffDen (Q n)).factorization p = poleBudget p (p/2) n := by
  by_cases h2 : p=2
  · subst p; exact dyadic_square_denom Q h0 hQ n
  by_cases h3 : p=3
  · subst p; exact ternary_square_denom Q h0 hQ n
  have hp5 : 5≤p := by
    have := hp.two_le
    by_contra! hp'
    interval_cases p <;> simp_all
    exact (by decide : ¬Nat.Prime 4) hp
  have hodd : 2*(p/2)+1=p := by
    obtain ⟨k,hk⟩ := hp.odd_of_ne_two h2
    omega
  letI : Fact p.Prime := ⟨hp⟩
  exact large_prime_denom_exact p (p/2) hp5 hodd Q h0 hQ n

end SquareFactorial
