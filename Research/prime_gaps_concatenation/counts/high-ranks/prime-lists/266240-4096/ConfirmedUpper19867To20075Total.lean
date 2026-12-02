import ConfirmedUpper19867To20075Part0
import ConfirmedUpper19867To20075Part32
import ConfirmedUpper19867To20075Part64
import ConfirmedUpper19867To20075Part96
import ConfirmedUpper19867To20075Part128
import ConfirmedUpper19867To20075Part160
import ConfirmedUpper19867To20075Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper19867To20075
theorem sum19899To19963 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19899 64=121763469807 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19899) (b:=19931) (n:=32) (m:=32) (total:=64) (v:=60938415576) (w:=60825054231) (value:=121763469807) (by decide) (by decide) (by decide) sum19899To19931 sum19931To19963
theorem sum19867To19963 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19867 96=182803740045 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19867) (b:=19899) (n:=32) (m:=64) (total:=96) (v:=61040270238) (w:=121763469807) (value:=182803740045) (by decide) (by decide) (by decide) sum19867To19899 sum19899To19963
theorem sum19963To20027 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19963 64=121349236511 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19963) (b:=19995) (n:=32) (m:=32) (total:=64) (v:=60727208892) (w:=60622027619) (value:=121349236511) (by decide) (by decide) (by decide) sum19963To19995 sum19995To20027
theorem sum20027To20075 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20027 48=90750669872 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20027) (b:=20059) (n:=32) (m:=16) (total:=48) (v:=60524441019) (w:=30226228853) (value:=90750669872) (by decide) (by decide) (by decide) sum20027To20059 sum20059To20075
theorem sum19963To20075 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19963 112=212099906383 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19963) (b:=20027) (n:=64) (m:=48) (total:=112) (v:=121349236511) (w:=90750669872) (value:=212099906383) (by decide) (by decide) (by decide) sum19963To20027 sum20027To20075
theorem sum19867To20075 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19867 208=394903646428 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=19867) (b:=19963) (n:=96) (m:=112) (total:=208) (v:=182803740045) (w:=212099906383) (value:=394903646428) (by decide) (by decide) (by decide) sum19867To19963 sum19963To20075
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 19867 208=394903646428 := sum19867To20075
end FiroozCount.ConfirmedUpper19867To20075
#print axioms FiroozCount.ConfirmedUpper19867To20075.total
