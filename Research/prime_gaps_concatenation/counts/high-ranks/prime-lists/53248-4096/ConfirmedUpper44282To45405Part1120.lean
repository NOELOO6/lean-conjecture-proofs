import UpperPrimeBand
import Word14Table
import ConfirmedCensus18147041280To18650357760
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper44282To45405
theorem term45402 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 45402 1=803933828 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=551017) (i:=45402) (t:=18148260398) (r:=803979229) (value:=803933828)
    ((fastPrime_spec 551017).mp (by decide +kernel))
    ((WordCert14.oracle 551016 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus18147041280To18650357760.rank551017 (by decide) (by decide) (by decide) (by decide)
theorem term45403 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 45403 1=803919989 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=551027) (i:=45403) (t:=18147931045) (r:=803965391) (value:=803919989)
    ((fastPrime_spec 551027).mp (by decide +kernel))
    ((WordCert14.oracle 551026 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus18147041280To18650357760.rank551027 (by decide) (by decide) (by decide) (by decide)
theorem term45404 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 45404 1=803903264 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=551039) (i:=45404) (t:=18147535836) (r:=803948667) (value:=803903264)
    ((fastPrime_spec 551039).mp (by decide +kernel))
    ((WordCert14.oracle 551038 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus18147041280To18650357760.rank551039 (by decide) (by decide) (by decide) (by decide)
theorem sum45403To45405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 45403 2=1607823253 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=45403) (b:=45404) (n:=1) (m:=1) (total:=2) (v:=803919989) (w:=803903264) (value:=1607823253) (by decide) (by decide) (by decide) term45403 term45404
theorem sum45402To45405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 45402 3=2411757081 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=45402) (b:=45403) (n:=1) (m:=2) (total:=3) (v:=803933828) (w:=1607823253) (value:=2411757081) (by decide) (by decide) (by decide) term45402 sum45403To45405
end FiroozCount.ConfirmedUpper44282To45405
