/-
Exact tenth digital-sum minimum

What is the least integer whose ten distinct prime factors all preserve its decimal digit
sum upon division?

The tenth term is 1,069,808,930,190. Dividing it by each of its ten distinct prime
factors preserves its decimal digit sum of 54. The term is a multiple of 54, and its
quotient by 27 is divisible by 7². Giovanni Resta had identified it as the smallest
possible multiple of 54. The proof removes that restriction using congruences modulo 9
and an exhaustive search of 7,210 smaller candidates. Lean checks the finite search with
native_decide.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A306761.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Digits.Div
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.NthRootLemmas
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Nat.GCD.BigOperators

/-! # The tenth digital-sum minimum in OEIS A306761

Giovanni Resta identified 1069808930190 as the smallest possible
multiple of 54 at n=10. We check unrestricted minimality.
-/

@[expose] public section
namespace Conjectures.DigitalSumMinimum

def digitSum (k : Nat) := (Nat.digits 10 k).sum

def eligible (n k : Nat) : Prop :=
  0 < k ∧ k.primeFactors.card=n ∧ ∀ p ∈ k.primeFactors, digitSum k=digitSum (k/p)

noncomputable def minimum (n : Nat) := sInf {k | eligible n k}

private def witness := 1069808930190
private def limit := witness-1

private theorem digit_congruence {n k p : Nat} (h : eligible n k) (hp : p ∈ k.primeFactors) :
    k%9=(k/p)%9 := by
  have a := Nat.modEq_nine_digits_sum k
  have b := Nat.modEq_nine_digits_sum (k/p)
  have c := h.2.2 p hp
  change (Nat.digits 10 k).sum=(Nat.digits 10 (k/p)).sum at c
  exact a.trans (c ▸ b.symm)

private theorem three_divides (k : Nat) (hk : eligible 10 k) (upper : k ≤ witness) : 3 ∣ k := by
  by_contra no3
  have big (p : Nat) (hp : p ∈ k.primeFactors) : 19 ≤ p := by
    have prime := Nat.prime_of_mem_primeFactors hp
    have div := Nat.dvd_of_mem_primeFactors hp
    have id := Nat.mul_div_cancel' div
    have e := digit_congruence hk hp
    by_contra! sm
    interval_cases p <;> norm_num at prime <;> omega
  have major : 19^10 ≤ k := calc
    19^10 = ∏ _p ∈ k.primeFactors, 19 := by simp [hk.2.1]
    _ ≤ ∏ p ∈ k.primeFactors, p := Finset.prod_le_prod' big
    _ ≤ k := Nat.le_of_dvd hk.1 (Nat.prod_primeFactors_dvd k)
  unfold witness at upper
  omega

private theorem twentyseven (k : Nat) (hk : eligible 10 k) (upper : k ≤ witness) : 27 ∣ k := by
  have d := three_divides k hk upper
  have m : 3 ∈ k.primeFactors := Nat.mem_primeFactors.mpr ⟨by decide,d,hk.1.ne'⟩
  have e := digit_congruence hk m
  have id := Nat.mul_div_cancel' d
  omega

private theorem factor_list (k : Nat) (hk : eligible 10 k) (upper : k ≤ witness) :
    ∃ ps : List Nat, ps.length=9 ∧ ps.Pairwise (· < ·) ∧
      (∀ p ∈ ps, Nat.Prime p ∧ p≠3 ∧ digitSum k=digitSum (k/p)) ∧
      27*ps.prod ∣ k := by
  have d := twentyseven k hk upper
  have mem : 3 ∈ k.primeFactors := Nat.mem_primeFactors.mpr
    ⟨by decide,dvd_trans (by decide : 3 ∣ 27) d,hk.1.ne'⟩
  let s := k.primeFactors.erase 3
  have hcard : s.card=9 := by simp [s,Finset.card_erase_of_mem mem,hk.2.1]
  have props (p : Nat) (hp : p ∈ s) : Nat.Prime p ∧ p≠3 ∧ digitSum k=digitSum (k/p) := by
    obtain ⟨ne,mem⟩ := Finset.mem_erase.mp hp
    exact ⟨Nat.prime_of_mem_primeFactors mem,ne,hk.2.2 p mem⟩
  have cop : Nat.Coprime 27 (∏ p ∈ s, p) := by
    apply Nat.coprime_prod_right_iff.mpr
    intro p hp
    have q := (props p hp).1
    have ne := (props p hp).2.1
    have base : Nat.Coprime 3 p := (Nat.coprime_primes (by decide) q).mpr (Ne.symm ne)
    exact base.pow_left 3
  have div : (∏ p ∈ s, p) ∣ k := by
    apply dvd_trans _ (Nat.prod_primeFactors_dvd k)
    exact Finset.prod_dvd_prod_of_subset s k.primeFactors id (Finset.erase_subset _ _)
  refine ⟨s.sort,by simpa, s.sortedLT_sort.pairwise,?_,?_⟩
  · intro p hp
    exact props _ (by simpa using hp)
  · rw [(s.sort_perm_toList (· ≤ ·)).prod_eq,Finset.prod_toList]
    exact cop.mul_dvd_of_dvd_of_dvd d div

