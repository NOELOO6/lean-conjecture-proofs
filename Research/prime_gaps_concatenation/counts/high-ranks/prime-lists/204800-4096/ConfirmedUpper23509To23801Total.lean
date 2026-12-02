import ConfirmedUpper23509To23801Part0
import ConfirmedUpper23509To23801Part32
import ConfirmedUpper23509To23801Part64
import ConfirmedUpper23509To23801Part96
import ConfirmedUpper23509To23801Part128
import ConfirmedUpper23509To23801Part160
import ConfirmedUpper23509To23801Part192
import ConfirmedUpper23509To23801Part224
import ConfirmedUpper23509To23801Part256
import ConfirmedUpper23509To23801Part288
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper23509To23801
theorem sum23509To23573 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23509 64=102233297143 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23509) (b:=23541) (n:=32) (m:=32) (total:=64) (v:=51149141447) (w:=51084155696) (value:=102233297143) (by decide) (by decide) (by decide) sum23509To23541 sum23541To23573
theorem sum23605To23669 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23605 64=101816056835 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23605) (b:=23637) (n:=32) (m:=32) (total:=64) (v:=50947830627) (w:=50868226208) (value:=101816056835) (by decide) (by decide) (by decide) sum23605To23637 sum23637To23669
theorem sum23573To23669 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23573 96=152835306552 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23573) (b:=23605) (n:=32) (m:=64) (total:=96) (v:=51019249717) (w:=101816056835) (value:=152835306552) (by decide) (by decide) (by decide) sum23573To23605 sum23605To23669
theorem sum23509To23669 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23509 160=255068603695 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23509) (b:=23573) (n:=64) (m:=96) (total:=160) (v:=102233297143) (w:=152835306552) (value:=255068603695) (by decide) (by decide) (by decide) sum23509To23573 sum23573To23669
theorem sum23669To23733 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23669 64=101537229458 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23669) (b:=23701) (n:=32) (m:=32) (total:=64) (v:=50802294086) (w:=50734935372) (value:=101537229458) (by decide) (by decide) (by decide) sum23669To23701 sum23701To23733
theorem sum23765To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23765 36=56904565879 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23765) (b:=23797) (n:=32) (m:=4) (total:=36) (v:=50586112891) (w:=6318452988) (value:=56904565879) (by decide) (by decide) (by decide) sum23765To23797 sum23797To23801
theorem sum23733To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23733 68=107565759016 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23733) (b:=23765) (n:=32) (m:=36) (total:=68) (v:=50661193137) (w:=56904565879) (value:=107565759016) (by decide) (by decide) (by decide) sum23733To23765 sum23765To23801
theorem sum23669To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23669 132=209102988474 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23669) (b:=23733) (n:=64) (m:=68) (total:=132) (v:=101537229458) (w:=107565759016) (value:=209102988474) (by decide) (by decide) (by decide) sum23669To23733 sum23733To23801
theorem sum23509To23801 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23509 292=464171592169 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23509) (b:=23669) (n:=160) (m:=132) (total:=292) (v:=255068603695) (w:=209102988474) (value:=464171592169) (by decide) (by decide) (by decide) sum23509To23669 sum23669To23801
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23509 292=464171592169 := sum23509To23801
end FiroozCount.ConfirmedUpper23509To23801
#print axioms FiroozCount.ConfirmedUpper23509To23801.total
