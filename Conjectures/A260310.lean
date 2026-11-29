/-
Balanced prime-divisor sums

What restrictions do balanced prime-divisor sums impose on the two integers, and do
Wilson’s proposed ordering and divisibility rules follow?

Every nontrivial balanced pair in Wilson’s enumeration contains exactly one prime. Two
pairs, (29,820, 35,407) and (34,350, 35,407), refute the strict-increase conjecture and
appear in Wilson’s table. The distinct pair (140,140, 141,601) refutes the conjecture
that a smaller composite member must be divisible by six.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A260310.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.PrimeFin

/-! # Two counterexamples and a prime classification for OEIS A260310

We use the individually unbalanced pairs enumerated by Wilson’s code.
Each balanced pair has exactly one prime. Its larger member can repeat,
and its smaller composite need not be divisible by six.
-/

@[expose] public section
namespace Conjectures.BalancedPrimeSums

def primeSum (n : Nat) := ∑ p ∈ n.primeFactors, p
def cofactorSum (n : Nat) := ∑ p ∈ n.primeFactors, n/p

/-- Ordered from smaller to larger, with individually balanced numbers
excluded, as in Wilson's enumeration for A260310. -/
def balanced (a b : Nat) : Prop :=
  0 < a ∧ a < b ∧ primeSum a+primeSum b=cofactorSum a+cofactorSum b ∧
    primeSum b ≠ cofactorSum b

private theorem prime_sums {p : Nat} (hp : Nat.Prime p) :
    primeSum p=p ∧ cofactorSum p=1 := by
  simp [primeSum,cofactorSum,hp.primeFactors,Nat.div_self hp.pos]

/-- If one prime divisor exceeds its cofactor, exchange it with a
prime divisor of that cofactor. All remaining prime divisors are
bounded by their own cofactors. -/
theorem primeSum_le_of_composite {n : Nat} (hn : 0 < n) (np : ¬ Nat.Prime n) :
    primeSum n ≤ cofactorSum n := by
  by_cases direct : ∀ p ∈ n.primeFactors, p ≤ n/p
  · exact Finset.sum_le_sum direct
  push Not at direct
  obtain ⟨p,hp,big⟩ := direct
  have pp := Nat.prime_of_mem_primeFactors hp
  have pd := Nat.dvd_of_mem_primeFactors hp
  have id := Nat.mul_div_cancel' pd
  have two : 2 ≤ n/p := by
    by_contra! small
    interval_cases h : n/p
    · rw [Nat.mul_zero] at id; omega
    · rw [Nat.mul_one] at id; exact np (id ▸ pp)
  let q := (n/p).minFac
  have qp : q.Prime := Nat.minFac_prime (by omega)
  have qd : q ∣ n/p := Nat.minFac_dvd _
  have qe : q ≠ p := by
    have := Nat.le_of_dvd (by omega : 0<n/p) qd
    omega
  have hq : q ∈ n.primeFactors := Nat.mem_primeFactors.mpr
    ⟨qp,dvd_trans qd (Nat.div_dvd_of_dvd pd),hn.ne'⟩
  have pair (r : Nat) (hr : r ∈ n.primeFactors) (ne : r ≠ p) :
      r ≤ n/p ∧ p ≤ n/r := by
    have rp := Nat.prime_of_mem_primeFactors hr
    have cop := (Nat.coprime_primes pp rp).mpr ne.symm
    have div := cop.mul_dvd_of_dvd_of_dvd pd (Nat.dvd_of_mem_primeFactors hr)
    have bound := Nat.le_of_dvd hn div
    exact ⟨(Nat.le_div_iff_mul_le pp.pos).mpr (by simpa [Nat.mul_comm] using bound),
      (Nat.le_div_iff_mul_le rp.pos).mpr bound⟩
  let swap := Equiv.swap p q
  have stays (r : Nat) : r ∈ n.primeFactors ↔ swap r ∈ n.primeFactors := by
    by_cases a : r=p
    · subst r; simp [swap,hp,hq]
    by_cases b : r=q
    · subst r; simp [swap,hp,hq]
    simp [swap,Equiv.swap_apply_of_ne_of_ne a b]
  have eq : primeSum n=∑ r ∈ n.primeFactors, swap r :=
    Finset.sum_equiv swap stays (fun r _ => by simp [swap])
  rw [eq]
  apply Finset.sum_le_sum
  intro r hr
  by_cases a : r=p
  · subst r; simpa [swap] using (pair q hq qe).1
  by_cases b : r=q
  · subst r; simpa [swap] using (pair q hq qe).2
  rw [show swap r=r from Equiv.swap_apply_of_ne_of_ne a b]
  exact ((pair r hr a).1.trans big.le).trans (pair r hr a).2

