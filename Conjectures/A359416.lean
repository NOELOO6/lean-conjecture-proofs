/-
The right-to-left Doudna sequence

Does the right-to-left Doudna construction eventually use every positive integer?

Sycamore’s A359416 fills each open dyadic block in reverse order, choosing the least
unused odd-prime multiple of a previously filled parent. Every parent is revisited in all
sufficiently large blocks. This proves coverage by induction on prime factors, using the
same observation Karttunen made for the ternary variant A356867. The proof also relates
the chronological order to the displayed order, proves that the prime terms increase, and
proves a(2n) = 2a(n).

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A359416.md
-/

module

public import Conjectures.ReversedPrimeDoubling

/-! # Sycamore's right-to-left variant of the Doudna sequence -/
@[expose] public section
namespace Conjectures.ReverseDoudna

theorem permutation_order_bisection :
    (Function.Injective sequence ∧ ∀ m, 0<m → ∃ n, 0<n ∧ sequence n=m) ∧
    (∀ i j, i<j → (sequence i).Prime → (sequence j).Prime → sequence i<sequence j) ∧
    ∀ n, sequence (2*n)=2*sequence n :=
  ⟨⟨sequence_injective,coverage⟩,fun _ _ => printed_prime_order,even_bisection⟩

#print axioms permutation_order_bisection
end Conjectures.ReverseDoudna
