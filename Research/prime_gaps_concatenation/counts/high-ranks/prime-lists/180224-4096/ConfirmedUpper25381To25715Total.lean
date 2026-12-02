import ConfirmedUpper25381To25715Part0
import ConfirmedUpper25381To25715Part32
import ConfirmedUpper25381To25715Part64
import ConfirmedUpper25381To25715Part96
import ConfirmedUpper25381To25715Part128
import ConfirmedUpper25381To25715Part160
import ConfirmedUpper25381To25715Part192
import ConfirmedUpper25381To25715Part224
import ConfirmedUpper25381To25715Part256
import ConfirmedUpper25381To25715Part288
import ConfirmedUpper25381To25715Part320
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper25381To25715
theorem sum25381To25445 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25381 64=94318816108 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25381) (b:=25413) (n:=32) (m:=32) (total:=64) (v:=47191021285) (w:=47127794823) (value:=94318816108) (by decide) (by decide) (by decide) sum25381To25413 sum25413To25445
theorem sum25477To25541 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25477 64=93921736971 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25477) (b:=25509) (n:=32) (m:=32) (total:=64) (v:=46996730942) (w:=46925006029) (value:=93921736971) (by decide) (by decide) (by decide) sum25477To25509 sum25509To25541
theorem sum25445To25541 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25445 96=140987193625 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25445) (b:=25477) (n:=32) (m:=64) (total:=96) (v:=47065456654) (w:=93921736971) (value:=140987193625) (by decide) (by decide) (by decide) sum25445To25477 sum25477To25541
theorem sum25381To25541 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25381 160=235306009733 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25381) (b:=25445) (n:=64) (m:=96) (total:=160) (v:=94318816108) (w:=140987193625) (value:=235306009733) (by decide) (by decide) (by decide) sum25381To25445 sum25445To25541
theorem sum25573To25637 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25573 64=93549746479 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25573) (b:=25605) (n:=32) (m:=32) (total:=64) (v:=46804460535) (w:=46745285944) (value:=93549746479) (by decide) (by decide) (by decide) sum25573To25605 sum25605To25637
theorem sum25541To25637 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25541 96=140416262298 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25541) (b:=25573) (n:=32) (m:=64) (total:=96) (v:=46866515819) (w:=93549746479) (value:=140416262298) (by decide) (by decide) (by decide) sum25541To25573 sum25573To25637
theorem sum25669To25715 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25669 46=66989056504 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25669) (b:=25701) (n:=32) (m:=14) (total:=46) (v:=46614076958) (w:=20374979546) (value:=66989056504) (by decide) (by decide) (by decide) sum25669To25701 sum25701To25715
theorem sum25637To25715 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25637 78=113667156205 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25637) (b:=25669) (n:=32) (m:=46) (total:=78) (v:=46678099701) (w:=66989056504) (value:=113667156205) (by decide) (by decide) (by decide) sum25637To25669 sum25669To25715
theorem sum25541To25715 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25541 174=254083418503 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25541) (b:=25637) (n:=96) (m:=78) (total:=174) (v:=140416262298) (w:=113667156205) (value:=254083418503) (by decide) (by decide) (by decide) sum25541To25637 sum25637To25715
theorem sum25381To25715 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25381 334=489389428236 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=25381) (b:=25541) (n:=160) (m:=174) (total:=334) (v:=235306009733) (w:=254083418503) (value:=489389428236) (by decide) (by decide) (by decide) sum25381To25541 sum25541To25715
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 25381 334=489389428236 := sum25381To25715
end FiroozCount.ConfirmedUpper25381To25715
#print axioms FiroozCount.ConfirmedUpper25381To25715.total
