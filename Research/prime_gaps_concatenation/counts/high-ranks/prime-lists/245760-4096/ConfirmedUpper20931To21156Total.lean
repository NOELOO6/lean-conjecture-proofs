import ConfirmedUpper20931To21156Part0
import ConfirmedUpper20931To21156Part32
import ConfirmedUpper20931To21156Part64
import ConfirmedUpper20931To21156Part96
import ConfirmedUpper20931To21156Part128
import ConfirmedUpper20931To21156Part160
import ConfirmedUpper20931To21156Part192
import ConfirmedUpper20931To21156Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20931To21156
theorem sum20931To20995 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20931 64=115420267212 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20931) (b:=20963) (n:=32) (m:=32) (total:=64) (v:=57756260260) (w:=57664006952) (value:=115420267212) (by decide) (by decide) (by decide) sum20931To20963 sum20963To20995
theorem sum20995To21059 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20995 64=115026085399 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20995) (b:=21027) (n:=32) (m:=32) (total:=64) (v:=57568965152) (w:=57457120247) (value:=115026085399) (by decide) (by decide) (by decide) sum20995To21027 sum21027To21059
theorem sum20931To21059 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20931 128=230446352611 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20931) (b:=20995) (n:=64) (m:=64) (total:=128) (v:=115420267212) (w:=115026085399) (value:=230446352611) (by decide) (by decide) (by decide) sum20931To20995 sum20995To21059
theorem sum21059To21123 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21059 64=114667543161 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21059) (b:=21091) (n:=32) (m:=32) (total:=64) (v:=57376179770) (w:=57291363391) (value:=114667543161) (by decide) (by decide) (by decide) sum21059To21091 sum21091To21123
theorem sum21123To21156 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21123 33=58985633593 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21123) (b:=21155) (n:=32) (m:=1) (total:=33) (v:=57199794137) (w:=1785839456) (value:=58985633593) (by decide) (by decide) (by decide) sum21123To21155 term21155
theorem sum21059To21156 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21059 97=173653176754 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21059) (b:=21123) (n:=64) (m:=33) (total:=97) (v:=114667543161) (w:=58985633593) (value:=173653176754) (by decide) (by decide) (by decide) sum21059To21123 sum21123To21156
theorem sum20931To21156 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20931 225=404099529365 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20931) (b:=21059) (n:=128) (m:=97) (total:=225) (v:=230446352611) (w:=173653176754) (value:=404099529365) (by decide) (by decide) (by decide) sum20931To21059 sum21059To21156
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20931 225=404099529365 := sum20931To21156
end FiroozCount.ConfirmedUpper20931To21156
#print axioms FiroozCount.ConfirmedUpper20931To21156.total
