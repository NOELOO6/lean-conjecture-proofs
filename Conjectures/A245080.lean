/-
Density of proper divisibility between prime-factor counts

How frequent are integers for which the number of distinct prime factors properly divides
the number with multiplicity?

Let ω(n) count distinct prime factors and Ω(n) count them with multiplicity. The integers
for which ω(n) properly divides Ω(n) have natural density zero. The ratio of the index to
the corresponding sequence term also tends to zero, resolving Sykora’s proposed positive
limit. The proof shows that the proportion of integers with at most k distinct prime
factors tends to zero for every fixed k, whereas a large difference Ω(n)−ω(n) forces a
large square divisor.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A245080.md
-/

module

public import Mathlib.Tactic
public import Mathlib.NumberTheory.SumPrimeReciprocals
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.Analysis.PSeries

/-! # The proposed positive density of OEIS A245080
-/

@[expose] public section
namespace Conjectures.ProperFactorCounts

def qualifies (n : Nat) : Prop :=
  n.primeFactors.card ∣ n.primeFactorsList.length ∧ n.primeFactors.card < n.primeFactorsList.length

instance (n : Nat) : Decidable (qualifies n) := by unfold qualifies; infer_instance

def count (N : Nat) : Nat := ((Finset.Ioc 0 N).filter qualifies).card

open Filter Topology

