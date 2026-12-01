import LinkedLossReceipts

namespace FiroozCount

/-- Check the table indices once, then evaluate the grid sum at literal coordinates. -/
def gridCoordinates (small : ℕ → ℕ) (bound : ℕ) (d : SieveDeletion)
    (x start count value : ℕ) : Bool :=
  decide (d.lo ≤ d.hi ∧ d.hi ≤ bound ∧ 0 < start ∧ small d.lo = start ∧
    small d.hi - small d.lo = count ∧ d.x = x ∧ d.loss = value)

theorem grid_checked_at {cache : ℕ → ℕ → Option ℕ} {small atPrime : ℕ → ℕ}
    {bound x start count value : ℕ} {d : SieveDeletion}
    (coords : gridCoordinates small bound d x start count value = true)
    (sum : optionalSum (gridTerms cache atPrime x) start count = some value) :
    deletionCheck cache small small atPrime bound bound 2 d = true := by
  obtain ⟨le, high, pos, a, n, xx, vv⟩ := of_decide_eq_true coords
  simp only [deletionCheck, OfNat.ofNat_ne_zero, Nat.reduceEqDiff, if_false]
  apply decide_eq_true
  refine ⟨True.intro, le, high, a ▸ pos, ?_⟩
  rw [n,a,xx,vv]
  exact sum

theorem certified_single_check {f : ℕ → Bool} {j : ℕ} (h : f j = true) :
    ∀ i, j ≤ i → i < j+1 → f i = true := by
  intro i lo hi
  have eq : i = j := by omega
  exact eq ▸ h

/-- Bounded grid sums may themselves be split across independent kernel proofs. -/
theorem optional_sum_append_some {f : ℕ → Option ℕ} {start left right v w : ℕ}
    (first : optionalSum f start left = some v)
    (second : optionalSum f (start+left) right = some w) :
    optionalSum f start (left+right) = some (v+w) := by
  induction right generalizing w with
  | zero =>
    simp [optionalSum] at second
    subst w
    simpa using first
  | succ n ih =>
    rw [optionalSum] at second
    cases prev : optionalSum f (start+left) n with
    | none => simp [prev] at second
    | some z =>
      cases item : f (start+left+n) with
      | none => simp [prev,item] at second
      | some val =>
        simp [prev,item] at second
        subst w
        rw [Nat.add_succ,optionalSum,ih prev]
        simp [←Nat.add_assoc,item]

end FiroozCount
#print axioms FiroozCount.grid_checked_at
#print axioms FiroozCount.optional_sum_append_some
