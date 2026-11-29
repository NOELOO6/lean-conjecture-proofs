/-
Natural density of divisor-sum multiples

For a fixed modulus, what proportion of integers have a sum of divisors divisible by that
modulus?

For every positive integer m, the fraction of positive integers n ≤ N for which m divides
the sum of the divisors of n tends to one. The OEIS conjecture asks for m = 10. The proof
derives divergence of the reciprocal-prime sum in every reduced residue class and uses a
finite sieve to find primes p ≡ −1 (mod m) that divide n exactly once.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A297575.md
-/

module

public import Mathlib.Tactic
public import Mathlib.NumberTheory.LSeries.PrimesInAP
public import Mathlib.Analysis.Normed.Group.Tannery
public import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-! # Natural density of integers whose divisor sum is divisible by a modulus
-/

@[expose] public section
namespace Conjectures.DivisorSumDensity

def count (m N : Nat) : Nat :=
  ((Finset.Ioc 0 N).filter fun n => m ∣ ∑ d ∈ n.divisors, d).card

open Filter Topology ArithmeticFunction ArithmeticFunction.vonMangoldt

noncomputable def recip {q : Nat} (a : ZMod q) (n : Nat) : ℝ :=
  if n.Prime ∧ (n : ZMod q)=a then (n:ℝ)⁻¹ else 0

private noncomputable def scaled {q : Nat} (a : ZMod q) (t : ℝ) (n : Nat) : ℝ :=
  t*residueClass a n / (n:ℝ)^(1+t)

private lemma scaled_bound {q : Nat} (a : ZMod q) (n : Nat) {t : ℝ}
    (ht : 0 ≤ t) (ht₁ : t ≤ 1) :
    ‖scaled a t n‖ ≤ recip a n+(if n.Prime then 0 else residueClass a n)/n := by
  rcases n.eq_zero_or_pos with rfl|hn
  · simp [scaled,recip]
  have hp : 0 < (n:ℝ) := by exact_mod_cast hn
  have one : 1 ≤ (n:ℝ) := by exact_mod_cast hn
  have den : 0 < (n:ℝ)^t := Real.rpow_pos_of_pos hp _
  have non := residueClass_nonneg a n
  rw [scaled,Real.norm_eq_abs,abs_of_nonneg (by positivity),Real.rpow_add hp,Real.rpow_one]
  by_cases pr : n.Prime
  · by_cases eq : (n:ZMod q)=a
    · have h : residueClass a n=Real.log n := by
        simp [residueClass,Set.indicator,eq,vonMangoldt_apply_prime pr]
      simp only [recip,pr,eq,and_self,if_true,zero_div,add_zero,h]
      rw [div_le_iff₀ (mul_pos hp den),← mul_assoc,inv_mul_cancel₀ hp.ne',one_mul,
        Real.rpow_def_of_pos hp, mul_comm t]
      exact (Real.add_one_le_exp _).trans' (by linarith)
    · simp [residueClass,Set.indicator,eq,recip,pr]
  · simp only [recip,pr,false_and,if_false,zero_add]
    rw [div_le_div_iff₀ (mul_pos hp den) hp]
    have b := Real.one_le_rpow one ht
    have g := mul_le_mul_of_nonneg_right ht₁ non
    have g' := mul_le_mul_of_nonneg_left b non
    nlinarith [mul_le_mul_of_nonneg_right (show t*residueClass a n ≤ residueClass a n*(n:ℝ)^t by linarith) hp.le]

