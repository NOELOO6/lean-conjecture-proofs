import ConfirmedUpper68138To68473Part0
import ConfirmedUpper68138To68473Part32
import ConfirmedUpper68138To68473Part64
import ConfirmedUpper68138To68473Part96
import ConfirmedUpper68138To68473Part128
import ConfirmedUpper68138To68473Part160
import ConfirmedUpper68138To68473Part192
import ConfirmedUpper68138To68473Part224
import ConfirmedUpper68138To68473Part256
import ConfirmedUpper68138To68473Part288
import ConfirmedUpper68138To68473Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper68138To68473
theorem sum68138To68202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 64=33718849228 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68170) (n:=32) (m:=32) (total:=64) (v:=16863528853) (w:=16855320375) (value:=33718849228) (by decide) (by decide) (by decide) sum68138To68170 sum68170To68202
theorem sum68234To68298 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68234 64=33668076369 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68234) (b:=68266) (n:=32) (m:=32) (total:=64) (v:=16838131776) (w:=16829944593) (value:=33668076369) (by decide) (by decide) (by decide) sum68234To68266 sum68266To68298
theorem sum68202To68298 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68202 96=50515357249 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68202) (b:=68234) (n:=32) (m:=64) (total:=96) (v:=16847280880) (w:=33668076369) (value:=50515357249) (by decide) (by decide) (by decide) sum68202To68234 sum68234To68298
theorem sum68138To68298 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 160=84234206477 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68202) (n:=64) (m:=96) (total:=160) (v:=33718849228) (w:=50515357249) (value:=84234206477) (by decide) (by decide) (by decide) sum68138To68202 sum68202To68298
theorem sum68330To68394 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68330 64=33618620070 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68330) (b:=68362) (n:=32) (m:=32) (total:=64) (v:=16813223433) (w:=16805396637) (value:=33618620070) (by decide) (by decide) (by decide) sum68330To68362 sum68362To68394
theorem sum68298To68394 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68298 96=50439930503 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68298) (b:=68330) (n:=32) (m:=64) (total:=96) (v:=16821310433) (w:=33618620070) (value:=50439930503) (by decide) (by decide) (by decide) sum68298To68330 sum68330To68394
theorem sum68426To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68426 47=24656892560 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68426) (b:=68458) (n:=32) (m:=15) (total:=47) (v:=16789822004) (w:=7867070556) (value:=24656892560) (by decide) (by decide) (by decide) sum68426To68458 sum68458To68473
theorem sum68394To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68394 79=41454497845 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68394) (b:=68426) (n:=32) (m:=47) (total:=79) (v:=16797605285) (w:=24656892560) (value:=41454497845) (by decide) (by decide) (by decide) sum68394To68426 sum68426To68473
theorem sum68298To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68298 175=91894428348 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68298) (b:=68394) (n:=96) (m:=79) (total:=175) (v:=50439930503) (w:=41454497845) (value:=91894428348) (by decide) (by decide) (by decide) sum68298To68394 sum68394To68473
theorem sum68138To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 335=176128634825 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68138) (b:=68298) (n:=160) (m:=175) (total:=335) (v:=84234206477) (w:=91894428348) (value:=176128634825) (by decide) (by decide) (by decide) sum68138To68298 sum68298To68473
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68138 335=176128634825 := sum68138To68473
end FiroozCount.ConfirmedUpper68138To68473
#print axioms FiroozCount.ConfirmedUpper68138To68473.total
