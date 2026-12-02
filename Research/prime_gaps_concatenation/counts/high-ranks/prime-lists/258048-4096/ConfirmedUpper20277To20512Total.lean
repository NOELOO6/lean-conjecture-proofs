import ConfirmedUpper20277To20512Part0
import ConfirmedUpper20277To20512Part32
import ConfirmedUpper20277To20512Part64
import ConfirmedUpper20277To20512Part96
import ConfirmedUpper20277To20512Part128
import ConfirmedUpper20277To20512Part160
import ConfirmedUpper20277To20512Part192
import ConfirmedUpper20277To20512Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20277To20512
theorem sum20277To20341 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20277 64=119372888795 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20277) (b:=20309) (n:=32) (m:=32) (total:=64) (v:=59729360556) (w:=59643528239) (value:=119372888795) (by decide) (by decide) (by decide) sum20277To20309 sum20309To20341
theorem sum20341To20405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20341 64=119013365363 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20341) (b:=20373) (n:=32) (m:=32) (total:=64) (v:=59553424430) (w:=59459940933) (value:=119013365363) (by decide) (by decide) (by decide) sum20341To20373 sum20373To20405
theorem sum20277To20405 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20277 128=238386254158 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20277) (b:=20341) (n:=64) (m:=64) (total:=128) (v:=119372888795) (w:=119013365363) (value:=238386254158) (by decide) (by decide) (by decide) sum20277To20341 sum20341To20405
theorem sum20405To20469 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20405 64=118666917716 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20405) (b:=20437) (n:=32) (m:=32) (total:=64) (v:=59378841553) (w:=59288076163) (value:=118666917716) (by decide) (by decide) (by decide) sum20405To20437 sum20437To20469
theorem sum20469To20512 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20469 43=79525285775 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20469) (b:=20501) (n:=32) (m:=11) (total:=43) (v:=59199090573) (w:=20326195202) (value:=79525285775) (by decide) (by decide) (by decide) sum20469To20501 sum20501To20512
theorem sum20405To20512 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20405 107=198192203491 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20405) (b:=20469) (n:=64) (m:=43) (total:=107) (v:=118666917716) (w:=79525285775) (value:=198192203491) (by decide) (by decide) (by decide) sum20405To20469 sum20469To20512
theorem sum20277To20512 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20277 235=436578457649 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20277) (b:=20405) (n:=128) (m:=107) (total:=235) (v:=238386254158) (w:=198192203491) (value:=436578457649) (by decide) (by decide) (by decide) sum20277To20405 sum20405To20512
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20277 235=436578457649 := sum20277To20512
end FiroozCount.ConfirmedUpper20277To20512
#print axioms FiroozCount.ConfirmedUpper20277To20512.total
