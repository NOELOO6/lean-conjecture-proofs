import ConfirmedUpper68390To68473Part0
import ConfirmedUpper68390To68473Part32
import ConfirmedUpper68390To68473Part64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper68390To68473
theorem sum68422To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68422 51=26756244348 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68422) (b:=68454) (n:=32) (m:=19) (total:=51) (v:=16791015900) (w:=9965228448) (value:=26756244348) (by decide) (by decide) (by decide) sum68422To68454 sum68454To68473
theorem sum68390To68473 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68390 83=43554774688 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68390) (b:=68422) (n:=32) (m:=51) (total:=83) (v:=16798530340) (w:=26756244348) (value:=43554774688) (by decide) (by decide) (by decide) sum68390To68422 sum68422To68473
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68390 83=43554774688 := sum68390To68473
end FiroozCount.ConfirmedUpper68390To68473
#print axioms FiroozCount.ConfirmedUpper68390To68473.total