/-- The sum of reciprocal primes diverges in every reduced residue class.
Scale the pole of the von Mangoldt series and apply dominated convergence. -/
theorem prime_reciprocals {q : Nat} [NeZero q] {a : ZMod q} (ha : IsUnit a) :
    ¬ Summable (recip a) := by
  intro hsum
  have bound := hsum.add (summable_residueClass_non_primes_div a)
  have limit : Tendsto (fun t : ℝ => ∑' n, scaled a t n) (𝓝[>] 0) (𝓝 0) := by
    have zero (n : Nat) : Tendsto (fun t : ℝ => scaled a t n) (𝓝[>] 0) (𝓝 0) := by
      rcases n.eq_zero_or_pos with rfl|hn
      · simp [scaled]
      have hp : 0 < (n:ℝ) := by exact_mod_cast hn
      have cont : ContinuousAt (fun t : ℝ => t*residueClass a n / (n:ℝ)^(1+t)) 0 := by
        fun_prop (disch := positivity)
      simpa [scaled] using (cont.continuousWithinAt (s := Set.Ioi 0)).tendsto
    have lim := tendsto_tsum_of_dominated_convergence bound zero (by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (show (0:ℝ)<1 by norm_num))] with t ht h1
      exact fun n => scaled_bound a n (le_of_lt ht) h1)
    simpa using lim
  obtain ⟨C,hC⟩ := LSeries_residueClass_lower_bound ha
  have lower : ∀ᶠ t : ℝ in 𝓝[>] 0, (q.totient:ℝ)⁻¹ ≤ (∑' n, scaled a t n)+C*t := by
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Iic_mem_nhds (show (0:ℝ)<1 by norm_num))] with t ht h1
    have pos : 0 < t := ht
    have b := hC (x := 1+t) (show 1+t ∈ Set.Ioc (1:ℝ) 2 from ⟨by linarith,by change t≤1 at h1; linarith⟩)
    rw [show 1+t-1=t by ring] at b
    have b' := (div_le_iff₀ pos).mp (sub_le_iff_le_add.mp b)
    have eq : (∑' n, scaled a t n)=t*∑' n, residueClass a n/(n:ℝ)^(1+t) := by
      rw [← tsum_mul_left]
      exact tsum_congr (fun n => by unfold scaled; ring)
    rw [eq]
    linarith
  have ht : Tendsto (fun t : ℝ => t) (𝓝[>] 0) (𝓝 0) := tendsto_nhdsWithin_of_tendsto_nhds tendsto_id
  have lim := limit.add ((tendsto_const_nhds (x := C)).mul ht)
  have absurd := le_of_tendsto_of_tendsto tendsto_const_nhds lim lower
  have pos : 0 < (q.totient:ℝ)⁻¹ := by exact inv_pos.mpr (by exact_mod_cast q.totient.pos_of_neZero)
  linarith

private lemma forced {m p n : Nat} (hp : p.Prime) (hm : m ∣ p+1)
    (div : p ∣ n) (once : ¬ p^2 ∣ n) : m ∣ ∑ d ∈ n.divisors, d := by
  obtain ⟨k,rfl⟩ := div
  have cop : p.Coprime k := hp.coprime_iff_not_dvd.mpr (by
    intro d
    exact once (by simpa [pow_two] using Nat.mul_dvd_mul_left p d))
  rw [cop.sum_divisors_mul]
  have eq : (∑ d ∈ p.divisors, d)=p+1 := by
    simp [hp.divisors,hp.ne_one.symm,Nat.add_comm]
  exact dvd_mul_of_dvd_left (eq ▸ hm) _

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

private lemma sieve_count (m N : Nat) (s : Finset Nat)
    (pr : ∀ p ∈ s, Nat.Prime p ∧ m ∣ p+1) :
    N-count m N ≤ (∏ p ∈ s,p).totient*(N/(∏ p ∈ s,p)+1)+∑ p ∈ s,N/p^2 := by
  classical
  let I := Finset.Ioc 0 N
  let P := ∏ p ∈ s,p
  have Ppos : 0 < P := Finset.prod_pos (fun p hp => (pr p hp).1.pos)
  let bad := I.filter fun n => ¬ m ∣ ∑ d ∈ n.divisors,d
  let C := I.filter fun n => P.Coprime n
  let squares := s.biUnion fun p => I.filter fun n => p^2 ∣ n
  have cover : bad ⊆ C ∪ squares := by
    intro n hn
    obtain ⟨hn,miss⟩ := Finset.mem_filter.mp hn
    by_cases cop : P.Coprime n
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hn,cop⟩)
    · have ex : ∃ p ∈ s, p ∣ n := by
        by_contra! no
        exact cop (Nat.coprime_prod_left_iff.mpr (fun p hp => (pr p hp).1.coprime_iff_not_dvd.mpr (no p hp)))
      obtain ⟨p,hp,d⟩ := ex
      exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨p,hp,Finset.mem_filter.mpr ⟨hn,not_not.mp (fun no => miss (forced (pr p hp).1 (pr p hp).2 d no))⟩⟩)
  have Cbound : C.card ≤ P.totient*(N/P+1) := by
    have eq : I=Finset.Ico 1 (1+N) := by ext i; simp [I]; omega
    simpa [C,eq] using Nat.Ico_filter_coprime_le 1 N Ppos.ne'
  have sq : squares.card ≤ ∑ p ∈ s,N/p^2 := by
    exact Finset.card_biUnion_le.trans (Finset.sum_le_sum (fun p _ => (Nat.Ioc_filter_dvd_card_eq_div N (p^2)).le))
  have h := (Finset.card_le_card cover).trans (Finset.card_union_le _ _)
  have partition := Finset.card_filter_add_card_filter_not (s := I)
    (fun n => m ∣ ∑ d ∈ n.divisors,d)
  have total : I.card=N := by simp [I]
  change count m N+bad.card=I.card at partition
  change N-count m N ≤ P.totient*(N/P+1)+_
  omega

