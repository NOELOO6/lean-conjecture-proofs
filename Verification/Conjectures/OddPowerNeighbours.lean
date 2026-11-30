import Mathlib.NumberTheory.Multiplicity
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Nat.Log
import Mathlib.Tactic

/-! The number of prime factors of 2^r+1, counted with multiplicity, is o(r). -/

namespace GroupLabels.OddNeighbours
open scoped ArithmeticFunction.Omega
open Finset

private theorem valuation_log {p m : ℕ} (hp : p.Prime) (hm : 0 < m) :
    padicValNat p m ≤ Nat.log 2 m := by
  apply (Nat.le_log_iff_pow_le (by decide) hm.ne').2
  exact (Nat.pow_le_pow_left hp.two_le _).trans (Nat.le_of_dvd hm pow_padicValNat_dvd)

private theorem small_prime_bound {r p : ℕ} (hr : 0 < r) (hp : p.Prime) (hodd : Odd p) :
    (2^r+1).factorization p ≤ p + Nat.log 2 r + 1 := by
  letI : Fact p.Prime := ⟨hp⟩
  let a := 2^(p-1)
  have ap : 1 < a := Nat.one_lt_pow (by have := hp.two_le; omega) (by decide)
  have nd : ¬p ∣ 2 := hp.coprime_iff_not_dvd.mp hodd.coprime_two_left.symm
  have ndA : ¬p ∣ a := fun h => nd (hp.dvd_of_dvd_pow h)
  have hF : p ∣ a-1 := by
    apply (Nat.modEq_iff_dvd' ap.le).mp
    simpa only [a,Nat.totient_prime hp] using (Nat.ModEq.pow_totient hodd.coprime_two_left).symm
  have pos : 1 ≤ 2^r := Nat.two_pow_pos _
  have sq : (2^r+1) ∣ (2^r)^2-1 := by
    refine ⟨2^r-1,?_⟩
    obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le pos
    rw [ht]
    simp only [Nat.add_sub_cancel_left]
    exact Nat.sub_eq_of_eq_add (by ring)
  have one : 1 ≡ (2^r)^2 [MOD 2^r+1] :=
    (Nat.modEq_iff_dvd' (show 1 ≤ (2^r)^2 from Nat.pow_pos (Nat.two_pow_pos _))).2 sq
  have power : ((2^r)^2)^(p-1) = a^(2*r) := by
    dsimp [a]
    simp only [←pow_mul]
    congr 1
    ring
  have divides : 2^r+1 ∣ a^(2*r)-1 := by
    apply (Nat.modEq_iff_dvd' (show 1 ≤ a^(2*r) from Nat.pow_pos (by omega))).mp
    simpa only [one_pow,power] using one.pow (p-1)
  have nz : a^(2*r)-1 ≠ 0 := by have := Nat.one_lt_pow (by omega : 2*r ≠ 0) ap; omega
  have v := Nat.factorization_le_iff_dvd (by positivity : 2^r+1 ≠ 0) nz |>.2 divides
  have vp := v p
  simp only [Nat.factorization_def _ hp] at vp ⊢
  have lte := padicValNat.pow_sub_pow hodd ap hF ndA (by omega : 2*r ≠ 0)
  simp only [one_pow] at lte
  have ba : padicValNat p (a-1) ≤ p := by
    rw [←Nat.factorization_def _ hp]
    apply Nat.factorization_le_of_le_pow
    calc
      a-1 ≤ 2^(p-1) := Nat.sub_le _ _
      _ ≤ p^(p-1) := Nat.pow_le_pow_left hp.two_le _
      _ ≤ p^p := Nat.pow_le_pow_right hp.pos (Nat.sub_le ..)
  have br := valuation_log hp (by omega : 0 < 2*r)
  rw [Nat.mul_comm 2 r,Nat.log_mul_base (by decide) hr.ne'] at br
  rw [Nat.mul_comm r 2] at br
  omega

private theorem sq_le_pow (j : ℕ) (hj : 5 ≤ j) : j^2 ≤ 2^j := by
  induction j, hj using Nat.le_induction with
  | base => decide
  | succ k hk ih =>
    rw [pow_succ 2]
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hk
    nlinarith [Nat.mul_le_mul_left 2 ih]

/-- For every fixed factor M, M times the number of prime factors of 2^r+1
is at most r for all sufficiently large r. -/
theorem few_prime_factors (M : ℕ) : ∃ R, ∀ r ≥ R, M * Ω (2^r+1) ≤ r := by
  let D := 4*(M+1)
  let P := 2^D
  let A := 4*(M+1)*(P+1)
  refine ⟨2^(A+P+10),?_⟩
  intro r hr
  have rpos : 0 < r := (Nat.two_pow_pos _).trans_le hr
  let j := Nat.log 2 r
  have hj : A+P+10 ≤ j := (Nat.le_log_iff_pow_le (by decide) rpos.ne').2 hr
  have jp : j^2 ≤ r := (sq_le_pow j (((by decide : 5 ≤ 10).trans (Nat.le_add_left 10 (A+P))).trans hj)).trans (Nat.pow_log_le_self _ rpos.ne')
  let n := 2^r+1
  let s := n.primeFactors.filter (fun p => p < P)
  let b := n.primeFactors.filter (fun p => ¬p < P)
  let E := n.factorization
  have split : Ω n = (∑ p ∈ s,E p)+(∑ p ∈ b,E p) := by
    rw [Finset.sum_filter_add_sum_filter_not]
    exact ArithmeticFunction.cardFactors_eq_sum_factorization
  have small (p : ℕ) (hp : p ∈ s) : E p ≤ P+j+1 := by
    obtain ⟨h1,h2⟩ := Finset.mem_filter.mp hp
    have ⟨prime,dvd,_⟩ := Nat.mem_primeFactors.mp h1
    have oddN : Odd n := by
      obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero rpos.ne'
      simp [n,pow_succ]
    have := small_prime_bound rpos prime (oddN.of_dvd_nat dvd)
    dsimp [E,n,j]
    omega
  have sc : s.card ≤ P := by simpa using Finset.card_le_card (show s ⊆ Finset.range P from fun p hp =>
    Finset.mem_range.mpr (Finset.mem_filter.mp hp).2)
  have sb : ∑ p ∈ s,E p ≤ P*(P+j+1) := calc
    _ ≤ ∑ _p ∈ s, (P+j+1) := Finset.sum_le_sum small
    _ ≤ _ := by simpa using Nat.mul_le_mul_right (P+j+1) sc
  have lb : D*(∑ p ∈ b,E p) ≤ r+1 := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    calc
      2^(D*∑ p ∈ b,E p) = ∏ p ∈ b,P^(E p) := by rw [pow_mul,Finset.prod_pow_eq_pow_sum]
      _ ≤ ∏ p ∈ b,p^(E p) := Finset.prod_le_prod' fun p hp =>
        Nat.pow_le_pow_left (by simpa using (Finset.mem_filter.mp hp).2 : P ≤ p) _
      _ ≤ ∏ p ∈ n.primeFactors,p^(E p) := Finset.prod_le_prod_of_subset_of_one_le
        (Finset.filter_subset ..) (fun _ _ => Nat.zero_le _) (fun p hp _ => Nat.pow_pos (Nat.prime_of_mem_primeFactors hp).pos)
      _ = n := by exact Nat.prod_factorization_pow_eq_self (by dsimp [n]; positivity)
      _ ≤ 2^(r+1) := by dsimp [n]; rw [pow_succ]; have := Nat.two_pow_pos r; omega
  have ss : 2*M*(∑ p ∈ s,E p) ≤ r := by
    have le : 2*M*P*(P+j+1) ≤ j*j := by
      have mul := Nat.mul_le_mul (show 4*M*P ≤ j by dsimp [A] at hj; nlinarith) (show P+j+1 ≤ j+j by omega)
      nlinarith
    nlinarith [Nat.mul_le_mul_left (2*M) sb]
  have bb : 2*M*(∑ p ∈ b,E p) ≤ r := by
    dsimp [D] at lb
    nlinarith
  change M*Ω n ≤ _
  rw [split]
  nlinarith

end GroupLabels.OddNeighbours
