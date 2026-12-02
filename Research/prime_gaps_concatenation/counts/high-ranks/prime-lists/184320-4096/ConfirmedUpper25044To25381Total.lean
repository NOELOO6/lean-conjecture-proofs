import ConfirmedUpper25044To25381Part0
import ConfirmedUpper25044To25381Part32
import ConfirmedUpper25044To25381Part64
import ConfirmedUpper25044To25381Part96
import ConfirmedUpper25044To25381Part128
import ConfirmedUpper25044To25381Part160
import ConfirmedUpper25044To25381Part192
import ConfirmedUpper25044To25381Part224
import ConfirmedUpper25044To25381Part256
import ConfirmedUpper25044To25381Part288
import ConfirmedUpper25044To25381Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper25044To25381
theorem sum25044To25108 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25044 64=95628680057 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25044) (b:=25076) (n:=32) (m:=32) (total:=64) (v:=47849538701) (w:=47779141356) (value:=95628680057) (by decide) (by decide) (by decide) sum25044To25076 sum25076To25108
theorem sum25140To25204 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25140 64=95262790640 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25140) (b:=25172) (n:=32) (m:=32) (total:=64) (v:=47660863399) (w:=47601927241) (value:=95262790640) (by decide) (by decide) (by decide) sum25140To25172 sum25172To25204
theorem sum25108To25204 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25108 96=142976048359 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25108) (b:=25140) (n:=32) (m:=64) (total:=96) (v:=47713257719) (w:=95262790640) (value:=142976048359) (by decide) (by decide) (by decide) sum25108To25140 sum25140To25204
theorem sum25044To25204 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25044 160=238604728416 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25044) (b:=25108) (n:=64) (m:=96) (total:=160) (v:=95628680057) (w:=142976048359) (value:=238604728416) (by decide) (by decide) (by decide) sum25044To25108 sum25108To25204
theorem sum25236To25300 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25236 64=94894592929 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25236) (b:=25268) (n:=32) (m:=32) (total:=64) (v:=47475831342) (w:=47418761587) (value:=94894592929) (by decide) (by decide) (by decide) sum25236To25268 sum25268To25300
theorem sum25204To25300 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25204 96=142431538127 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25204) (b:=25236) (n:=32) (m:=64) (total:=96) (v:=47536945198) (w:=94894592929) (value:=142431538127) (by decide) (by decide) (by decide) sum25204To25236 sum25236To25300
theorem sum25332To25381 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25332 49=72392158651 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25332) (b:=25364) (n:=32) (m:=17) (total:=49) (v:=47294148522) (w:=25098010129) (value:=72392158651) (by decide) (by decide) (by decide) sum25332To25364 sum25364To25381
theorem sum25300To25381 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25300 81=119748092569 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25300) (b:=25332) (n:=32) (m:=49) (total:=81) (v:=47355933918) (w:=72392158651) (value:=119748092569) (by decide) (by decide) (by decide) sum25300To25332 sum25332To25381
theorem sum25204To25381 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25204 177=262179630696 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25204) (b:=25300) (n:=96) (m:=81) (total:=177) (v:=142431538127) (w:=119748092569) (value:=262179630696) (by decide) (by decide) (by decide) sum25204To25300 sum25300To25381
theorem sum25044To25381 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25044 337=500784359112 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25044) (b:=25204) (n:=160) (m:=177) (total:=337) (v:=238604728416) (w:=262179630696) (value:=500784359112) (by decide) (by decide) (by decide) sum25044To25204 sum25204To25381
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25044 337=500784359112 := sum25044To25381
end FiroozCount.ConfirmedUpper25044To25381
#print axioms FiroozCount.ConfirmedUpper25044To25381.total
