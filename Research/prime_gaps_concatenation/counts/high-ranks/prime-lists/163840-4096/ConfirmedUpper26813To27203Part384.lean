import UpperPrimeBand
import Word14Table
import ConfirmedCensus31736586240To32239902720
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper26813To27203
theorem term27197 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27197 1=1372215949 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315013) (i:=27197) (t:=31744721646) (r:=1372243145) (value:=1372215949)
    ((fastPrime_spec 315013).mp (by decide +kernel))
    ((WordCert14.oracle 315012 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315013 (by decide) (by decide) (by decide) (by decide)
theorem term27198 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27198 1=1372115688 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315037) (i:=27198) (t:=31742303285) (r:=1372142885) (value:=1372115688)
    ((fastPrime_spec 315037).mp (by decide +kernel))
    ((WordCert14.oracle 315036 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315037 (by decide) (by decide) (by decide) (by decide)
theorem term27199 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27199 1=1372074074 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315047) (i:=27199) (t:=31741295743) (r:=1372101272) (value:=1372074074)
    ((fastPrime_spec 315047).mp (by decide +kernel))
    ((WordCert14.oracle 315046 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315047 (by decide) (by decide) (by decide) (by decide)
theorem term27200 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27200 1=1372023942 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315059) (i:=27200) (t:=31740086777) (r:=1372051141) (value:=1372023942)
    ((fastPrime_spec 315059).mp (by decide +kernel))
    ((WordCert14.oracle 315058 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315059 (by decide) (by decide) (by decide) (by decide)
theorem term27201 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27201 1=1371990705 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315067) (i:=27201) (t:=31739280851) (r:=1372017905) (value:=1371990705)
    ((fastPrime_spec 315067).mp (by decide +kernel))
    ((WordCert14.oracle 315066 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315067 (by decide) (by decide) (by decide) (by decide)
theorem term27202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27202 1=1371924146 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=315083) (i:=27202) (t:=31737669122) (r:=1371951347) (value:=1371924146)
    ((fastPrime_spec 315083).mp (by decide +kernel))
    ((WordCert14.oracle 315082 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus31736586240To32239902720.rank315083 (by decide) (by decide) (by decide) (by decide)
theorem sum27198To27200 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27198 2=2744189762 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=27198) (b:=27199) (n:=1) (m:=1) (total:=2) (v:=1372115688) (w:=1372074074) (value:=2744189762) (by decide) (by decide) (by decide) term27198 term27199
theorem sum27197To27200 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27197 3=4116405711 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=27197) (b:=27198) (n:=1) (m:=2) (total:=3) (v:=1372215949) (w:=2744189762) (value:=4116405711) (by decide) (by decide) (by decide) term27197 sum27198To27200
theorem sum27201To27203 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27201 2=2743914851 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=27201) (b:=27202) (n:=1) (m:=1) (total:=2) (v:=1371990705) (w:=1371924146) (value:=2743914851) (by decide) (by decide) (by decide) term27201 term27202
theorem sum27200To27203 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27200 3=4115938793 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=27200) (b:=27201) (n:=1) (m:=2) (total:=3) (v:=1372023942) (w:=2743914851) (value:=4115938793) (by decide) (by decide) (by decide) term27200 sum27201To27203
theorem sum27197To27203 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 27197 6=8232344504 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=27197) (b:=27200) (n:=3) (m:=3) (total:=6) (v:=4116405711) (w:=4115938793) (value:=8232344504) (by decide) (by decide) (by decide) sum27197To27200 sum27200To27203
end FiroozCount.ConfirmedUpper26813To27203
