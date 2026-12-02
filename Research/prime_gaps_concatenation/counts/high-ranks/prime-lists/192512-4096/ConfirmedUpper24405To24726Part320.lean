import UpperPrimeBand
import Word14Table
import ConfirmedCensus35259801600To35763118080
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper24405To24726
theorem term24725 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24725 1=1517263789 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=283609) (i:=24725) (t:=35259811924) (r:=1517288513) (value:=1517263789)
    ((fastPrime_spec 283609).mp (by decide +kernel))
    ((WordCert14.oracle 283608 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus35259801600To35763118080.rank283609 (by decide) (by decide) (by decide) (by decide)
end FiroozCount.ConfirmedUpper24405To24726
