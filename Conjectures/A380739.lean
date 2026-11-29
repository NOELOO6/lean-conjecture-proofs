/-
Sycamore’s binary-weight permutation

Does the greedy sequence constrained by binary weight and common prime factors reach
every positive integer?

A380739 fixes powers of two. Every other positive integer chooses the least unused
different integer with the same binary weight and a common prime factor. Lean proves that
the sequence is an involution. It also proves that 2 is fixed and each odd prime p occurs
at position 2p, so the primes appear in increasing order.

The involution follows from a general greedy matching theorem for a symmetric relation.
For the prime positions, the proof first shows that the term at each even position n is
at most 2n. Counting even candidates in the same binary-weight class gives this bound.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A380739.md
-/

module

public import Conjectures.BinaryGreedyPrimes

/-! # A380739. Involution and exact positions of primes

For odd primes p the terms at positions p and 2p are 2p and p.
The prime 2 is fixed by the power-of-two clause.
-/

@[expose] public section
namespace Conjectures.BinaryGreedy

theorem prime_term {p : ℕ} (prime : p.Prime) (big : 2 < p) : a p=2*p := by
  have avail : ∀ k < p, a k≠2*p := by
    intro k hk eq
    rcases rel_actual k with ⟨e,_⟩|⟨hpos,_,_,_,hg⟩
    · omega
    · by_cases even : 2∣k
      · obtain ⟨u,rfl⟩:=even
        have := even_bound u
        omega
      · have c2 : k.Coprime 2 := (Nat.prime_two.coprime_iff_not_dvd.mpr even).symm
        have cp : k.Coprime p := (prime.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt hpos hk)).symm
        have one:=c2.mul_right cp
        change Nat.gcd k (2*p)=1 at one
        rw [eq,one] at hg
        omega
  have le:=greedy_le p (2*p) (Or.inr
    ⟨prime.pos,by omega,by omega,(wt_double p).symm,by rw [Nat.gcd_eq_left (dvd_mul_left _ _)];exact prime.one_lt⟩) avail
  have nopow : ¬PowTwo p := by
    rintro ⟨k,e⟩
    cases k with
    | zero => simp at e;omega
    | succ k =>
      have d : 2∣p := ⟨2^k,by rw [e,pow_succ']⟩
      rcases (Nat.dvd_prime prime).mp d with h|h <;> omega
  rcases rel_actual p with ⟨_,hz|hp⟩|⟨_,pos,ne,_,hg⟩
  · omega
  · contradiction
  · have d : p∣a p := by
      by_contra nd
      have g:=(prime.coprime_iff_not_dvd.mpr nd)
      exact (by change Nat.gcd p (a p)=1 at g;omega)
    obtain ⟨v,e⟩:=d
    rcases v with _|v
    · simp [e] at pos
    · rcases v with _|v
      · simp [e] at ne
      · have lower : 2*p ≤ a p := by rw [e];nlinarith
        omega

theorem prime_position {p : ℕ} (prime : p.Prime) (big : 2 < p) : a (2*p)=p := by
  rw [← prime_term prime big,involutive]

theorem prime_two_fixed : a 2=2 := fixed_power (k:=1) ⟨1,rfl⟩

end Conjectures.BinaryGreedy
