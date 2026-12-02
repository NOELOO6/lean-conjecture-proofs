import ConfirmedUpper21641To21894Part0
import ConfirmedUpper21641To21894Part32
import ConfirmedUpper21641To21894Part64
import ConfirmedUpper21641To21894Part96
import ConfirmedUpper21641To21894Part128
import ConfirmedUpper21641To21894Part160
import ConfirmedUpper21641To21894Part192
import ConfirmedUpper21641To21894Part224
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper21641To21894
theorem sum21641To21705 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21641 64=111476758030 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21641) (b:=21673) (n:=32) (m:=32) (total:=64) (v:=55779715608) (w:=55697042422) (value:=111476758030) (by decide) (by decide) (by decide) sum21641To21673 sum21673To21705
theorem sum21705To21769 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21705 64=111132183607 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21705) (b:=21737) (n:=32) (m:=32) (total:=64) (v:=55609130976) (w:=55523052631) (value:=111132183607) (by decide) (by decide) (by decide) sum21705To21737 sum21737To21769
theorem sum21641To21769 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21641 128=222608941637 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21641) (b:=21705) (n:=64) (m:=64) (total:=128) (v:=111476758030) (w:=111132183607) (value:=222608941637) (by decide) (by decide) (by decide) sum21641To21705 sum21705To21769
theorem sum21769To21833 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21769 64=110799684373 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21769) (b:=21801) (n:=32) (m:=32) (total:=64) (v:=55446084483) (w:=55353599890) (value:=110799684373) (by decide) (by decide) (by decide) sum21769To21801 sum21801To21833
theorem sum21833To21894 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21833 61=105291290097 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21833) (b:=21865) (n:=32) (m:=29) (total:=61) (v:=55270093709) (w:=50021196388) (value:=105291290097) (by decide) (by decide) (by decide) sum21833To21865 sum21865To21894
theorem sum21769To21894 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21769 125=216090974470 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21769) (b:=21833) (n:=64) (m:=61) (total:=125) (v:=110799684373) (w:=105291290097) (value:=216090974470) (by decide) (by decide) (by decide) sum21769To21833 sum21833To21894
theorem sum21641To21894 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21641 253=438699916107 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=21641) (b:=21769) (n:=128) (m:=125) (total:=253) (v:=222608941637) (w:=216090974470) (value:=438699916107) (by decide) (by decide) (by decide) sum21641To21769 sum21769To21894
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 21641 253=438699916107 := sum21641To21894
end FiroozCount.ConfirmedUpper21641To21894
#print axioms FiroozCount.ConfirmedUpper21641To21894.total
