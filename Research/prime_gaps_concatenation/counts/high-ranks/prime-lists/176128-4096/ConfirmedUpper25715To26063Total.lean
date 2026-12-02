import ConfirmedUpper25715To26063Part0
import ConfirmedUpper25715To26063Part32
import ConfirmedUpper25715To26063Part64
import ConfirmedUpper25715To26063Part96
import ConfirmedUpper25715To26063Part128
import ConfirmedUpper25715To26063Part160
import ConfirmedUpper25715To26063Part192
import ConfirmedUpper25715To26063Part224
import ConfirmedUpper25715To26063Part256
import ConfirmedUpper25715To26063Part288
import ConfirmedUpper25715To26063Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper25715To26063
theorem sum25715To25779 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25715 64=92999489825 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25715) (b:=25747) (n:=32) (m:=32) (total:=64) (v:=46526414740) (w:=46473075085) (value:=92999489825) (by decide) (by decide) (by decide) sum25715To25747 sum25747To25779
theorem sum25811To25875 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25811 64=92624349793 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25811) (b:=25843) (n:=32) (m:=32) (total:=64) (v:=46342374975) (w:=46281974818) (value:=92624349793) (by decide) (by decide) (by decide) sum25811To25843 sum25843To25875
theorem sum25779To25875 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25779 96=139030801774 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25779) (b:=25811) (n:=32) (m:=64) (total:=96) (v:=46406451981) (w:=92624349793) (value:=139030801774) (by decide) (by decide) (by decide) sum25779To25811 sum25811To25875
theorem sum25715To25875 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25715 160=232030291599 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25715) (b:=25779) (n:=64) (m:=96) (total:=160) (v:=92999489825) (w:=139030801774) (value:=232030291599) (by decide) (by decide) (by decide) sum25715To25779 sum25779To25875
theorem sum25907To25971 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25907 64=92244910043 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25907) (b:=25939) (n:=32) (m:=32) (total:=64) (v:=46153725331) (w:=46091184712) (value:=92244910043) (by decide) (by decide) (by decide) sum25907To25939 sum25939To25971
theorem sum25875To25971 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25875 96=138462961776 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25875) (b:=25907) (n:=32) (m:=64) (total:=96) (v:=46218051733) (w:=92244910043) (value:=138462961776) (by decide) (by decide) (by decide) sum25875To25907 sum25907To25971
theorem sum26003To26063 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 26003 60=86145336944 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=26003) (b:=26035) (n:=32) (m:=28) (total:=60) (v:=45968388875) (w:=40176948069) (value:=86145336944) (by decide) (by decide) (by decide) sum26003To26035 sum26035To26063
theorem sum25971To26063 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25971 92=132175189722 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25971) (b:=26003) (n:=32) (m:=60) (total:=92) (v:=46029852778) (w:=86145336944) (value:=132175189722) (by decide) (by decide) (by decide) sum25971To26003 sum26003To26063
theorem sum25875To26063 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25875 188=270638151498 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25875) (b:=25971) (n:=96) (m:=92) (total:=188) (v:=138462961776) (w:=132175189722) (value:=270638151498) (by decide) (by decide) (by decide) sum25875To25971 sum25971To26063
theorem sum25715To26063 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25715 348=502668443097 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25715) (b:=25875) (n:=160) (m:=188) (total:=348) (v:=232030291599) (w:=270638151498) (value:=502668443097) (by decide) (by decide) (by decide) sum25715To25875 sum25875To26063
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25715 348=502668443097 := sum25715To26063
end FiroozCount.ConfirmedUpper25715To26063
#print axioms FiroozCount.ConfirmedUpper25715To26063.total
