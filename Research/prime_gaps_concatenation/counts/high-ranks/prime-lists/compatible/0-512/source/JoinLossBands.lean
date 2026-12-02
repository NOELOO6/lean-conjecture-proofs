import ClusteredSlices
namespace FiroozCount

/-- Concatenate certificates for two consecutive parts of the same finite sum. -/
theorem join_loss_bands {f : ℕ → ℕ} {a n m v w : ℕ}
    (left : linearSum f a n = v) (right : linearSum f (a+n) m = w) :
    linearSum f a (n+m) = v+w := by
  rw [linear_add,left,right]


theorem join_loss_values {f : ℕ → ℕ} {a b n m total v w value : ℕ}
    (cut : a+n=b) (length : n+m=total) (amount : v+w=value)
    (left : linearSum f a n=v) (right : linearSum f b m=w) :
    linearSum f a total=value := by
  rw [←cut] at right
  rw [←length,←amount]
  exact join_loss_bands left right

theorem single_loss_value {f : ℕ→ℕ} {i value : ℕ} (h : f i=value) :
    linearSum f i 1=value := by simpa [linearSum] using h

end FiroozCount
#print axioms FiroozCount.join_loss_bands
