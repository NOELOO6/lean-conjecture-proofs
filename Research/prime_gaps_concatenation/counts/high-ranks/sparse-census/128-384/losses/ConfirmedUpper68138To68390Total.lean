import ConfirmedUpper68138To68390Part0
import ConfirmedUpper68138To68390Part32
import ConfirmedUpper68138To68390Part64
import ConfirmedUpper68138To68390Part96
import ConfirmedUpper68138To68390Part128
import ConfirmedUpper68138To68390Part160
import ConfirmedUpper68138To68390Part192
import ConfirmedUpper68138To68390Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper68138To68390
theorem sum68138To68202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 64=33718849228 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68170) (n:=32) (m:=32) (total:=64) (v:=16863528853) (w:=16855320375) (value:=33718849228) (by decide) (by decide) (by decide) sum68138To68170 sum68170To68202
theorem sum68202To68266 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68202 64=33685412656 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68202) (b:=68234) (n:=32) (m:=32) (total:=64) (v:=16847280880) (w:=16838131776) (value:=33685412656) (by decide) (by decide) (by decide) sum68202To68234 sum68234To68266
theorem sum68138To68266 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 128=67404261884 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68202) (n:=64) (m:=64) (total:=128) (v:=33718849228) (w:=33685412656) (value:=67404261884) (by decide) (by decide) (by decide) sum68138To68202 sum68202To68266
theorem sum68266To68330 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68266 64=33651255026 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68266) (b:=68298) (n:=32) (m:=32) (total:=64) (v:=16829944593) (w:=16821310433) (value:=33651255026) (by decide) (by decide) (by decide) sum68266To68298 sum68298To68330
theorem sum68330To68390 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68330 60=31518343227 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68330) (b:=68362) (n:=32) (m:=28) (total:=60) (v:=16813223433) (w:=14705119794) (value:=31518343227) (by decide) (by decide) (by decide) sum68330To68362 sum68362To68390
theorem sum68266To68390 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68266 124=65169598253 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68266) (b:=68330) (n:=64) (m:=60) (total:=124) (v:=33651255026) (w:=31518343227) (value:=65169598253) (by decide) (by decide) (by decide) sum68266To68330 sum68330To68390
theorem sum68138To68390 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 252=132573860137 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68266) (n:=128) (m:=124) (total:=252) (v:=67404261884) (w:=65169598253) (value:=132573860137) (by decide) (by decide) (by decide) sum68138To68266 sum68266To68390
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 252=132573860137 := sum68138To68390
end FiroozCount.ConfirmedUpper68138To68390
#print axioms FiroozCount.ConfirmedUpper68138To68390.total
