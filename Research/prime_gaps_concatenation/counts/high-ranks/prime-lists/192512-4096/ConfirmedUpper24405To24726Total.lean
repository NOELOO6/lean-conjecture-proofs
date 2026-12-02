import ConfirmedUpper24405To24726Part0
import ConfirmedUpper24405To24726Part32
import ConfirmedUpper24405To24726Part64
import ConfirmedUpper24405To24726Part96
import ConfirmedUpper24405To24726Part128
import ConfirmedUpper24405To24726Part160
import ConfirmedUpper24405To24726Part192
import ConfirmedUpper24405To24726Part224
import ConfirmedUpper24405To24726Part256
import ConfirmedUpper24405To24726Part288
import ConfirmedUpper24405To24726Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper24405To24726
theorem sum24405To24469 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24405 64=98287857979 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24405) (b:=24437) (n:=32) (m:=32) (total:=64) (v:=49179475184) (w:=49108382795) (value:=98287857979) (by decide) (by decide) (by decide) sum24405To24437 sum24437To24469
theorem sum24501To24565 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24501 64=97899242115 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24501) (b:=24533) (n:=32) (m:=32) (total:=64) (v:=48982605468) (w:=48916636647) (value:=97899242115) (by decide) (by decide) (by decide) sum24501To24533 sum24533To24565
theorem sum24469To24565 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24469 96=146941328865 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24469) (b:=24501) (n:=32) (m:=64) (total:=96) (v:=49042086750) (w:=97899242115) (value:=146941328865) (by decide) (by decide) (by decide) sum24469To24501 sum24501To24565
theorem sum24405To24565 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24405 160=245229186844 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24405) (b:=24469) (n:=64) (m:=96) (total:=160) (v:=98287857979) (w:=146941328865) (value:=245229186844) (by decide) (by decide) (by decide) sum24405To24469 sum24469To24565
theorem sum24597To24661 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24597 64=97527282686 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24597) (b:=24629) (n:=32) (m:=32) (total:=64) (v:=48798509814) (w:=48728772872) (value:=97527282686) (by decide) (by decide) (by decide) sum24597To24629 sum24629To24661
theorem sum24565To24661 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24565 96=146384246212 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24565) (b:=24597) (n:=32) (m:=64) (total:=96) (v:=48856963526) (w:=97527282686) (value:=146384246212) (by decide) (by decide) (by decide) sum24565To24597 sum24597To24661
theorem sum24693To24726 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24693 33=50106497811 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24693) (b:=24725) (n:=32) (m:=1) (total:=33) (v:=48589234022) (w:=1517263789) (value:=50106497811) (by decide) (by decide) (by decide) sum24693To24725 term24725
theorem sum24661To24726 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24661 65=98767818144 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24661) (b:=24693) (n:=32) (m:=33) (total:=65) (v:=48661320333) (w:=50106497811) (value:=98767818144) (by decide) (by decide) (by decide) sum24661To24693 sum24693To24726
theorem sum24565To24726 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24565 161=245152064356 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24565) (b:=24661) (n:=96) (m:=65) (total:=161) (v:=146384246212) (w:=98767818144) (value:=245152064356) (by decide) (by decide) (by decide) sum24565To24661 sum24661To24726
theorem sum24405To24726 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24405 321=490381251200 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24405) (b:=24565) (n:=160) (m:=161) (total:=321) (v:=245229186844) (w:=245152064356) (value:=490381251200) (by decide) (by decide) (by decide) sum24405To24565 sum24565To24726
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24405 321=490381251200 := sum24405To24726
end FiroozCount.ConfirmedUpper24405To24726
#print axioms FiroozCount.ConfirmedUpper24405To24726.total