private theorem select_sieve {m : Nat} [NeZero m] {ε : ℝ} (pos : 0<ε) :
    ∃ s : Finset Nat, (∀ p ∈ s, Nat.Prime p ∧ m ∣ p+1) ∧
      3/ε < ∑ p ∈ s,(p:ℝ)⁻¹ ∧ (∑ p ∈ s,((p:ℝ)^2)⁻¹)<ε/3 := by
  classical
  let a : ZMod m := -1
  have hs : Summable (fun n : Nat => ((n:ℝ)^2)⁻¹) := Real.summable_nat_pow_inv.mpr (by decide)
  obtain ⟨A,hA⟩ := summable_iff_vanishing_norm.mp hs (ε/3) (by positivity)
  let outside (n : Nat) := if n ∈ A then 0 else recip a n
  have divergent : ¬ Summable outside := by
    intro h
    have fin : Summable (fun n : Nat => if n ∈ A then recip a n else 0) := by
      apply summable_of_hasFiniteSupport
      apply A.finite_toSet.subset
      intro n hn
      by_contra h
      exact hn (if_neg h)
    apply prime_reciprocals (a:=a) (by dsimp [a]; exact isUnit_neg_one)
    apply (h.add fin).congr
    intro n
    by_cases mem : n ∈ A <;> simp [outside,mem]
  have non (n : Nat) : 0 ≤ outside n := by
    simp only [outside,recip]
    split_ifs <;> positivity
  have div := (not_summable_iff_tendsto_nat_atTop_of_nonneg non).mp divergent
  obtain ⟨N,hN⟩ := (div.eventually_gt_atTop (3/ε)).exists
  let s := (Finset.range N).filter (fun p => p ∉ A ∧ p.Prime ∧ (p:ZMod m)=a)
  have eq : (∑ p ∈ s,(p:ℝ)⁻¹)=∑ n ∈ Finset.range N, outside n := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro i hi
    by_cases h : i∈A <;> simp [outside,recip,h]
  have sep : Disjoint s A := by
    apply Finset.disjoint_left.mpr
    exact fun p h => (Finset.mem_filter.mp h).2.1
  refine ⟨s,?_,eq ▸ hN,?_⟩
  · intro p hp
    obtain ⟨_,_,pr,cong⟩ := Finset.mem_filter.mp hp
    refine ⟨pr,(ZMod.natCast_eq_zero_iff _ _).mp ?_⟩
    push_cast
    rw [cong]
    simp [a]
  · have h := hA s sep
    rwa [Real.norm_eq_abs,abs_of_nonneg (Finset.sum_nonneg (fun i _ => by positivity))] at h

