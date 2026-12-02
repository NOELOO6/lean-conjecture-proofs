import ConfirmedUpper20512To20716Part0
import ConfirmedUpper20512To20716Part32
import ConfirmedUpper20512To20716Part64
import ConfirmedUpper20512To20716Part96
import ConfirmedUpper20512To20716Part128
import ConfirmedUpper20512To20716Part160
import ConfirmedUpper20512To20716Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20512To20716
theorem sum20544To20608 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20544 64=117833134712 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20544) (b:=20576) (n:=32) (m:=32) (total:=64) (v:=58965615188) (w:=58867519524) (value:=117833134712) (by decide) (by decide) (by decide) sum20544To20576 sum20576To20608
theorem sum20512To20608 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20512 96=176894870606 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20512) (b:=20544) (n:=32) (m:=64) (total:=96) (v:=59061735894) (w:=117833134712) (value:=176894870606) (by decide) (by decide) (by decide) sum20512To20544 sum20544To20608
theorem sum20608To20672 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20608 64=117423980431 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20608) (b:=20640) (n:=32) (m:=32) (total:=64) (v:=58762633803) (w:=58661346628) (value:=117423980431) (by decide) (by decide) (by decide) sum20608To20640 sum20640To20672
theorem sum20672To20716 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20672 44=80485947792 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20672) (b:=20704) (n:=32) (m:=12) (total:=44) (v:=58553991024) (w:=21931956768) (value:=80485947792) (by decide) (by decide) (by decide) sum20672To20704 sum20704To20716
theorem sum20608To20716 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20608 108=197909928223 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20608) (b:=20672) (n:=64) (m:=44) (total:=108) (v:=117423980431) (w:=80485947792) (value:=197909928223) (by decide) (by decide) (by decide) sum20608To20672 sum20672To20716
theorem sum20512To20716 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20512 204=374804798829 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20512) (b:=20608) (n:=96) (m:=108) (total:=204) (v:=176894870606) (w:=197909928223) (value:=374804798829) (by decide) (by decide) (by decide) sum20512To20608 sum20608To20716
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20512 204=374804798829 := sum20512To20716
end FiroozCount.ConfirmedUpper20512To20716
#print axioms FiroozCount.ConfirmedUpper20512To20716.total
