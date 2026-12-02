import UpperPrimeBand
import Word14Table
import ConfirmedCensus24690155520To25193472000
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper33614To34224
theorem term34222 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 34222 1=1079056079 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=405001) (i:=34222) (t:=24691297058) (r:=1079090300) (value:=1079056079)
    ((fastPrime_spec 405001).mp (by decide +kernel))
    ((WordCert14.oracle 405000 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus24690155520To25193472000.rank405001 (by decide) (by decide) (by decide) (by decide)
theorem term34223 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 34223 1=1079030736 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=405011) (i:=34223) (t:=24690687413) (r:=1079064958) (value:=1079030736)
    ((fastPrime_spec 405011).mp (by decide +kernel))
    ((WordCert14.oracle 405010 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus24690155520To25193472000.rank405011 (by decide) (by decide) (by decide) (by decide)
theorem sum34222To34224 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 34222 2=2158086815 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=34222) (b:=34223) (n:=1) (m:=1) (total:=2) (v:=1079056079) (w:=1079030736) (value:=2158086815) (by decide) (by decide) (by decide) term34222 term34223
end FiroozCount.ConfirmedUpper33614To34224