/-- Fixed-length digit extraction, for the finite certificate. -/
private def ds : Nat → Nat → Nat
  | 0,_ => 0
  | h+1,n => n%10+ds h (n/10)

private theorem ds_spec (h n : Nat) (hn : n < 10^h) : ds h n=digitSum n := by
  induction h generalizing n with
  | zero =>
    have : n=0 := by simpa using hn
    subst n
    simp [ds,digitSum]
  | succ h ih =>
    by_cases z : n=0
    · subst n
      simp [ds,ih 0 (by positivity),digitSum]
    · rw [ds,ih _ (by rw [pow_succ] at hn; omega)]
      simp [digitSum,Nat.digits_eq_cons_digits_div (by decide : 1 < 10) z]

private def fits (k : Nat) (ps : List Nat) :=
  let v := ds 13 k
  (3::ps).all fun p => v==ds 13 (k/p)

private theorem fits_of (k : Nat) (bound : k ≤ witness) (ps : List Nat)
    (hs : ∀ p ∈ 3::ps, digitSum k=digitSum (k/p)) : fits k ps=true := by
  apply List.all_eq_true.mpr
  intro p hp
  have lt : k < 10^13 := by unfold witness at bound; omega
  simp [ds_spec _ k lt,ds_spec _ (k/p) (lt_of_le_of_lt (Nat.div_le_self _ _) lt),hs p hp]

