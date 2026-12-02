import UpperPrimeBand
import Word14Table
import ConfirmedCensus26703421440To27206737920
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper31346To31861
theorem term31858 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 31858 1=1163113006 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=374447) (i:=31858) (t:=26706049187) (r:=1163144863) (value:=1163113006)
    ((fastPrime_spec 374447).mp (by decide +kernel))
    ((WordCert14.oracle 374446 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus26703421440To27206737920.rank374447 (by decide) (by decide) (by decide) (by decide)
theorem term31859 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 31859 1=1163071548 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=374461) (i:=31859) (t:=26705050726) (r:=1163103406) (value:=1163071548)
    ((fastPrime_spec 374461).mp (by decide +kernel))
    ((WordCert14.oracle 374460 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus26703421440To27206737920.rank374461 (by decide) (by decide) (by decide) (by decide)
theorem term31860 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 31860 1=1163006219 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=374483) (i:=31860) (t:=26703481867) (r:=1163038078) (value:=1163006219)
    ((fastPrime_spec 374483).mp (by decide +kernel))
    ((WordCert14.oracle 374482 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus26703421440To27206737920.rank374483 (by decide) (by decide) (by decide) (by decide)
theorem sum31859To31861 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 31859 2=2326077767 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=31859) (b:=31860) (n:=1) (m:=1) (total:=2) (v:=1163071548) (w:=1163006219) (value:=2326077767) (by decide) (by decide) (by decide) term31859 term31860
theorem sum31858To31861 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 31858 3=3489190773 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=31858) (b:=31859) (n:=1) (m:=2) (total:=3) (v:=1163113006) (w:=2326077767) (value:=3489190773) (by decide) (by decide) (by decide) term31858 sum31859To31861
end FiroozCount.ConfirmedUpper31346To31861