theorem positive_imbalance_iff_prime {n : Nat} (hn : 0<n) :
    cofactorSum n < primeSum n ↔ n.Prime := by
  constructor
  · intro h
    by_contra no
    exact (not_lt_of_ge (primeSum_le_of_composite hn no)) h
  · intro hp
    obtain ⟨a,b⟩ := prime_sums hp
    rw [a,b]
    exact hp.one_lt

theorem one_prime {a b : Nat} (h : balanced a b) : a.Prime ↔ ¬ b.Prime := by
  obtain ⟨ap,ab,eq,ne⟩ := h
  have bp := ap.trans ab
  constructor
  · intro pa pb
    have u := (positive_imbalance_iff_prime ap).2 pa
    have v := (positive_imbalance_iff_prime bp).2 pb
    omega
  · intro nb
    have v := primeSum_le_of_composite bp nb
    exact (positive_imbalance_iff_prime ap).1 (by omega)

private theorem sums_29820 : primeSum 29820=88 ∧ cofactorSum 29820=35494 := by
  have factors : Nat.primeFactors 29820=({2,3,5,7,71} : Finset Nat) := by
    rw [show 29820=2^2*3*5*7*71 by decide]
    simp (disch := decide) only [Nat.primeFactors_mul,Nat.primeFactors_pow]
    simp (disch := norm_num) only [Nat.Prime.primeFactors]
    decide
  unfold primeSum cofactorSum
  rw [factors]
  decide

private theorem sums_34350 : primeSum 34350=239 ∧ cofactorSum 34350=35645 := by
  have factors : Nat.primeFactors 34350=({2,3,5,229} : Finset Nat) := by
    rw [show 34350=2*3*5^2*229 by decide]
    simp (disch := decide) only [Nat.primeFactors_mul,Nat.primeFactors_pow]
    simp (disch := norm_num) only [Nat.Prime.primeFactors]
    decide
  unfold primeSum cofactorSum
  rw [factors]
  decide

private theorem sums_35407 : primeSum 35407=35407 ∧ cofactorSum 35407=1 := by
  exact prime_sums (by norm_num)

private theorem sums_140140 : primeSum 140140=38 ∧ cofactorSum 140140=141638 := by
  have factors : Nat.primeFactors 140140=({2,5,7,11,13} : Finset Nat) := by
    rw [show 140140=2^2*5*7^2*11*13 by decide]
    simp (disch := decide) only [Nat.primeFactors_mul,Nat.primeFactors_pow]
    simp (disch := norm_num) only [Nat.Prime.primeFactors]
    decide
  unfold primeSum cofactorSum
  rw [factors]
  decide

private theorem sums_141601 : primeSum 141601=141601 ∧ cofactorSum 141601=1 := by
  exact prime_sums (by norm_num)

theorem collision : balanced 29820 35407 ∧ balanced 34350 35407 := by
  norm_num [balanced,sums_29820.1,sums_29820.2,sums_34350.1,sums_34350.2,
    sums_35407.1,sums_35407.2]

theorem six_counterexample : balanced 140140 141601 ∧ ¬ Nat.Prime 140140 ∧ ¬ 6 ∣ 140140 := by
  norm_num [balanced,sums_140140.1,sums_140140.2,sums_141601.1,sums_141601.2]

theorem printed_claims_false : ¬ ((∀ a b c, balanced a c → balanced b c → a=b) ∧
    (∀ a b, balanced a b → (a.Prime ↔ ¬ b.Prime) ∧ (¬ a.Prime → 6 ∣ a))) := by
  intro h
  have impossible := h.1 _ _ _ collision.1 collision.2
  omega

end Conjectures.BalancedPrimeSums
