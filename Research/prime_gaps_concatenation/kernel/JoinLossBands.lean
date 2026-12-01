import ClusteredSlices
namespace FiroozCount

/-- Concatenate certificates for two consecutive parts of the same finite sum. -/
theorem join_loss_bands {f : ℕ → ℕ} {a n m v w : ℕ}
    (left : linearSum f a n = v) (right : linearSum f (a+n) m = w) :
    linearSum f a (n+m) = v+w := by
  rw [linear_add,left,right]

end FiroozCount
#print axioms FiroozCount.join_loss_bands
