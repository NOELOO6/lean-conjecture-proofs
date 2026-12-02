import UpperPrimeBand
import Word14Table
import ConfirmedCensus38783016960To39286333440
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper22400To22660
theorem term22656 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22656 1=1662432248 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=257783) (i:=22656) (t:=38792317569) (r:=1662454903) (value:=1662432248)
    ((fastPrime_spec 257783).mp (by decide +kernel))
    ((WordCert14.oracle 257782 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus38783016960To39286333440.rank257783 (by decide) (by decide) (by decide) (by decide)
theorem term22657 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22657 1=1662382994 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=257791) (i:=22657) (t:=38791113731) (r:=1662405650) (value:=1662382994)
    ((fastPrime_spec 257791).mp (by decide +kernel))
    ((WordCert14.oracle 257790 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus38783016960To39286333440.rank257791 (by decide) (by decide) (by decide) (by decide)
theorem term22658 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22658 1=1662346040 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=257797) (i:=22658) (t:=38790210902) (r:=1662368697) (value:=1662346040)
    ((fastPrime_spec 257797).mp (by decide +kernel))
    ((WordCert14.oracle 257796 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus38783016960To39286333440.rank257797 (by decide) (by decide) (by decide) (by decide)
theorem term22659 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22659 1=1662099335 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=257837) (i:=22659) (t:=38784193114) (r:=1662121993) (value:=1662099335)
    ((fastPrime_spec 257837).mp (by decide +kernel))
    ((WordCert14.oracle 257836 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus38783016960To39286333440.rank257837 (by decide) (by decide) (by decide) (by decide)
theorem sum22656To22658 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22656 2=3324815242 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22656) (b:=22657) (n:=1) (m:=1) (total:=2) (v:=1662432248) (w:=1662382994) (value:=3324815242) (by decide) (by decide) (by decide) term22656 term22657
theorem sum22658To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22658 2=3324445375 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22658) (b:=22659) (n:=1) (m:=1) (total:=2) (v:=1662346040) (w:=1662099335) (value:=3324445375) (by decide) (by decide) (by decide) term22658 term22659
theorem sum22656To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22656 4=6649260617 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22656) (b:=22658) (n:=2) (m:=2) (total:=4) (v:=3324815242) (w:=3324445375) (value:=6649260617) (by decide) (by decide) (by decide) sum22656To22658 sum22658To22660
end FiroozCount.ConfirmedUpper22400To22660
