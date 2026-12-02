import ConfirmedUpper24100To24405Part0
import ConfirmedUpper24100To24405Part32
import ConfirmedUpper24100To24405Part64
import ConfirmedUpper24100To24405Part96
import ConfirmedUpper24100To24405Part128
import ConfirmedUpper24100To24405Part160
import ConfirmedUpper24100To24405Part192
import ConfirmedUpper24100To24405Part224
import ConfirmedUpper24100To24405Part256
import ConfirmedUpper24100To24405Part288
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper24100To24405
theorem sum24100To24164 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24100 64=99621500322 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24100) (b:=24132) (n:=32) (m:=32) (total:=64) (v:=49842407858) (w:=49779092464) (value:=99621500322) (by decide) (by decide) (by decide) sum24100To24132 sum24132To24164
theorem sum24196To24260 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24196 64=99210404945 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24196) (b:=24228) (n:=32) (m:=32) (total:=64) (v:=49642508111) (w:=49567896834) (value:=99210404945) (by decide) (by decide) (by decide) sum24196To24228 sum24228To24260
theorem sum24164To24260 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24164 96=148921620164 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24164) (b:=24196) (n:=32) (m:=64) (total:=96) (v:=49711215219) (w:=99210404945) (value:=148921620164) (by decide) (by decide) (by decide) sum24164To24196 sum24196To24260
theorem sum24100To24260 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24100 160=248543120486 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24100) (b:=24164) (n:=64) (m:=96) (total:=160) (v:=99621500322) (w:=148921620164) (value:=248543120486) (by decide) (by decide) (by decide) sum24100To24164 sum24164To24260
theorem sum24260To24324 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24260 64=98918800882 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24260) (b:=24292) (n:=32) (m:=32) (total:=64) (v:=49495460376) (w:=49423340506) (value:=98918800882) (by decide) (by decide) (by decide) sum24260To24292 sum24292To24324
theorem sum24356To24405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24356 49=75443253594 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24356) (b:=24388) (n:=32) (m:=17) (total:=49) (v:=49289964801) (w:=26153288793) (value:=75443253594) (by decide) (by decide) (by decide) sum24356To24388 sum24388To24405
theorem sum24324To24405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24324 81=124804025964 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24324) (b:=24356) (n:=32) (m:=49) (total:=81) (v:=49360772370) (w:=75443253594) (value:=124804025964) (by decide) (by decide) (by decide) sum24324To24356 sum24356To24405
theorem sum24260To24405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24260 145=223722826846 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24260) (b:=24324) (n:=64) (m:=81) (total:=145) (v:=98918800882) (w:=124804025964) (value:=223722826846) (by decide) (by decide) (by decide) sum24260To24324 sum24324To24405
theorem sum24100To24405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24100 305=472265947332 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24100) (b:=24260) (n:=160) (m:=145) (total:=305) (v:=248543120486) (w:=223722826846) (value:=472265947332) (by decide) (by decide) (by decide) sum24100To24260 sum24260To24405
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24100 305=472265947332 := sum24100To24405
end FiroozCount.ConfirmedUpper24100To24405
#print axioms FiroozCount.ConfirmedUpper24100To24405.total
