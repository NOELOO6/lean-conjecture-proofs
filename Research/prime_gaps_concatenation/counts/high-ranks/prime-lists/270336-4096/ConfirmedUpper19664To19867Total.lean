import ConfirmedUpper19664To19867Part0
import ConfirmedUpper19664To19867Part32
import ConfirmedUpper19664To19867Part64
import ConfirmedUpper19664To19867Part96
import ConfirmedUpper19664To19867Part128
import ConfirmedUpper19664To19867Part160
import ConfirmedUpper19664To19867Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper19664To19867
theorem sum19696To19760 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19696 64=123073632993 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19696) (b:=19728) (n:=32) (m:=32) (total:=64) (v:=61589660628) (w:=61483972365) (value:=123073632993) (by decide) (by decide) (by decide) sum19696To19728 sum19728To19760
theorem sum19664To19760 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19664 96=184767199458 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19664) (b:=19696) (n:=32) (m:=64) (total:=96) (v:=61693566465) (w:=123073632993) (value:=184767199458) (by decide) (by decide) (by decide) sum19664To19696 sum19696To19760
theorem sum19760To19824 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19760 64=122663228087 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19760) (b:=19792) (n:=32) (m:=32) (total:=64) (v:=61381915282) (w:=61281312805) (value:=122663228087) (by decide) (by decide) (by decide) sum19760To19792 sum19792To19824
theorem sum19824To19867 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19824 43=82170219202 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19824) (b:=19856) (n:=32) (m:=11) (total:=43) (v:=61165738124) (w:=21004481078) (value:=82170219202) (by decide) (by decide) (by decide) sum19824To19856 sum19856To19867
theorem sum19760To19867 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19760 107=204833447289 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19760) (b:=19824) (n:=64) (m:=43) (total:=107) (v:=122663228087) (w:=82170219202) (value:=204833447289) (by decide) (by decide) (by decide) sum19760To19824 sum19824To19867
theorem sum19664To19867 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19664 203=389600646747 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19664) (b:=19760) (n:=96) (m:=107) (total:=203) (v:=184767199458) (w:=204833447289) (value:=389600646747) (by decide) (by decide) (by decide) sum19664To19760 sum19760To19867
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19664 203=389600646747 := sum19664To19867
end FiroozCount.ConfirmedUpper19664To19867
#print axioms FiroozCount.ConfirmedUpper19664To19867.total
