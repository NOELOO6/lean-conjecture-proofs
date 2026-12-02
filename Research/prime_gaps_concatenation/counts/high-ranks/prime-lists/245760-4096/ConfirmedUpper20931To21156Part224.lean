import UpperPrimeBand
import Word14Table
import ConfirmedCensus41802915840To42306232320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20931To21156
theorem term21155 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21155 1=1785839456 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=239201) (i:=21155) (t:=41805845293) (r:=1785860610) (value:=1785839456)
    ((fastPrime_spec 239201).mp (by decide +kernel))
    ((WordCert14.oracle 239200 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus41802915840To42306232320.rank239201 (by decide) (by decide) (by decide) (by decide)
end FiroozCount.ConfirmedUpper20931To21156
