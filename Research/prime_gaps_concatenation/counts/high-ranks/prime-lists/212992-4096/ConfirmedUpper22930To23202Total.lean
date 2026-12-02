import ConfirmedUpper22930To23202Part0
import ConfirmedUpper22930To23202Part32
import ConfirmedUpper22930To23202Part64
import ConfirmedUpper22930To23202Part96
import ConfirmedUpper22930To23202Part128
import ConfirmedUpper22930To23202Part160
import ConfirmedUpper22930To23202Part192
import ConfirmedUpper22930To23202Part224
import ConfirmedUpper22930To23202Part256
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper22930To23202
theorem sum22930To22994 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22930 64=104890336567 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22930) (b:=22962) (n:=32) (m:=32) (total:=64) (v:=52484887748) (w:=52405448819) (value:=104890336567) (by decide) (by decide) (by decide) sum22930To22962 sum22962To22994
theorem sum22994To23058 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22994 64=104578416577 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22994) (b:=23026) (n:=32) (m:=32) (total:=64) (v:=52326395628) (w:=52252020949) (value:=104578416577) (by decide) (by decide) (by decide) sum22994To23026 sum23026To23058
theorem sum22930To23058 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22930 128=209468753144 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22930) (b:=22994) (n:=64) (m:=64) (total:=128) (v:=104890336567) (w:=104578416577) (value:=209468753144) (by decide) (by decide) (by decide) sum22930To22994 sum22994To23058
theorem sum23058To23122 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23058 64=104268495651 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23058) (b:=23090) (n:=32) (m:=32) (total:=64) (v:=52170137687) (w:=52098357964) (value:=104268495651) (by decide) (by decide) (by decide) sum23058To23090 sum23090To23122
theorem sum23154To23202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23154 48=77897875110 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23154) (b:=23186) (n:=32) (m:=16) (total:=48) (v:=51953776080) (w:=25944099030) (value:=77897875110) (by decide) (by decide) (by decide) sum23154To23186 sum23186To23202
theorem sum23122To23202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23122 80=129922201315 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23122) (b:=23154) (n:=32) (m:=48) (total:=80) (v:=52024326205) (w:=77897875110) (value:=129922201315) (by decide) (by decide) (by decide) sum23122To23154 sum23154To23202
theorem sum23058To23202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 23058 144=234190696966 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=23058) (b:=23122) (n:=64) (m:=80) (total:=144) (v:=104268495651) (w:=129922201315) (value:=234190696966) (by decide) (by decide) (by decide) sum23058To23122 sum23122To23202
theorem sum22930To23202 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22930 272=443659450110 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22930) (b:=23058) (n:=128) (m:=144) (total:=272) (v:=209468753144) (w:=234190696966) (value:=443659450110) (by decide) (by decide) (by decide) sum22930To23058 sum23058To23202
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22930 272=443659450110 := sum22930To23202
end FiroozCount.ConfirmedUpper22930To23202
#print axioms FiroozCount.ConfirmedUpper22930To23202.total
