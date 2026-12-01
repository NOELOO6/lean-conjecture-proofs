import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.NumberTheory.PrimeCounting

namespace FiroozCount
open Finset
open scoped BigOperators

/-- Transpose a weighted sum of prime counts into one suffix weight per prime. -/
theorem sum_weighted_primeCounting {R : Type*} [CommSemiring R]
    (points : Finset ℕ) (bound : ℕ) (weight : ℕ → R)
    (within : ∀ t ∈ points, t ≤ bound) :
    ∑ t ∈ points, weight t * (t.primeCounting : R) =
      ∑ p ∈ bound.primesLE, ∑ t ∈ points with p ≤ t, weight t := by
  have slice (t : ℕ) (ht : t ∈ points) :
      (bound.primesLE.filter fun p => p ≤ t) = t.primesLE := by
    ext p
    simp only [mem_filter, Nat.mem_primesLE]
    exact ⟨fun ⟨⟨_, hp⟩, hl⟩ => ⟨hl, hp⟩,
      fun ⟨hl, hp⟩ => ⟨⟨hl.trans (within t ht), hp⟩, hl⟩⟩
  calc
    _ = ∑ t ∈ points, ∑ p ∈ bound.primesLE, if p ≤ t then weight t else 0 := by
      apply sum_congr rfl
      intro t ht
      rw [← sum_filter, slice t ht, sum_const, Nat.primesLE_card_eq_primeCounting, nsmul_eq_mul,
        mul_comm]
    _ = _ := by
      rw [sum_comm]
      simp only [sum_filter]

end FiroozCount
#print axioms FiroozCount.sum_weighted_primeCounting
