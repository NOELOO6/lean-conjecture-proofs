import DirectLoss
namespace FiroozCount

private theorem lin_congr_interval {f g : ℕ→ℕ} (lo len : ℕ)
    (same : ∀ i,lo ≤ i → i < lo+len → f i=g i) : linearSum f lo len=linearSum g lo len := by
  induction len with
  | zero => rfl
  | succ k ih =>
    rw [linearSum,linearSum,ih (fun i l u=>same i l (by omega)),same (lo+k) (by omega) (by omega)]

/-- A completed interval of prime losses is independent of the chosen index oracle
and of any larger factorial cutoff once the interval ends below both cutoffs. -/
theorem transfer_losses {left right : ℕ→ℕ} {a b y z x lo len : ℕ}
    (lindex : ∀ q≤y,q.Prime → left (q.primeCounting-1)=q)
    (rindex : ∀ q≤z,q.Prime → right (q.primeCounting-1)=q)
    (ay : lo+len≤y.primeCounting) (az : lo+len≤z.primeCounting)
    (aa : lo+len≤a.primeCounting) (ab : lo+len≤b.primeCounting) :
    linearSum (fun i=>primeLoss x a (left i)) lo len=
      linearSum (fun i=>primeLoss x b (right i)) lo len := by
  apply lin_congr_interval
  intro i h hi
  rw [checked_nth lindex (hi.trans_le ay),checked_nth rindex (hi.trans_le az)]
  have l : Nat.nth Nat.Prime i<a+1:=Nat.nth_lt_of_lt_count (hi.trans_le aa)
  have r : Nat.nth Nat.Prime i<b+1:=Nat.nth_lt_of_lt_count (hi.trans_le ab)
  unfold primeLoss
  rw [Nat.min_eq_right (by omega : Nat.nth Nat.Prime i-1≤a),Nat.min_eq_right (by omega : Nat.nth Nat.Prime i-1≤b)]
end FiroozCount
#print axioms FiroozCount.transfer_losses
