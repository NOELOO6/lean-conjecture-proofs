import UpperPrimeBand
import Word14Table
import ConfirmedCensus18650357760To19153674240
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper43225To44282
theorem term44281 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 44281 1=825227663 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=536149) (i:=44281) (t:=18651531570) (r:=825271943) (value:=825227663)
    ((fastPrime_spec 536149).mp (by decide +kernel))
    ((WordCert14.oracle 536148 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus18650357760To19153674240.rank536149 (by decide) (by decide) (by decide) (by decide)
end FiroozCount.ConfirmedUpper43225To44282