private lemma totient_sieve (s : Finset Nat) (pr : ∀ p ∈ s, Nat.Prime p) :
    ((∏ p ∈ s, p).totient:ℝ)*(1+∑ p ∈ s,(p:ℝ)⁻¹) ≤ (∏ p ∈ s,p : Nat) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert p s hp ih =>
    have pp := pr p (Finset.mem_insert_self _ _)
    have ps (i : Nat) (hi : i∈s) := pr i (Finset.mem_insert_of_mem hi)
    have cop : p.Coprime (∏ i ∈ s,i) := Nat.coprime_prod_right_iff.mpr (by
      intro i hi
      exact (Nat.coprime_primes pp (ps i hi)).mpr (fun h => hp (h ▸ hi)))
    have ppos : 0 < (p:ℝ) := by exact_mod_cast pp.pos
    have B : 0 ≤ ∑ i ∈ s,(i:ℝ)⁻¹ := Finset.sum_nonneg (fun _ _ => by positivity)
    have elem : ((p:ℝ)-1)*(1+((p:ℝ)⁻¹+∑ i ∈ s,(i:ℝ)⁻¹)) ≤
        (p:ℝ)*(1+∑ i ∈ s,(i:ℝ)⁻¹) := by
      nlinarith [mul_inv_cancel₀ ppos.ne',inv_pos.mpr ppos]
    have a := mul_le_mul_of_nonneg_right elem (Nat.cast_nonneg (α:=ℝ) (∏ i ∈ s,i).totient)
    have b := mul_le_mul_of_nonneg_left (ih ps) ppos.le
    simp only [Finset.prod_insert hp,Finset.sum_insert hp,Nat.totient_mul cop,Nat.totient_prime pp,
      Nat.cast_mul,Nat.cast_sub pp.one_le,Nat.cast_one]
    nlinarith only [a,b]

/-- A finite set of primes avoiding a prescribed list can sieve out
all but an arbitrarily small proportion of a complete period. -/
private lemma coprime_block (u : Finset Nat) {δ : ℝ} (hd : 0<δ) :
    ∃ s : Finset Nat, Disjoint s u ∧ (∀ p ∈ s, Nat.Prime p) ∧
      ((∏ p ∈ s,p).totient:ℝ)<δ*(∏ p ∈ s,p : Nat) := by
  classical
  let f (n : Nat) : ℝ := if n.Prime then (n:ℝ)⁻¹ else 0
  let g (n : Nat) := if n ∈ u then 0 else f n
  have divergent : ¬ Summable g := by
    intro hs
    have H : Summable (fun n : Nat => if n∈u then f n else 0) :=
      summable_of_hasFiniteSupport (u.finite_toSet.subset (by
        intro n h; by_contra no; exact h (if_neg no)))
    apply not_summable_one_div_on_primes
    apply (hs.add H).congr
    intro n
    by_cases hu : n∈u <;> simp [g,f,hu,Set.indicator,one_div]
  have non (n : Nat) : 0≤g n := by simp only [g,f]; split_ifs <;> positivity
  obtain ⟨N,hN⟩ := ((not_summable_iff_tendsto_nat_atTop_of_nonneg non).mp divergent
    |>.eventually_gt_atTop (1/δ)).exists
  let s := (Finset.range N).filter (fun p => p∉u ∧ p.Prime)
  have pr (p : Nat) (hp : p∈s) : p.Prime := (Finset.mem_filter.mp hp).2.2
  have eq : ∑ p ∈ s, (p:ℝ)⁻¹=∑ n ∈ Finset.range N,g n := by
    rw [Finset.sum_filter]; apply Finset.sum_congr rfl; intro n hn
    by_cases hu : n∈u <;> simp [g,f,hu]
  have tot := totient_sieve s pr
  have pos : 0 < (∏ p ∈ s,p : Nat) := Finset.prod_pos (fun p hp => (pr p hp).pos)
  have tp : (0:ℝ) < (∏ p ∈ s,p).totient := by exact_mod_cast Nat.totient_pos.mpr pos
  rw [← eq] at hN
  have A := (div_lt_iff₀ hd).mp hN
  refine ⟨s,Finset.disjoint_left.mpr (fun p hp => (Finset.mem_filter.mp hp).2.1),pr,?_⟩
  nlinarith only [mul_le_mul_of_nonneg_left tot hd.le,mul_lt_mul_of_pos_left A tp,
    mul_pos hd tp]

def small (u : Finset Nat) (k N : Nat) :=
  (Finset.Ioc 0 N).filter (fun n => (n.primeFactors \ u).card < k)

/-- An integer has at least k distinct prime factors outside any fixed
finite set, with natural density one, for every fixed k. -/
theorem few_primes (k : Nat) (u : Finset Nat) (ε : ℝ) (he : 0<ε) :
    ∀ᶠ N : Nat in atTop, ((small u k N).card:ℝ)<ε*N := by
  classical
  induction k generalizing u ε with
  | zero => filter_upwards [eventually_ge_atTop 1] with N hN
            simpa [small] using mul_pos he (show (0:ℝ)<N by exact_mod_cast hN)
  | succ k ih =>
    obtain ⟨s,sep,pr,ratio⟩ := coprime_block u (δ:=ε/3) (by positivity)
    let P := ∏ p ∈ s,p
    have ppos : 0<P := Finset.prod_pos (fun p hp => (pr p hp).pos)
    have rp : 0<(P:ℝ) := by exact_mod_cast ppos
    change (P.totient:ℝ)<ε/3*P at ratio
    obtain ⟨M,hM⟩ := exists_nat_gt (3*(P.totient:ℝ)/ε)
    filter_upwards [ih (u∪s) (ε/3) (by positivity),eventually_ge_atTop (max M 1)] with N H hN
    let C := (Finset.Ioc 0 N).filter (fun n => P.Coprime n)
    have inc : small u (k+1) N ⊆ C∪small (u∪s) k N := by
      intro n hn
      obtain ⟨mem,low⟩ := Finset.mem_filter.mp hn
      by_cases cop : P.Coprime n
      · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨mem,cop⟩)
      apply Finset.mem_union_right _; apply Finset.mem_filter.mpr ⟨mem,?_⟩
      obtain ⟨p,hp,div⟩ : ∃ p ∈ s, p∣n := by
        by_contra! no
        exact cop (Nat.coprime_prod_left_iff.mpr (fun p h => (pr p h).coprime_iff_not_dvd.mpr (no p h)))
      have good : p∈n.primeFactors \ u := Finset.mem_sdiff.mpr
        ⟨(pr p hp).mem_primeFactors div (Finset.mem_Ioc.mp mem).1.ne',Finset.disjoint_left.mp sep hp⟩
      have notin : p∉n.primeFactors \ (u∪s) := by simp [hp]
      have contains : insert p (n.primeFactors \ (u∪s)) ⊆ n.primeFactors \ u := by
        intro v hv
        rcases Finset.mem_insert.mp hv with rfl|oth
        · exact good
        · obtain ⟨a,b⟩ := Finset.mem_sdiff.mp oth
          exact Finset.mem_sdiff.mpr ⟨a,fun h => b (Finset.mem_union_left _ h)⟩
      have sz := Finset.card_le_card contains
      rw [Finset.card_insert_of_notMem notin] at sz
      omega
    have eq : Finset.Ioc 0 N=Finset.Ico 1 (1+N) := by ext a; simp; omega
    have b : C.card≤P.totient*(N/P+1) := by simpa [C,eq] using Nat.Ico_filter_coprime_le 1 N ppos.ne'
    have cnt := (Finset.card_le_card inc).trans ((Finset.card_union_le _ _).trans
      (Nat.add_le_add_right b _))
    have R : ((small u (k+1) N).card:ℝ)≤P.totient*((↑(N/P:Nat):ℝ)+1)+(small (u∪s) k N).card := by exact_mod_cast cnt
    have le : (M:ℝ)≤N := by exact_mod_cast (show M≤N by omega)
    have err := (div_lt_iff₀ he).mp (lt_of_lt_of_le hM le)
    have rt := (div_lt_iff₀ rp).mpr ratio
    have scale := mul_lt_mul_of_pos_right rt (show (0:ℝ)<N by exact_mod_cast (show 0<N by omega))
    have eqR : (P.totient:ℝ)/P*N=P.totient*((N:ℝ)/P) := by ring
    rw [eqR] at scale
    have div := mul_le_mul_of_nonneg_left (Nat.cast_div_le (α:=ℝ) (m:=N) (n:=P)) (Nat.cast_nonneg (α:=ℝ) P.totient)
    linarith

