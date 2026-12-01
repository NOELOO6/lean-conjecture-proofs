import PrimeSegment

namespace FiroozCount.PrimeWeights
open Finset
open scoped BigOperators

/-- Four bit planes store one residue from 0 to 10 at every integer position. -/
def planeValue (a b c d i : ℕ) :=
  (a.testBit i).toNat + 2*(b.testBit i).toNat + 4*(c.testBit i).toNat + 8*(d.testBit i).toNat

def planeTotal (primes a b c d n : ℕ) :=
  rankPrefix (primes &&& a) n + 2*rankPrefix (primes &&& b) n +
  4*rankPrefix (primes &&& c) n + 8*rankPrefix (primes &&& d) n

private theorem sum_plane (s n mask a : ℕ)
    (good : ∀ i<n, mask.testBit i = true ↔ (s+i).Prime) (bound : n ≤ 524288) :
    (∑ i ∈ range n, if (s+i).Prime then (a.testBit i).toNat else 0) = rankPrefix (mask &&& a) n := by
  rw [rankPrefix_spec _ _ bound]
  unfold ones
  apply sum_congr rfl
  intro i hi
  rw [Nat.testBit_and]
  by_cases hp : (s+i).Prime
  · simp [hp,(good i (mem_range.mp hi)).mpr hp]
  · have off : mask.testBit i = false := Bool.eq_false_iff.mpr (fun h => hp ((good i (mem_range.mp hi)).mp h))
    simp [hp,off]

theorem sum_planes (s n mask a b c d : ℕ)
    (good : ∀ i<n, mask.testBit i = true ↔ (s+i).Prime) (bound : n ≤ 524288) :
    (∑ i ∈ range n, if (s+i).Prime then planeValue a b c d i else 0) = planeTotal mask a b c d n := by
  unfold planeTotal
  simp only [←sum_plane s n mask _ good bound, mul_sum, ←sum_add_distrib]
  apply sum_congr rfl
  intro i _
  by_cases h : (s+i).Prime <;> simp [h, planeValue]

end FiroozCount.PrimeWeights
#print axioms FiroozCount.PrimeWeights.sum_planes
