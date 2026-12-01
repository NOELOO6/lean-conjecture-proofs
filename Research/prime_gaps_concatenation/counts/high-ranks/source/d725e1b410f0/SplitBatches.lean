import DagPackets
namespace FiroozCount

theorem batch_check_complete (test : ℕ→Bool) (lo n : ℕ)
    (all : ∀ i, lo ≤ i → i < lo+n → test i=true) : batchCheck test lo n=true := by
  induction n using Nat.strong_induction_on generalizing lo with
  | h n ih =>
    match n with
    | 0 => simp only [batchCheck]
    | 1 => simpa only [batchCheck] using all lo (by omega) (by omega)
    | k+2 =>
      rw [batchCheck,Bool.and_eq_true]
      exact ⟨ih _ (by omega) lo (fun i l u=>all i l (by omega)),
        ih _ (by omega) (lo+(k+2)/2) (fun i l u=>all i (by omega) (by omega))⟩

theorem batch_combine {test : ℕ→Bool} {lo a b : ℕ}
    (l : batchCheck test lo a=true) (r : batchCheck test (lo+a) b=true) :
    batchCheck test lo (a+b)=true := by
  apply batch_check_complete
  intro i low high
  by_cases cut : i<lo+a
  · exact batchCheck_ok _ _ _ l i low cut
  · exact batchCheck_ok _ _ _ r i (by omega) (by omega)
end FiroozCount
#print axioms FiroozCount.batch_combine
