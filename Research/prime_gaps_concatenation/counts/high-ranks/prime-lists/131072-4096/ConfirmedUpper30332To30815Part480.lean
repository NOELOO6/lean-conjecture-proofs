import UpperPrimeBand
import Word14Table
import ConfirmedCensus27710054400To28213370880
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper30332To30815
theorem term30812 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 30812 1=1204988149 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=360853) (i:=30812) (t:=27712115459) (r:=1205018960) (value:=1204988149)
    ((fastPrime_spec 360853).mp (by decide +kernel))
    ((WordCert14.oracle 360852 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus27710054400To28213370880.rank360853 (by decide) (by decide) (by decide) (by decide)
theorem term30813 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 30813 1=1204956113 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=360863) (i:=30813) (t:=27711347519) (r:=1204986925) (value:=1204956113)
    ((fastPrime_spec 360863).mp (by decide +kernel))
    ((WordCert14.oracle 360862 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus27710054400To28213370880.rank360863 (by decide) (by decide) (by decide) (by decide)
theorem term30814 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 30814 1=1204937025 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=360869) (i:=30814) (t:=27710886776) (r:=1204967838) (value:=1204937025)
    ((fastPrime_spec 360869).mp (by decide +kernel))
    ((WordCert14.oracle 360868 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus27710054400To28213370880.rank360869 (by decide) (by decide) (by decide) (by decide)
theorem sum30813To30815 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 30813 2=2409893138 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=30813) (b:=30814) (n:=1) (m:=1) (total:=2) (v:=1204956113) (w:=1204937025) (value:=2409893138) (by decide) (by decide) (by decide) term30813 term30814
theorem sum30812To30815 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 30812 3=3614881287 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=30812) (b:=30813) (n:=1) (m:=2) (total:=3) (v:=1204988149) (w:=2409893138) (value:=3614881287) (by decide) (by decide) (by decide) term30812 sum30813To30815
end FiroozCount.ConfirmedUpper30332To30815