/-- For any positive modulus m, the natural density of positive
integers whose divisor sum is divisible by m equals one. -/
theorem density {m : Nat} (hm : 0 < m) :
    Tendsto (fun N : Nat => (count m N:ℝ)/N) atTop (𝓝 1) := by
  let _ : NeZero m := ⟨hm.ne'⟩
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨s,hs,large,small⟩ := select_sieve (m:=m) he
  let P := ∏ p ∈ s,p
  have ppos : 0 < P := Finset.prod_pos (fun p hp => (hs p hp).1.pos)
  have RP : 0 < (P:ℝ) := by exact_mod_cast ppos
  have prodBound := totient_sieve s (fun p hp => (hs p hp).1)
  change (P.totient:ℝ)*(1+∑ i ∈ s,(i:ℝ)⁻¹) ≤ P at prodBound
  have tot : 0 < (P.totient:ℝ) := by exact_mod_cast (Nat.totient_pos.mpr ppos)
  have ratio : (P.totient:ℝ)/(P:ℝ) < ε/3 := by
    rw [div_lt_iff₀ RP]
    have A := (div_lt_iff₀ he).mp large
    nlinarith [mul_le_mul_of_nonneg_right prodBound he.le,
      mul_lt_mul_of_pos_left A tot,mul_pos he tot]
  obtain ⟨K,hK⟩ := exists_nat_gt (3*(P.totient:ℝ)/ε)
  filter_upwards [eventually_ge_atTop (max K 1)] with N hN
  have pN : 0 < N := by omega
  have RN : 0 < (N:ℝ) := by exact_mod_cast pN
  have nh : (K:ℝ) ≤ N := by exact_mod_cast (show K≤N by omega)
  have err : (P.totient:ℝ) < (N:ℝ)*(ε/3) := by
    have v := (div_lt_iff₀ he).mp (lt_of_lt_of_le hK nh)
    linarith
  have cnt : count m N ≤ N := by
    calc
      _ ≤ (Finset.Ioc 0 N).card := Finset.card_filter_le _ _
      _ = N := by simp
  have h := sieve_count m N s hs
  have cast : ((N:ℝ)-count m N) ≤ (P.totient:ℝ)*((↑(N/P : Nat):ℝ)+1)+
      ∑ p ∈ s,(↑(N/p^2 : Nat):ℝ) := by
    exact_mod_cast (show N-count m N ≤ P.totient*(N/P+1)+∑ p ∈ s,N/p^2 from h)
  have sq : (∑ p ∈ s,(↑(N/p^2 : Nat):ℝ)) ≤ (N:ℝ)*∑ p ∈ s,((p:ℝ)^2)⁻¹ := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro p hp
    calc
      _ ≤ (N:ℝ)/((p^2:Nat):ℝ) := Nat.cast_div_le
      _ = (N:ℝ)*((p:ℝ)^2)⁻¹ := by push_cast; ring
  have divP := Nat.cast_div_le (α:=ℝ) (m:=N) (n:=P)
  have scaledRatio := mul_lt_mul_of_pos_left ratio RN
  have eq : (N:ℝ)*((P.totient:ℝ)/P)=P.totient*((N:ℝ)/P) := by ring
  rw [eq] at scaledRatio
  have final : (N:ℝ)-count m N < (N:ℝ)*ε := by
    nlinarith only [cast,sq,mul_le_mul_of_nonneg_left divP tot.le,err,scaledRatio,
      mul_lt_mul_of_pos_left small RN]
  have upper : (count m N:ℝ)/N ≤ 1 := (div_le_one RN).mpr (by exact_mod_cast cnt)
  have lower : 1-ε < (count m N:ℝ)/N := (lt_div_iff₀ RN).mpr (by linarith)
  rw [Real.dist_eq,abs_of_nonpos (sub_nonpos.mpr upper)]
  linarith

end Conjectures.DivisorSumDensity