private theorem length_bound {n : Nat} (hn : n≠0) : n.primeFactorsList.length≤n := by
  have lemma' (xs : List Nat) (h : ∀ p ∈ xs, 2≤p) : xs.length+1≤xs.prod := by
    induction xs with
    | nil => simp
    | cons p xs ih =>
      have a := h p List.mem_cons_self
      have b := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
      simp only [List.length_cons,List.prod_cons]
      nlinarith [Nat.mul_le_mul a b]
  have q := lemma' n.primeFactorsList (fun _ h => (Nat.prime_of_mem_primeFactorsList h).two_le)
  rw [Nat.prod_primeFactorsList hn] at q
  omega

private lemma large_square {n K : Nat} (hn : n≠0) (h : qualifies n)
    (big : 2*K<n.primeFactors.card) : ∃ d : Nat, K<d ∧ d^2 ∣ n := by
  obtain ⟨a,b,pa,pb,eq,sq⟩ := Nat.sq_mul_squarefree_of_pos (Nat.pos_of_ne_zero hn)
  have one : n.primeFactors.card≤n.primeFactorsList.length-n.primeFactors.card := by
    obtain ⟨⟨multiple,hm⟩,lt⟩ := h
    have two : 2 ≤ multiple := by by_contra! fail; interval_cases multiple <;> simp_all
    have z := Nat.mul_le_mul_left n.primeFactors.card two
    omega
  have inc := Finset.card_le_card (Nat.primeFactors_mono (show a∣n by rw [← eq]; exact dvd_mul_left _ _) hn)
  have sa : a.primeFactors.card=a.primeFactorsList.length :=
    List.toFinset_card_of_nodup sq.nodup_primeFactorsList
  have c := (Nat.perm_primeFactorsList_mul (pow_ne_zero 2 pb.ne') pa.ne').length_eq
  have d := (Nat.perm_primeFactorsList_mul pb.ne' pb.ne').length_eq
  simp only [List.length_append,eq] at c
  simp only [List.length_append] at d
  rw [← pow_two] at d
  have lb := length_bound pb.ne'
  refine ⟨b,by omega,?_⟩
  rw [← eq]
  exact dvd_mul_right _ _

private lemma square_tail {ε : ℝ} (he : 0<ε) : ∃ K : Nat, ∀ N : Nat,
    ((∑ d ∈ (Finset.Ioc K N), N/d^2 : Nat):ℝ) ≤ ε*N := by
  have hs : Summable (fun n : Nat => ((n:ℝ)^2)⁻¹) := Real.summable_nat_pow_inv.mpr (by decide)
  obtain ⟨A,hA⟩ := summable_iff_vanishing_norm.mp hs ε he
  refine ⟨A.sup id,fun N => ?_⟩
  let s := Finset.Ioc (A.sup id) N
  have sep : Disjoint s A := Finset.disjoint_left.mpr (fun n hn h =>
    (not_lt_of_ge (Finset.le_sup (f:=id) h)) (Finset.mem_Ioc.mp hn).1)
  have H := hA s sep
  rw [Real.norm_eq_abs,abs_of_nonneg (Finset.sum_nonneg (fun _ _ => by positivity))] at H
  push_cast
  calc
    _ ≤ ∑ d ∈ s, (N:ℝ)*((d:ℝ)^2)⁻¹ := by
      apply Finset.sum_le_sum; intro d hd
      calc
        _ ≤ (N:ℝ)/((d^2:Nat):ℝ) := Nat.cast_div_le
        _ = _ := by push_cast; ring
    _ = _ := (Finset.mul_sum ..).symm
    _ ≤ ε*N := by simpa [mul_comm] using mul_le_mul_of_nonneg_left H.le (Nat.cast_nonneg (α:=ℝ) N)

theorem density_zero : Tendsto (fun N : Nat => (count N:ℝ)/N) atTop (𝓝 0) := by
  classical
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨K,tail⟩ := square_tail (ε:=ε/2) (by positivity)
  filter_upwards [few_primes (2*K+1) ∅ (ε/2) (by positivity),eventually_ge_atTop 1] with N few pos
  let squares := (Finset.Ioc K N).biUnion fun d => (Finset.Ioc 0 N).filter (fun n => d^2∣n)
  have inc : (Finset.Ioc 0 N).filter qualifies ⊆ small ∅ (2*K+1) N ∪ squares := by
    intro n hm
    obtain ⟨mem,ok⟩ := Finset.mem_filter.mp hm
    have bounds := Finset.mem_Ioc.mp mem
    by_cases low : n.primeFactors.card < 2*K+1
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨mem,by simpa using low⟩)
    obtain ⟨d,large,div⟩ := large_square (K:=K) bounds.1.ne' ok (by omega)
    have le := Nat.le_of_dvd bounds.1 div
    exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨d,Finset.mem_Ioc.mpr
      ⟨large,by nlinarith [Nat.le_self_pow (by decide : 2≠0) d]⟩,Finset.mem_filter.mpr ⟨mem,div⟩⟩)
  have size : squares.card ≤ ∑ d ∈ Finset.Ioc K N,N/d^2 := Finset.card_biUnion_le.trans
    (Finset.sum_le_sum (fun d _ => (Nat.Ioc_filter_dvd_card_eq_div N (d^2)).le))
  have all : count N ≤ (small ∅ (2*K+1) N).card+∑ d ∈ Finset.Ioc K N,N/d^2 :=
    (Finset.card_le_card inc).trans ((Finset.card_union_le _ _).trans (Nat.add_le_add_left size _))
  have r : (count N:ℝ) ≤ (small ∅ (2*K+1) N).card+((∑ d ∈ Finset.Ioc K N,N/d^2 : Nat):ℝ) := by exact_mod_cast all
  have rn : (0:ℝ)<N := by exact_mod_cast pos
  rw [Real.dist_eq,sub_zero,abs_of_nonneg (by positivity),div_lt_iff₀ rn]
  linarith [tail N]

