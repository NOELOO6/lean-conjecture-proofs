import ConfirmedUpper20075To20277Part0
import ConfirmedUpper20075To20277Part32
import ConfirmedUpper20075To20277Part64
import ConfirmedUpper20075To20277Part96
import ConfirmedUpper20075To20277Part128
import ConfirmedUpper20075To20277Part160
import ConfirmedUpper20075To20277Part192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper20075To20277
theorem sum20107To20171 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20107 64=120443628325 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20107) (b:=20139) (n:=32) (m:=32) (total:=64) (v:=60273730678) (w:=60169897647) (value:=120443628325) (by decide) (by decide) (by decide) sum20107To20139 sum20139To20171
theorem sum20075To20171 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20075 96=180822263809 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20075) (b:=20107) (n:=32) (m:=64) (total:=96) (v:=60378635484) (w:=120443628325) (value:=180822263809) (by decide) (by decide) (by decide) sum20075To20107 sum20107To20171
theorem sum20171To20235 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20171 64=120026895672 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20171) (b:=20203) (n:=32) (m:=32) (total:=64) (v:=60061928722) (w:=59964966950) (value:=120026895672) (by decide) (by decide) (by decide) sum20171To20203 sum20203To20235
theorem sum20235To20277 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20235 42=78554879093 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20235) (b:=20267) (n:=32) (m:=10) (total:=42) (v:=59871049437) (w:=18683829656) (value:=78554879093) (by decide) (by decide) (by decide) sum20235To20267 sum20267To20277
theorem sum20171To20277 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20171 106=198581774765 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20171) (b:=20235) (n:=64) (m:=42) (total:=106) (v:=120026895672) (w:=78554879093) (value:=198581774765) (by decide) (by decide) (by decide) sum20171To20235 sum20235To20277
theorem sum20075To20277 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20075 202=379404038574 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=20075) (b:=20171) (n:=96) (m:=106) (total:=202) (v:=180822263809) (w:=198581774765) (value:=379404038574) (by decide) (by decide) (by decide) sum20075To20171 sum20171To20277
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 20075 202=379404038574 := sum20075To20277
end FiroozCount.ConfirmedUpper20075To20277
#print axioms FiroozCount.ConfirmedUpper20075To20277.total
