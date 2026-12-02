import ConfirmedUpper20716To20931Part0
import ConfirmedUpper20716To20931Part32
import ConfirmedUpper20716To20931Part64
import ConfirmedUpper20716To20931Part96
import ConfirmedUpper20716To20931Part128
import ConfirmedUpper20716To20931Part160
import ConfirmedUpper20716To20931Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20716To20931
theorem sum20748To20812 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20748 64=116532178137 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20748) (b:=20780) (n:=32) (m:=32) (total:=64) (v:=58311529710) (w:=58220648427) (value:=116532178137) (by decide) (by decide) (by decide) sum20748To20780 sum20780To20812
theorem sum20716To20812 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20716 96=174940986186 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20716) (b:=20748) (n:=32) (m:=64) (total:=96) (v:=58408808049) (w:=116532178137) (value:=174940986186) (by decide) (by decide) (by decide) sum20716To20748 sum20748To20812
theorem sum20812To20876 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20812 64=116175616835 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20812) (b:=20844) (n:=32) (m:=32) (total:=64) (v:=58137388674) (w:=58038228161) (value:=116175616835) (by decide) (by decide) (by decide) sum20812To20844 sum20844To20876
theorem sum20876To20931 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20876 55=99508419401 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20876) (b:=20908) (n:=32) (m:=23) (total:=55) (v:=57933857948) (w:=41574561453) (value:=99508419401) (by decide) (by decide) (by decide) sum20876To20908 sum20908To20931
theorem sum20812To20931 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20812 119=215684036236 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20812) (b:=20876) (n:=64) (m:=55) (total:=119) (v:=116175616835) (w:=99508419401) (value:=215684036236) (by decide) (by decide) (by decide) sum20812To20876 sum20876To20931
theorem sum20716To20931 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20716 215=390625022422 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20716) (b:=20812) (n:=96) (m:=119) (total:=215) (v:=174940986186) (w:=215684036236) (value:=390625022422) (by decide) (by decide) (by decide) sum20716To20812 sum20812To20931
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20716 215=390625022422 := sum20716To20931
end FiroozCount.ConfirmedUpper20716To20931
#print axioms FiroozCount.ConfirmedUpper20716To20931.total
