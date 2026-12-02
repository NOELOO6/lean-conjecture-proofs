import ConfirmedUpper21156To21401Part0
import ConfirmedUpper21156To21401Part32
import ConfirmedUpper21156To21401Part64
import ConfirmedUpper21156To21401Part96
import ConfirmedUpper21156To21401Part128
import ConfirmedUpper21156To21401Part160
import ConfirmedUpper21156To21401Part192
import ConfirmedUpper21156To21401Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper21156To21401
theorem sum21156To21220 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21156 64=114114722707 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21156) (b:=21188) (n:=32) (m:=32) (total:=64) (v:=57101354973) (w:=57013367734) (value:=114114722707) (by decide) (by decide) (by decide) sum21156To21188 sum21188To21220
theorem sum21220To21284 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21220 64=113760770599 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21220) (b:=21252) (n:=32) (m:=32) (total:=64) (v:=56928505377) (w:=56832265222) (value:=113760770599) (by decide) (by decide) (by decide) sum21220To21252 sum21252To21284
theorem sum21156To21284 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21156 128=227875493306 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21156) (b:=21220) (n:=64) (m:=64) (total:=128) (v:=114114722707) (w:=113760770599) (value:=227875493306) (by decide) (by decide) (by decide) sum21156To21220 sum21220To21284
theorem sum21284To21348 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21284 64=113398107142 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21284) (b:=21316) (n:=32) (m:=32) (total:=64) (v:=56742479127) (w:=56655628015) (value:=113398107142) (by decide) (by decide) (by decide) sum21284To21316 sum21316To21348
theorem sum21348To21401 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21348 53=93662482180 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21348) (b:=21380) (n:=32) (m:=21) (total:=53) (v:=56575740790) (w:=37086741390) (value:=93662482180) (by decide) (by decide) (by decide) sum21348To21380 sum21380To21401
theorem sum21284To21401 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21284 117=207060589322 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21284) (b:=21348) (n:=64) (m:=53) (total:=117) (v:=113398107142) (w:=93662482180) (value:=207060589322) (by decide) (by decide) (by decide) sum21284To21348 sum21348To21401
theorem sum21156To21401 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21156 245=434936082628 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21156) (b:=21284) (n:=128) (m:=117) (total:=245) (v:=227875493306) (w:=207060589322) (value:=434936082628) (by decide) (by decide) (by decide) sum21156To21284 sum21284To21401
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21156 245=434936082628 := sum21156To21401
end FiroozCount.ConfirmedUpper21156To21401
#print axioms FiroozCount.ConfirmedUpper21156To21401.total
