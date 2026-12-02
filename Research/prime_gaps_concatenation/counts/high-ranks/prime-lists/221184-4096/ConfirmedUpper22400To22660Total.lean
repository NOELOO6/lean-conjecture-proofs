import ConfirmedUpper22400To22660Part0
import ConfirmedUpper22400To22660Part32
import ConfirmedUpper22400To22660Part64
import ConfirmedUpper22400To22660Part96
import ConfirmedUpper22400To22660Part128
import ConfirmedUpper22400To22660Part160
import ConfirmedUpper22400To22660Part192
import ConfirmedUpper22400To22660Part224
import ConfirmedUpper22400To22660Part256
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper22400To22660
theorem sum22400To22464 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22400 64=107531648686 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22400) (b:=22432) (n:=32) (m:=32) (total:=64) (v:=53798312807) (w:=53733335879) (value:=107531648686) (by decide) (by decide) (by decide) sum22400To22432 sum22432To22464
theorem sum22464To22528 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22464 64=107239044451 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22464) (b:=22496) (n:=32) (m:=32) (total:=64) (v:=53657950654) (w:=53581093797) (value:=107239044451) (by decide) (by decide) (by decide) sum22464To22496 sum22496To22528
theorem sum22400To22528 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22400 128=214770693137 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22400) (b:=22464) (n:=64) (m:=64) (total:=128) (v:=107531648686) (w:=107239044451) (value:=214770693137) (by decide) (by decide) (by decide) sum22400To22464 sum22464To22528
theorem sum22528To22592 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22528 64=106921084801 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22528) (b:=22560) (n:=32) (m:=32) (total:=64) (v:=53504398891) (w:=53416685910) (value:=106921084801) (by decide) (by decide) (by decide) sum22528To22560 sum22560To22592
theorem sum22624To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22624 36=59895116640 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22624) (b:=22656) (n:=32) (m:=4) (total:=36) (v:=53245856023) (w:=6649260617) (value:=59895116640) (by decide) (by decide) (by decide) sum22624To22656 sum22656To22660
theorem sum22592To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22592 68=113217936837 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22592) (b:=22624) (n:=32) (m:=36) (total:=68) (v:=53322820197) (w:=59895116640) (value:=113217936837) (by decide) (by decide) (by decide) sum22592To22624 sum22624To22660
theorem sum22528To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22528 132=220139021638 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22528) (b:=22592) (n:=64) (m:=68) (total:=132) (v:=106921084801) (w:=113217936837) (value:=220139021638) (by decide) (by decide) (by decide) sum22528To22592 sum22592To22660
theorem sum22400To22660 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22400 260=434909714775 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22400) (b:=22528) (n:=128) (m:=132) (total:=260) (v:=214770693137) (w:=220139021638) (value:=434909714775) (by decide) (by decide) (by decide) sum22400To22528 sum22528To22660
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22400 260=434909714775 := sum22400To22660
end FiroozCount.ConfirmedUpper22400To22660
#print axioms FiroozCount.ConfirmedUpper22400To22660.total
