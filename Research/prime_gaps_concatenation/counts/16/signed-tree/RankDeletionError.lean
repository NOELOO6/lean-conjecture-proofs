import SieveTreeErrors

namespace FiroozCount

/-- The arithmetic expression for a deletion, independent of its reported loss. -/
def rankAmount (kind : ℕ) (pc small atPrime : ℕ→ℕ) (d : SieveDeletion) :=
  if kind=0 then pc d.hi-pc d.lo
  else indexedJump pc small atPrime ⟨0,d.x,d.lo,d.hi,0⟩

/-- Check only the domain of the square or cubic formula at this row. -/
def rankDomain (kind cap bound : ℕ) (d : SieveDeletion) :=
  decide (0<d.x ∧ d.lo≤d.hi ∧ d.hi≤cap) &&
    (if kind=0 then decide (d.hi<d.x ∧ d.x<(d.lo+1)^2)
    else decide (kind=1 ∧ d.hi≤bound ∧ d.x/(d.lo+1)≤cap ∧ d.x/(d.lo+1)<(d.lo+1)^2))

/-- Once a domain is checked, the true contribution and recorded contribution may
be compared in aggregate. Individual reported losses need not be verified. -/
theorem rank_deletion_error {R : Type*} [CommRing R] {pc small atPrime : ℕ→ℕ} {cap bound kind : ℕ}
    (d : SieveDeletion) (rank : ∀ t≤cap,pc t=t.primeCounting)
    (localRank : ∀ t≤bound,small t=t.primeCounting)
    (index : ∀ t≤bound,t.Prime → atPrime (t.primeCounting-1)=t)
    (domain : rankDomain kind cap bound d = true) :
    (phi d.x d.lo.factorial : R) - (phi d.x d.hi.factorial : R) - d.loss =
      (rankAmount kind pc small atPrime d : R) - d.loss := by
  let z : SieveDeletion := { d with loss:=rankAmount kind pc small atPrime d }
  obtain ⟨left,right⟩ := Bool.and_eq_true_iff.mp domain
  obtain ⟨pos,ordered,cap'⟩ := of_decide_eq_true left
  have valid : z.Valid := by
    by_cases zero : kind=0
    · simp [zero] at right
      exact deletion_square z rank ordered cap' right.1 right.2 (by simp [z,rankAmount,zero])
    · simp only [if_neg zero,decide_eq_true_eq] at right
      exact deletion_cube z rank localRank index ordered cap' right.2.1 right.2.2.1 right.2.2.2
        (by simp [z,rankAmount,zero,indexedJump])
  have exactAmount := sub_eq_zero.mp (deletion_error_zero (R:=R) z pos valid)
  exact congrArg (· - (d.loss : R)) exactAmount

end FiroozCount
#print axioms FiroozCount.rank_deletion_error
