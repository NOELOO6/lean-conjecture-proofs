import TriangleCounter

namespace FiroozCount
open scoped BigOperators

/-- Transport a verified triangular query sum to the finite sum in Meissel's identity. -/
theorem semiprime_endpoint {pc : ℕ → ℕ} {sel : ℕ → Bool}
    {x y r limit c : ℕ} (oracle : ∀ t ≤ limit, pc t = t.primeCounting)
    (rt : x.sqrt = r) (sev : 7 ≤ r) (low : y ≤ r)
    (root : r ≤ limit) (upper : x / (y + 1) ≤ limit)
    (primes : desc sel (y+1) (r-y) = (fastList r).filter (fun p => y < p))
    (check : querySum sel (fun p => pc (x/p)) (y+1) (r-y) +
      triangleFast (pc y) - triangleFast (pc r) = c) :
    ∑ p ∈ outer x y, ((x/p).primeCounting - (p-1).primeCounting) = c := by
  subst r
  have sums : sumValues (fun p => (x/p).primeCounting) (outerList x y) =
      querySum sel (fun p => pc (x/p)) (y+1) (x.sqrt-y) := by
    unfold querySum
    rw [primes, fastList_spec]
    apply sumValues_congr
    intro p hp
    have mem : p ∈ outer x y := by
      rw [←outerList_spec sev, List.mem_toFinset]
      exact hp
    have lo : y+1 ≤ p := (mem_outer.mp mem).2.1
    exact (oracle _ ((Nat.div_le_div_left lo (by omega)).trans upper)).symm
  have eq := semiprime_triangle (x := x) sev low
  rw [semiprimeSum_spec Nat.primeCounting (fun _ _ => rfl) sev root upper, sums] at eq
  rw [oracle y (low.trans root), oracle _ root, triangleFast_spec, triangleFast_spec] at check
  omega

end FiroozCount
#print axioms FiroozCount.semiprime_endpoint
