import ConfirmedUpper67799To68138Part0
import ConfirmedUpper67799To68138Part32
import ConfirmedUpper67799To68138Part64
import ConfirmedUpper67799To68138Part96
import ConfirmedUpper67799To68138Part128
import ConfirmedUpper67799To68138Part160
import ConfirmedUpper67799To68138Part192
import ConfirmedUpper67799To68138Part224
import ConfirmedUpper67799To68138Part256
import ConfirmedUpper67799To68138Part288
import ConfirmedUpper67799To68138Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper67799To68138
theorem sum67799To67863 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67799 64=33894518404 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67799) (b:=67831) (n:=32) (m:=32) (total:=64) (v:=16951282985) (w:=16943235419) (value:=33894518404) (by decide) (by decide) (by decide) sum67799To67831 sum67831To67863
theorem sum67895To67959 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67895 64=33842816032 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67895) (b:=67927) (n:=32) (m:=32) (total:=64) (v:=16925483604) (w:=16917332428) (value:=33842816032) (by decide) (by decide) (by decide) sum67895To67927 sum67927To67959
theorem sum67863To67959 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67863 96=50776067891 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67863) (b:=67895) (n:=32) (m:=64) (total:=96) (v:=16933251859) (w:=33842816032) (value:=50776067891) (by decide) (by decide) (by decide) sum67863To67895 sum67895To67959
theorem sum67799To67959 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67799 160=84670586295 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67799) (b:=67863) (n:=64) (m:=96) (total:=160) (v:=33894518404) (w:=50776067891) (value:=84670586295) (by decide) (by decide) (by decide) sum67799To67863 sum67863To67959
theorem sum67991To68055 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67991 64=33790908828 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67991) (b:=68023) (n:=32) (m:=32) (total:=64) (v:=16899461284) (w:=16891447544) (value:=33790908828) (by decide) (by decide) (by decide) sum67991To68023 sum68023To68055
theorem sum67959To68055 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67959 96=50698574709 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67959) (b:=67991) (n:=32) (m:=64) (total:=96) (v:=16907665881) (w:=33790908828) (value:=50698574709) (by decide) (by decide) (by decide) sum67959To67991 sum67991To68055
theorem sum68087To68138 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68087 51=26892534292 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68087) (b:=68119) (n:=32) (m:=19) (total:=51) (v:=16875875022) (w:=10016659270) (value:=26892534292) (by decide) (by decide) (by decide) sum68087To68119 sum68119To68138
theorem sum68055To68138 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 68055 83=43776150339 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=68055) (b:=68087) (n:=32) (m:=51) (total:=83) (v:=16883616047) (w:=26892534292) (value:=43776150339) (by decide) (by decide) (by decide) sum68055To68087 sum68087To68138
theorem sum67959To68138 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67959 179=94474725048 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67959) (b:=68055) (n:=96) (m:=83) (total:=179) (v:=50698574709) (w:=43776150339) (value:=94474725048) (by decide) (by decide) (by decide) sum67959To68055 sum68055To68138
theorem sum67799To68138 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67799 339=179145311343 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=67799) (b:=67959) (n:=160) (m:=179) (total:=339) (v:=84670586295) (w:=94474725048) (value:=179145311343) (by decide) (by decide) (by decide) sum67799To67959 sum67959To68138
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 67799 339=179145311343 := sum67799To68138
end FiroozCount.ConfirmedUpper67799To68138
#print axioms FiroozCount.ConfirmedUpper67799To68138.total
