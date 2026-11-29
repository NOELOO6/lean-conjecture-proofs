/-
Sycamore’s greedy permutation

Does Sycamore’s rule for introducing and reusing prime factors enumerate all positive
integers?

In A382868 each step gives priority to the least prime factor newly introduced by the
preceding term. If there is none, it selects the least unused number sharing a prime with
that term. The first multiple of each new prime q is rq, where r is the prime used for
that step, and the next term is q. This forces 2 to be selected arbitrarily late and
every even number to occur. The occurrences of 2p^k then force coverage of every multiple
of every prime p. The sequence lists each positive integer exactly once and its prime
terms occur in increasing order.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A382868.md
-/

module

public import Conjectures.GreedyPrimeCoverage

/-! # The greedy permutation A382868 has its primes in increasing order -/
@[expose] public section
namespace Conjectures.GreedyPrimeSteps
open Finset

private theorem first_index {q : ℕ} (hq : q.Prime) (h2 : 2<q) {j : ℕ} (hj : q∣a j) :
    ∃ n, n+2 ≤ j ∧ firstAt q (n+2) := by
  classical
  have ex : ∃ i, q ∣ a i := ⟨j,hj⟩
  let t := Nat.find ex
  have hf : firstAt q t := ⟨Nat.find_spec ex,fun _ hi => Nat.find_min ex hi⟩
  have ht : 2≤t := by
    by_contra! h
    have dis : t=0 ∨ t=1 := by omega
    have hd := hf.1
    rcases dis with e|e
    · rw [e,a_zero] at hd
      exact hq.not_dvd_one hd
    · rw [e,a_one] at hd
      have := Nat.le_of_dvd (by decide : 0<2) hd
      omega
  refine ⟨t-2,?_⟩
  rw [Nat.sub_add_cancel ht]
  exact ⟨Nat.find_min' ex hj,hf⟩

theorem smaller_precedes {p q j : ℕ} (hp : p.Prime) (hq : q.Prime) (hlt : p<q)
    (hj : a j=q) : ∃ i<j, a i=p := by
  have hq2 : 2<q := lt_of_le_of_lt hp.two_le hlt
  obtain ⟨n,_,hf⟩ := first_index hq hq2 (j:=j) (by rw [hj])
  have ej : j=n+3 := injective (hj.trans (arrival_prime hq hf).symm)
  by_cases e : p=2
  · exact ⟨1,by omega,e.symm⟩
  obtain ⟨k,hk,hd⟩ := earlier_prime_factor hq hf hp hlt
  obtain ⟨u,hu,hfu⟩ := first_index hp (by have := hp.two_le; omega) hd
  exact ⟨u+3,by omega,arrival_prime hp hfu⟩

theorem ordered_primes {i j : ℕ} (hij : i<j) (hi : (a i).Prime) (hj : (a j).Prime) :
    a i<a j := by
  rcases lt_trichotomy (a i) (a j) with h|h|h
  · exact h
  · exact (fresh hij h).elim
  · obtain ⟨k,hk,e⟩ := smaller_precedes hj hi h (j:=i) rfl
    have := injective e
    omega

theorem permutation_and_primes :
    (Function.Injective a ∧ ∀ m, (∃ i, a i=m) ↔ 0<m) ∧
    ∀ i j, i<j → (a i).Prime → (a j).Prime → a i<a j := by
  refine ⟨⟨injective,fun m => ⟨?_,covers⟩⟩,fun _ _ => ordered_primes⟩
  rintro ⟨i,rfl⟩
  cases i with
  | zero => decide
  | succ k => exact Nat.zero_lt_of_lt (big k)

#print axioms permutation_and_primes

end Conjectures.GreedyPrimeSteps
