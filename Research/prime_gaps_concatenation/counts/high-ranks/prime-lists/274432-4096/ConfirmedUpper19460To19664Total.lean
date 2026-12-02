import ConfirmedUpper19460To19664Part0
import ConfirmedUpper19460To19664Part32
import ConfirmedUpper19460To19664Part64
import ConfirmedUpper19460To19664Part96
import ConfirmedUpper19460To19664Part128
import ConfirmedUpper19460To19664Part160
import ConfirmedUpper19460To19664Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper19460To19664
theorem sum19492To19556 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19492 64=124382796679 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19492) (b:=19524) (n:=32) (m:=32) (total:=64) (v:=62241250426) (w:=62141546253) (value:=124382796679) (by decide) (by decide) (by decide) sum19492To19524 sum19524To19556
theorem sum19460To19556 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19460 96=186721067654 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19460) (b:=19492) (n:=32) (m:=64) (total:=96) (v:=62338270975) (w:=124382796679) (value:=186721067654) (by decide) (by decide) (by decide) sum19460To19492 sum19492To19556
theorem sum19556To19620 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19556 64=123978609477 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19556) (b:=19588) (n:=32) (m:=32) (total:=64) (v:=62031887294) (w:=61946722183) (value:=123978609477) (by decide) (by decide) (by decide) sum19556To19588 sum19588To19620
theorem sum19620To19664 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19620 44=85003766119 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19620) (b:=19652) (n:=32) (m:=12) (total:=44) (v:=61841631308) (w:=23162134811) (value:=85003766119) (by decide) (by decide) (by decide) sum19620To19652 sum19652To19664
theorem sum19556To19664 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19556 108=208982375596 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19556) (b:=19620) (n:=64) (m:=44) (total:=108) (v:=123978609477) (w:=85003766119) (value:=208982375596) (by decide) (by decide) (by decide) sum19556To19620 sum19620To19664
theorem sum19460To19664 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19460 204=395703443250 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19460) (b:=19556) (n:=96) (m:=108) (total:=204) (v:=186721067654) (w:=208982375596) (value:=395703443250) (by decide) (by decide) (by decide) sum19460To19556 sum19556To19664
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19460 204=395703443250 := sum19460To19664
end FiroozCount.ConfirmedUpper19460To19664
#print axioms FiroozCount.ConfirmedUpper19460To19664.total
