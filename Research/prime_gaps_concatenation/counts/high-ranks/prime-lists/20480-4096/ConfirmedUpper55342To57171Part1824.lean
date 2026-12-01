import UpperPrimeBand
import Word14Table
import ConfirmedCensus14120509440To14623825920
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper55342To57171
theorem term57166 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57166 1=632583729 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=708137) (i:=57166) (t:=14121561223) (r:=632640894) (value:=632583729)
    ((fastPrime_spec 708137).mp (by decide +kernel))
    ((WordCert14.oracle 708136 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus14120509440To14623825920.rank708137 (by decide) (by decide) (by decide) (by decide)
theorem term57167 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57167 1=632582028 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=708139) (i:=57167) (t:=14121521339) (r:=632639194) (value:=632582028)
    ((fastPrime_spec 708139).mp (by decide +kernel))
    ((WordCert14.oracle 708138 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus14120509440To14623825920.rank708139 (by decide) (by decide) (by decide) (by decide)
theorem term57168 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57168 1=632563314 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=708161) (i:=57168) (t:=14121082635) (r:=632620481) (value:=632563314)
    ((fastPrime_spec 708161).mp (by decide +kernel))
    ((WordCert14.oracle 708160 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus14120509440To14623825920.rank708161 (by decide) (by decide) (by decide) (by decide)
theorem term57169 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57169 1=632561605 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=708163) (i:=57169) (t:=14121042754) (r:=632618773) (value:=632561605)
    ((fastPrime_spec 708163).mp (by decide +kernel))
    ((WordCert14.oracle 708162 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus14120509440To14623825920.rank708163 (by decide) (by decide) (by decide) (by decide)
theorem term57170 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57170 1=632547864 := by
  apply single_loss_value (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)))
  exact upper_nth_loss (x:=9999999999999999) (y:=861772) (q:=708179) (i:=57170) (t:=14120723715) (r:=632605033) (value:=632547864)
    ((fastPrime_spec 708179).mp (by decide +kernel))
    ((WordCert14.oracle 708178 (by decide)).symm.trans (by decide +kernel))
    (by decide) _root_.ConfirmedCensus14120509440To14623825920.rank708179 (by decide) (by decide) (by decide) (by decide)
theorem sum57166To57168 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57166 2=1265165757 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=57166) (b:=57167) (n:=1) (m:=1) (total:=2) (v:=632583729) (w:=632582028) (value:=1265165757) (by decide) (by decide) (by decide) term57166 term57167
theorem sum57169To57171 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57169 2=1265109469 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=57169) (b:=57170) (n:=1) (m:=1) (total:=2) (v:=632561605) (w:=632547864) (value:=1265109469) (by decide) (by decide) (by decide) term57169 term57170
theorem sum57168To57171 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57168 3=1897672783 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=57168) (b:=57169) (n:=1) (m:=2) (total:=3) (v:=632563314) (w:=1265109469) (value:=1897672783) (by decide) (by decide) (by decide) term57168 sum57169To57171
theorem sum57166To57171 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 57166 5=3162838540 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=57166) (b:=57168) (n:=2) (m:=3) (total:=5) (v:=1265165757) (w:=1897672783) (value:=3162838540) (by decide) (by decide) (by decide) sum57166To57168 sum57168To57171
end FiroozCount.ConfirmedUpper55342To57171
