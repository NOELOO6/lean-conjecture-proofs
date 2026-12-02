import ConfirmedUpper21401To21641Part0
import ConfirmedUpper21401To21641Part32
import ConfirmedUpper21401To21641Part64
import ConfirmedUpper21401To21641Part96
import ConfirmedUpper21401To21641Part128
import ConfirmedUpper21401To21641Part160
import ConfirmedUpper21401To21641Part192
import ConfirmedUpper21401To21641Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper21401To21641
theorem sum21401To21465 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21401 64=112785886342 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21401) (b:=21433) (n:=32) (m:=32) (total:=64) (v:=56435728988) (w:=56350157354) (value:=112785886342) (by decide) (by decide) (by decide) sum21401To21433 sum21433To21465
theorem sum21465To21529 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21465 64=112414690346 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21465) (b:=21497) (n:=32) (m:=32) (total:=64) (v:=56251117101) (w:=56163573245) (value:=112414690346) (by decide) (by decide) (by decide) sum21465To21497 sum21497To21529
theorem sum21401To21529 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21401 128=225200576688 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21401) (b:=21465) (n:=64) (m:=64) (total:=128) (v:=112785886342) (w:=112414690346) (value:=225200576688) (by decide) (by decide) (by decide) sum21401To21465 sum21465To21529
theorem sum21529To21593 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21529 64=112062559861 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21529) (b:=21561) (n:=32) (m:=32) (total:=64) (v:=56072694384) (w:=55989865477) (value:=112062559861) (by decide) (by decide) (by decide) sum21529To21561 sum21561To21593
theorem sum21593To21641 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21593 48=83843238646 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21593) (b:=21625) (n:=32) (m:=16) (total:=48) (v:=55916600398) (w:=27926638248) (value:=83843238646) (by decide) (by decide) (by decide) sum21593To21625 sum21625To21641
theorem sum21529To21641 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21529 112=195905798507 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21529) (b:=21593) (n:=64) (m:=48) (total:=112) (v:=112062559861) (w:=83843238646) (value:=195905798507) (by decide) (by decide) (by decide) sum21529To21593 sum21593To21641
theorem sum21401To21641 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21401 240=421106375195 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21401) (b:=21529) (n:=128) (m:=112) (total:=240) (v:=225200576688) (w:=195905798507) (value:=421106375195) (by decide) (by decide) (by decide) sum21401To21529 sum21529To21641
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21401 240=421106375195 := sum21401To21641
end FiroozCount.ConfirmedUpper21401To21641
#print axioms FiroozCount.ConfirmedUpper21401To21641.total