private theorem infinitely_many_terms : (Set.ofPred qualifies).Infinite := by
  apply Set.infinite_of_forall_exists_gt
  intro N
  refine ⟨2^(N+2),?_,?_⟩
  · change qualifies (2^(N+2))
    unfold qualifies
    rw [Nat.primeFactors_pow _ (by omega),Nat.prime_two.primeFactorsList_pow]
    rw [Nat.prime_two.primeFactors]
    simp
  · have hp : N+2 < 2^(N+2) := Nat.lt_two_pow_self
    omega

/-- In the OEIS indexing convention, the (j+1)-st term is the
zero-based j-th element of the set. Its observed ratio tends to zero. -/
theorem index_ratio_zero : Tendsto (fun j : Nat =>
    ((j+1:Nat):ℝ)/(Nat.nth qualifies j)) atTop (𝓝 0) := by
  have mono := Nat.nth_strictMono infinitely_many_terms
  have limit := density_zero.comp mono.tendsto_atTop
  have eq (j : Nat) : count (Nat.nth qualifies j)=j+1 := by
    let n := Nat.nth qualifies j
    have value := Nat.nth_mem_of_infinite infinitely_many_terms j
    have base := Nat.count_nth_of_infinite infinitely_many_terms j
    have tot : Nat.count qualifies (n+1)=j+1 := by
      rw [Nat.count_succ]; simpa [n,value] using base
    rw [Nat.count_eq_card_filter_range] at tot
    have eqs : (Finset.Ioc 0 n).filter qualifies=(Finset.range (n+1)).filter qualifies := by
      ext x
      by_cases h : x=0
      · subst x; simp [qualifies]
      · simp only [Finset.mem_filter,Finset.mem_Ioc,Finset.mem_range]
        constructor
        · rintro ⟨⟨_,hi⟩,q⟩
          exact ⟨Nat.lt_succ_of_le hi,q⟩
        · rintro ⟨hi,q⟩
          exact ⟨⟨Nat.pos_of_ne_zero h,Nat.le_of_lt_succ hi⟩,q⟩
    change ((Finset.Ioc 0 n).filter qualifies).card=j+1
    rwa [eqs]
  simpa only [Function.comp_def,eq] using limit

end Conjectures.ProperFactorCounts
