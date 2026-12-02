import UpperPrimeBand
import Word14Table
import ConfirmedCensus36769751040To37273067520
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper23509To23801
theorem term23797 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23797 1=1579718894 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=271903) (i:=23797) (t:=36777821502) (r:=1579742690) (value:=1579718894)
    ((fastPrime_spec 271903).mp (by decide +kernel))
    ((WordCert14.oracle 271902 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus36769751040To37273067520.rank271903 (by decide) (by decide) (by decide) (by decide)
theorem term23798 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23798 1=1579629928 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=271919) (i:=23798) (t:=36775657456) (r:=1579653725) (value:=1579629928)
    ((fastPrime_spec 271919).mp (by decide +kernel))
    ((WordCert14.oracle 271918 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus36769751040To37273067520.rank271919 (by decide) (by decide) (by decide) (by decide)
theorem term23799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23799 1=1579585573 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=271927) (i:=23799) (t:=36774575529) (r:=1579609371) (value:=1579585573)
    ((fastPrime_spec 271927).mp (by decide +kernel))
    ((WordCert14.oracle 271926 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus36769751040To37273067520.rank271927 (by decide) (by decide) (by decide) (by decide)
theorem term23800 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23800 1=1579518593 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=271939) (i:=23800) (t:=36772952757) (r:=1579542392) (value:=1579518593)
    ((fastPrime_spec 271939).mp (by decide +kernel))
    ((WordCert14.oracle 271938 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus36769751040To37273067520.rank271939 (by decide) (by decide) (by decide) (by decide)
theorem sum23797To23799 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23797 2=3159348822 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23797) (b:=23798) (n:=1) (m:=1) (total:=2) (v:=1579718894) (w:=1579629928) (value:=3159348822) (by decide) (by decide) (by decide) term23797 term23798
theorem sum23799To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23799 2=3159104166 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23799) (b:=23800) (n:=1) (m:=1) (total:=2) (v:=1579585573) (w:=1579518593) (value:=3159104166) (by decide) (by decide) (by decide) term23799 term23800
theorem sum23797To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23797 4=6318452988 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23797) (b:=23799) (n:=2) (m:=2) (total:=4) (v:=3159348822) (w:=3159104166) (value:=6318452988) (by decide) (by decide) (by decide) sum23797To23799 sum23799To23801
end FiroozCount.ConfirmedUpper23509To23801
