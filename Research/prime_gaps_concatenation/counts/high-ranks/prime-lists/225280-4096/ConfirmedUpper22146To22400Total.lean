import ConfirmedUpper22146To22400Part0
import ConfirmedUpper22146To22400Part32
import ConfirmedUpper22146To22400Part64
import ConfirmedUpper22146To22400Part96
import ConfirmedUpper22146To22400Part128
import ConfirmedUpper22146To22400Part160
import ConfirmedUpper22146To22400Part192
import ConfirmedUpper22146To22400Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper22146To22400
theorem sum22146To22210 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22146 64=108857102299 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22146) (b:=22178) (n:=32) (m:=32) (total:=64) (v:=54469534604) (w:=54387567695) (value:=108857102299) (by decide) (by decide) (by decide) sum22146To22178 sum22178To22210
theorem sum22210To22274 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22210 64=108522030095 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22210) (b:=22242) (n:=32) (m:=32) (total:=64) (v:=54304852962) (w:=54217177133) (value:=108522030095) (by decide) (by decide) (by decide) sum22210To22242 sum22242To22274
theorem sum22146To22274 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22146 128=217379132394 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22146) (b:=22210) (n:=64) (m:=64) (total:=128) (v:=108857102299) (w:=108522030095) (value:=217379132394) (by decide) (by decide) (by decide) sum22146To22210 sum22210To22274
theorem sum22274To22338 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22274 64=108167533660 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22274) (b:=22306) (n:=32) (m:=32) (total:=64) (v:=54126245207) (w:=54041288453) (value:=108167533660) (by decide) (by decide) (by decide) sum22274To22306 sum22306To22338
theorem sum22338To22400 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22338 62=104497045280 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22338) (b:=22370) (n:=32) (m:=30) (total:=62) (v:=53972820115) (w:=50524225165) (value:=104497045280) (by decide) (by decide) (by decide) sum22338To22370 sum22370To22400
theorem sum22274To22400 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22274 126=212664578940 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22274) (b:=22338) (n:=64) (m:=62) (total:=126) (v:=108167533660) (w:=104497045280) (value:=212664578940) (by decide) (by decide) (by decide) sum22274To22338 sum22338To22400
theorem sum22146To22400 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22146 254=430043711334 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22146) (b:=22274) (n:=128) (m:=126) (total:=254) (v:=217379132394) (w:=212664578940) (value:=430043711334) (by decide) (by decide) (by decide) sum22146To22274 sum22274To22400
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22146 254=430043711334 := sum22146To22400
end FiroozCount.ConfirmedUpper22146To22400
#print axioms FiroozCount.ConfirmedUpper22146To22400.total
