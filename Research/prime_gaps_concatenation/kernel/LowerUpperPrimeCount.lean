import DirectLoss
import UpperPrimeBand

namespace FiroozCount

private theorem actual_index (q : ℕ) (h : q.Prime) : Nat.nth Nat.Prime (q.primeCounting-1)=q := by
  have add := Nat.count_succ Nat.Prime q
  rw [if_pos h] at add
  have eq : q.primeCounting-1=Nat.count Nat.Prime q := by change Nat.count Nat.Prime (q+1)-1=_; omega
  rw [eq]; exact Nat.nth_count h

/-- The shared lower graph and the independently proved upper intervals meet at prime index 19,244. -/
theorem ten_quadrillion_rough_join
    (start : (215443:ℕ).primeCounting=19244) (finish : (861772:ℕ).primeCounting=68473)
    (lower : phi 9999999999999999 (215443:ℕ).factorial=460465621186423)
    (upper : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))
      19244 49229=46811866351027) : phi 9999999999999999 (861772:ℕ).factorial=413653754835396 := by
  have h:=direct_sieve_losses (x:=9999999999999999) (a:=215443) (y:=861772)
    (by decide) (fun q _ hp=>actual_index q hp)
  rw [start,finish,lower] at h
  change (_:ℤ)=460465621186423-(linearSum _ 19244 49229:ℤ) at h
  rw [upper] at h
  omega

end FiroozCount
#print axioms FiroozCount.ten_quadrillion_rough_join
