import ConfirmedUpper24726To25044Part0
import ConfirmedUpper24726To25044Part32
import ConfirmedUpper24726To25044Part64
import ConfirmedUpper24726To25044Part96
import ConfirmedUpper24726To25044Part128
import ConfirmedUpper24726To25044Part160
import ConfirmedUpper24726To25044Part192
import ConfirmedUpper24726To25044Part224
import ConfirmedUpper24726To25044Part256
import ConfirmedUpper24726To25044Part288
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper24726To25044
theorem sum24726To24790 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24726 64=96964542434 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24726) (b:=24758) (n:=32) (m:=32) (total:=64) (v:=48514626517) (w:=48449915917) (value:=96964542434) (by decide) (by decide) (by decide) sum24726To24758 sum24758To24790
theorem sum24822To24886 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24822 64=96604244219 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24822) (b:=24854) (n:=32) (m:=32) (total:=64) (v:=48337511011) (w:=48266733208) (value:=96604244219) (by decide) (by decide) (by decide) sum24822To24854 sum24854To24886
theorem sum24790To24886 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24790 96=144994583399 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24790) (b:=24822) (n:=32) (m:=64) (total:=96) (v:=48390339180) (w:=96604244219) (value:=144994583399) (by decide) (by decide) (by decide) sum24790To24822 sum24822To24886
theorem sum24726To24886 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24726 160=241959125833 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24726) (b:=24790) (n:=64) (m:=96) (total:=160) (v:=96964542434) (w:=144994583399) (value:=241959125833) (by decide) (by decide) (by decide) sum24726To24790 sum24790To24886
theorem sum24886To24950 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24886 64=96330204752 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24886) (b:=24918) (n:=32) (m:=32) (total:=64) (v:=48203869960) (w:=48126334792) (value:=96330204752) (by decide) (by decide) (by decide) sum24886To24918 sum24918To24950
theorem sum24982To25044 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24982 62=92922874715 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24982) (b:=25014) (n:=32) (m:=30) (total:=62) (v:=47990128154) (w:=44932746561) (value:=92922874715) (by decide) (by decide) (by decide) sum24982To25014 sum25014To25044
theorem sum24950To25044 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24950 94=140984864738 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24950) (b:=24982) (n:=32) (m:=62) (total:=94) (v:=48061990023) (w:=92922874715) (value:=140984864738) (by decide) (by decide) (by decide) sum24950To24982 sum24982To25044
theorem sum24886To25044 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24886 158=237315069490 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24886) (b:=24950) (n:=64) (m:=94) (total:=158) (v:=96330204752) (w:=140984864738) (value:=237315069490) (by decide) (by decide) (by decide) sum24886To24950 sum24950To25044
theorem sum24726To25044 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24726 318=479274195323 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=24726) (b:=24886) (n:=160) (m:=158) (total:=318) (v:=241959125833) (w:=237315069490) (value:=479274195323) (by decide) (by decide) (by decide) sum24726To24886 sum24886To25044
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 24726 318=479274195323 := sum24726To25044
end FiroozCount.ConfirmedUpper24726To25044
#print axioms FiroozCount.ConfirmedUpper24726To25044.total