private theorem lower_prod (p : Nat) (ps : List Nat) (le : ∀ q ∈ ps, p ≤ q) :
    p^ps.length ≤ ps.prod := by
  induction ps with
  | nil => simp
  | cons a as ih =>
    simp only [List.length_cons,List.prod_cons,pow_succ']
    exact Nat.mul_le_mul (le _ (by simp)) (ih (fun q h => le q (by simp [h])))

private def candidates (r lo m : Nat) : List Nat :=
  List.range' lo (Nat.nthRoot r (limit/m)+1-lo)

/-- Explore distinct non-3 primes in increasing order. The upper bound
on the next prime follows because every remaining prime is at least it. -/
private def check : Nat → Nat → Nat → List Nat → Bool
  | 0,_,m,ps => (List.range (limit/m)).all (fun j => !(fits (m*(j+1)) ps))
  | r+1,lo,m,ps => (candidates (r+1) lo m).all fun p =>
      if p.Prime ∧ p≠3 then check r (p+1) (m*p) (p::ps) else true

private theorem check_sound (r lo m k : Nat) (ps prev : List Nat)
    (len : ps.length=r) (sorted : ps.Pairwise (· < ·)) (low : ∀ x ∈ ps, lo ≤ x)
    (prime : ∀ x ∈ ps, Nat.Prime x ∧ x≠3)
    (good : ∀ x ∈ 3::(prev++ps), digitSum k=digitSum (k/x))
    (div : m*ps.prod ∣ k) (pos : 0 < k) (mp : 0 < m) (upper : k ≤ limit) :
    check r lo m prev=false := by
  induction ps generalizing r lo m prev with
  | nil =>
    have hz : r=0 := len.symm
    subst r
    simp only [List.prod_nil,Nat.mul_one] at div
    obtain ⟨q,hq⟩ := div
    have qp : 0 < q := by
      by_contra! z
      have eq : q=0 := by omega
      rw [eq,Nat.mul_zero] at hq
      omega
    have top : q ≤ limit/m := (Nat.le_div_iff_mul_le mp).mpr (by simpa [Nat.mul_comm,hq] using upper)
    apply Bool.eq_false_iff.mpr
    intro hh
    have bad := List.all_eq_true.mp hh (q-1) (List.mem_range.mpr (by omega))
    have fit := fits_of k (by dsimp [limit] at upper; omega) prev (by simpa using good)
    change (!(fits (m*(q-1+1)) prev))=true at bad
    rw [show q-1+1=q by omega,← hq,fit] at bad
    contradiction
  | cons p ps ih =>
    have rr : r=ps.length+1 := len.symm
    subst r
    obtain ⟨pr,ne⟩ := prime p (by simp)
    have lb := low p (by simp)
    obtain ⟨ord,tail⟩ := List.pairwise_cons.mp sorted
    have pl := lower_prod p (p::ps) (by
      intro x hx
      rcases List.mem_cons.mp hx with rfl|h
      · exact le_rfl
      · exact (ord x h).le)
    have prodBound := Nat.le_of_dvd pos div
    have powBound : p^(ps.length+1) ≤ limit/m := (Nat.le_div_iff_mul_le mp).mpr (by
      have := Nat.mul_le_mul_left m pl
      simp only [List.length_cons] at this
      nlinarith only [this,prodBound,upper])
    have incand : p ∈ candidates (ps.length+1) lo m := by
      have up := (Nat.le_nthRoot_iff (by omega : ps.length+1≠0)).mpr powBound
      apply List.mem_range'_1.mpr
      exact ⟨lb,by omega⟩
    have step := ih ps.length (p+1) (m*p) (p::prev) rfl tail
      (fun q h => ord q h) (fun q h => prime q (by simp [h]))
      (by intro q h; apply good q; simpa [or_comm,or_left_comm,or_assoc] using h)
      (by simpa [Nat.mul_assoc] using div) (Nat.mul_pos mp pr.pos)
    apply Bool.eq_false_iff.mpr
    intro hh
    have on := List.all_eq_true.mp hh p incand
    change (if p.Prime ∧ p≠3 then check ps.length (p+1) (m*p) (p::prev) else true)=true at on
    rw [if_pos ⟨pr,ne⟩,step] at on
    contradiction
private theorem witness_eligible : eligible 10 witness := by
  have fac : witness.primeFactors=({2,3,5,7,11,13,17,29,31,37} : Finset Nat) := by
    rw [show witness=2*3^3*5*7^2*11*13*17*29*31*37 by decide]
    simp (disch := decide) only [Nat.primeFactors_mul,Nat.primeFactors_pow]
    simp (disch := norm_num) only [Nat.Prime.primeFactors]
    decide
  refine ⟨by decide,by rw [fac]; decide,?_⟩
  intro p hp
  rw [fac] at hp
  simp only [Finset.mem_insert,Finset.mem_singleton] at hp
  rcases hp with h|h|h|h|h|h|h|h|h|h <;> subst p <;>
    rw [← ds_spec 13 witness (by decide),← ds_spec 13 _ (by decide)] <;> decide

private theorem no_smaller (cert : check 9 2 27 []=true) :
    ∀ k, eligible 10 k → witness ≤ k := by
  intro k hk
  by_contra! below
  obtain ⟨ps,len,ord,props,dvd⟩ := factor_list k hk below.le
  have mem : 3 ∈ k.primeFactors := Nat.mem_primeFactors.mpr
    ⟨by decide,three_divides k hk below.le,hk.1.ne'⟩
  have bad := check_sound 9 2 27 k ps [] len ord (fun p hp => (props p hp).1.two_le)
    (fun p hp => ⟨(props p hp).1,(props p hp).2.1⟩)
    (by
      intro p hp
      rcases List.mem_cons.mp hp with rfl|hp
      · exact hk.2.2 _ mem
      · exact (props _ hp).2.2) dvd hk.1 (by decide) (by dsimp [limit]; omega)
  simp [cert] at bad

private theorem finite_exclusion : check 9 2 27 []=true := by
  native_decide

theorem tenth_minimum : minimum 10=1069808930190 := by
  apply Nat.le_antisymm
  · exact Nat.sInf_le witness_eligible
  · exact no_smaller finite_exclusion _ (Nat.sInf_mem (s := {k | eligible 10 k}) ⟨witness,witness_eligible⟩)

theorem tenth_divisibility : 54 ∣ minimum 10 ∧ ¬ Squarefree (minimum 10/27) := by
  rw [tenth_minimum]
  refine ⟨by decide,fun h => Nat.squarefree_iff_prime_squarefree.mp h 7 (by decide) (by decide)⟩

theorem printed_counterexample :
    ¬ (∀ n : Nat, 1 < n → 54 ∣ minimum n ∧ Squarefree (minimum n/27)) := by
  intro all
  exact tenth_divisibility.2 (all 10 (by decide)).2

end Conjectures.DigitalSumMinimum
