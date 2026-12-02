import ConfirmedUpper23202To23509Part0
import ConfirmedUpper23202To23509Part32
import ConfirmedUpper23202To23509Part64
import ConfirmedUpper23202To23509Part96
import ConfirmedUpper23202To23509Part128
import ConfirmedUpper23202To23509Part160
import ConfirmedUpper23202To23509Part192
import ConfirmedUpper23202To23509Part224
import ConfirmedUpper23202To23509Part256
import ConfirmedUpper23202To23509Part288
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper23202To23509
theorem sum23202To23266 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23202 64=103597765979 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23202) (b:=23234) (n:=32) (m:=32) (total:=64) (v:=51834512813) (w:=51763253166) (value:=103597765979) (by decide) (by decide) (by decide) sum23202To23234 sum23234To23266
theorem sum23298To23362 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23298 64=103162508668 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23298) (b:=23330) (n:=32) (m:=32) (total:=64) (v:=51618446072) (w:=51544062596) (value:=103162508668) (by decide) (by decide) (by decide) sum23298To23330 sum23330To23362
theorem sum23266To23362 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23266 96=154851709052 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23266) (b:=23298) (n:=32) (m:=64) (total:=96) (v:=51689200384) (w:=103162508668) (value:=154851709052) (by decide) (by decide) (by decide) sum23266To23298 sum23298To23362
theorem sum23202To23362 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23202 160=258449475031 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23202) (b:=23266) (n:=64) (m:=96) (total:=160) (v:=103597765979) (w:=154851709052) (value:=258449475031) (by decide) (by decide) (by decide) sum23202To23266 sum23266To23362
theorem sum23362To23426 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23362 64=102866465357 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23362) (b:=23394) (n:=32) (m:=32) (total:=64) (v:=51469388428) (w:=51397076929) (value:=102866465357) (by decide) (by decide) (by decide) sum23362To23394 sum23394To23426
theorem sum23458To23509 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23458 51=81703303030 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23458) (b:=23490) (n:=32) (m:=19) (total:=51) (v:=51287762977) (w:=30415540053) (value:=81703303030) (by decide) (by decide) (by decide) sum23458To23490 sum23490To23509
theorem sum23426To23509 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23426 83=133042186078 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23426) (b:=23458) (n:=32) (m:=51) (total:=83) (v:=51338883048) (w:=81703303030) (value:=133042186078) (by decide) (by decide) (by decide) sum23426To23458 sum23458To23509
theorem sum23362To23509 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23362 147=235908651435 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23362) (b:=23426) (n:=64) (m:=83) (total:=147) (v:=102866465357) (w:=133042186078) (value:=235908651435) (by decide) (by decide) (by decide) sum23362To23426 sum23426To23509
theorem sum23202To23509 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23202 307=494358126466 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23202) (b:=23362) (n:=160) (m:=147) (total:=307) (v:=258449475031) (w:=235908651435) (value:=494358126466) (by decide) (by decide) (by decide) sum23202To23362 sum23362To23509
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23202 307=494358126466 := sum23202To23509
end FiroozCount.ConfirmedUpper23202To23509
#print axioms FiroozCount.ConfirmedUpper23202To23509.total
