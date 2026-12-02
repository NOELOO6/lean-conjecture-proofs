import ConfirmedUpper21894To22146Part0
import ConfirmedUpper21894To22146Part32
import ConfirmedUpper21894To22146Part64
import ConfirmedUpper21894To22146Part96
import ConfirmedUpper21894To22146Part128
import ConfirmedUpper21894To22146Part160
import ConfirmedUpper21894To22146Part192
import ConfirmedUpper21894To22146Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper21894To22146
theorem sum21894To21958 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21894 64=110169568996 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21894) (b:=21926) (n:=32) (m:=32) (total:=64) (v:=55123627512) (w:=55045941484) (value:=110169568996) (by decide) (by decide) (by decide) sum21894To21926 sum21926To21958
theorem sum21958To22022 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21958 64=109844834879 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21958) (b:=21990) (n:=32) (m:=32) (total:=64) (v:=54963863615) (w:=54880971264) (value:=109844834879) (by decide) (by decide) (by decide) sum21958To21990 sum21990To22022
theorem sum21894To22022 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21894 128=220014403875 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21894) (b:=21958) (n:=64) (m:=64) (total:=128) (v:=110169568996) (w:=109844834879) (value:=220014403875) (by decide) (by decide) (by decide) sum21894To21958 sum21958To22022
theorem sum22022To22086 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22022 64=109498179050 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22022) (b:=22054) (n:=32) (m:=32) (total:=64) (v:=54798305686) (w:=54699873364) (value:=109498179050) (by decide) (by decide) (by decide) sum22022To22054 sum22054To22086
theorem sum22086To22146 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22086 60=102322052576 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22086) (b:=22118) (n:=32) (m:=28) (total:=60) (v:=54602990476) (w:=47719062100) (value:=102322052576) (by decide) (by decide) (by decide) sum22086To22118 sum22118To22146
theorem sum22022To22146 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22022 124=211820231626 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22022) (b:=22086) (n:=64) (m:=60) (total:=124) (v:=109498179050) (w:=102322052576) (value:=211820231626) (by decide) (by decide) (by decide) sum22022To22086 sum22086To22146
theorem sum21894To22146 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21894 252=431834635501 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21894) (b:=22022) (n:=128) (m:=124) (total:=252) (v:=220014403875) (w:=211820231626) (value:=431834635501) (by decide) (by decide) (by decide) sum21894To22022 sum22022To22146
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21894 252=431834635501 := sum21894To22146
end FiroozCount.ConfirmedUpper21894To22146
#print axioms FiroozCount.ConfirmedUpper21894To22146.total
