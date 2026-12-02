import UpperPrimeBand
import Word14Table
import ConfirmedCensus12107243520To12610560000
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper63435To65871
theorem term65867 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65867 1=546153905 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=825883) (i:=65867) (t:=12108252621) (r:=546219771) (value:=546153905)
    ((fastPrime_spec 825883).mp (by decide +kernel))
    ((WordCert14.oracle 825882 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus12107243520To12610560000.rank825883 (by decide) (by decide) (by decide) (by decide)
theorem term65868 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65868 1=546150072 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=825889) (i:=65868) (t:=12108164656) (r:=546215939) (value:=546150072)
    ((fastPrime_spec 825889).mp (by decide +kernel))
    ((WordCert14.oracle 825888 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus12107243520To12610560000.rank825889 (by decide) (by decide) (by decide) (by decide)
theorem term65869 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65869 1=546131176 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=825919) (i:=65869) (t:=12107724849) (r:=546197044) (value:=546131176)
    ((fastPrime_spec 825919).mp (by decide +kernel))
    ((WordCert14.oracle 825918 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus12107243520To12610560000.rank825919 (by decide) (by decide) (by decide) (by decide)
theorem term65870 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65870 1=546113490 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=825947) (i:=65870) (t:=12107314391) (r:=546179359) (value:=546113490)
    ((fastPrime_spec 825947).mp (by decide +kernel))
    ((WordCert14.oracle 825946 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus12107243520To12610560000.rank825947 (by decide) (by decide) (by decide) (by decide)
theorem sum65867To65869 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65867 2=1092303977 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65867) (b:=65868) (n:=1) (m:=1) (total:=2) (v:=546153905) (w:=546150072) (value:=1092303977) (by decide) (by decide) (by decide) term65867 term65868
theorem sum65869To65871 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65869 2=1092244666 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65869) (b:=65870) (n:=1) (m:=1) (total:=2) (v:=546131176) (w:=546113490) (value:=1092244666) (by decide) (by decide) (by decide) term65869 term65870
theorem sum65867To65871 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 65867 4=2184548643 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=65867) (b:=65869) (n:=2) (m:=2) (total:=4) (v:=1092303977) (w:=1092244666) (value:=2184548643) (by decide) (by decide) (by decide) sum65867To65869 sum65869To65871
end FiroozCount.ConfirmedUpper63435To65871
