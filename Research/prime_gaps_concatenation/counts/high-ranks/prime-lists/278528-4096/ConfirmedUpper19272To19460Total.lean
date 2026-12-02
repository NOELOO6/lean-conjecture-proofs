import ConfirmedUpper19272To19460Part0
import ConfirmedUpper19272To19460Part32
import ConfirmedUpper19272To19460Part64
import ConfirmedUpper19272To19460Part96
import ConfirmedUpper19272To19460Part128
import ConfirmedUpper19272To19460Part160
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper19272To19460
theorem sum19304To19368 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19304 64=125650664569 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19304) (b:=19336) (n:=32) (m:=32) (total:=64) (v:=62880446086) (w:=62770218483) (value:=125650664569) (by decide) (by decide) (by decide) sum19304To19336 sum19336To19368
theorem sum19272To19368 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19272 96=188654747679 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19272) (b:=19304) (n:=32) (m:=64) (total:=96) (v:=63004083110) (w:=125650664569) (value:=188654747679) (by decide) (by decide) (by decide) sum19272To19304 sum19304To19368
theorem sum19400To19460 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19400 60=117205261581 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19400) (b:=19432) (n:=32) (m:=28) (total:=60) (v:=62562438782) (w:=54642822799) (value:=117205261581) (by decide) (by decide) (by decide) sum19400To19432 sum19432To19460
theorem sum19368To19460 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19368 92=179865706982 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19368) (b:=19400) (n:=32) (m:=60) (total:=92) (v:=62660445401) (w:=117205261581) (value:=179865706982) (by decide) (by decide) (by decide) sum19368To19400 sum19400To19460
theorem sum19272To19460 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19272 188=368520454661 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19272) (b:=19368) (n:=96) (m:=92) (total:=188) (v:=188654747679) (w:=179865706982) (value:=368520454661) (by decide) (by decide) (by decide) sum19272To19368 sum19368To19460
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19272 188=368520454661 := sum19272To19460
end FiroozCount.ConfirmedUpper19272To19460
#print axioms FiroozCount.ConfirmedUpper19272To19460.total
