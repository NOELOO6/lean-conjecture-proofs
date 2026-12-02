import ConfirmedUpper22660To22930Part0
import ConfirmedUpper22660To22930Part32
import ConfirmedUpper22660To22930Part64
import ConfirmedUpper22660To22930Part96
import ConfirmedUpper22660To22930Part128
import ConfirmedUpper22660To22930Part160
import ConfirmedUpper22660To22930Part192
import ConfirmedUpper22660To22930Part224
import ConfirmedUpper22660To22930Part256
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.ConfirmedUpper22660To22930
theorem sum22660To22724 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22660 64=106228008241 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22660) (b:=22692) (n:=32) (m:=32) (total:=64) (v:=53151324227) (w:=53076684014) (value:=106228008241) (by decide) (by decide) (by decide) sum22660To22692 sum22692To22724
theorem sum22724To22788 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22724 64=105935837713 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22724) (b:=22756) (n:=32) (m:=32) (total:=64) (v:=53008928411) (w:=52926909302) (value:=105935837713) (by decide) (by decide) (by decide) sum22724To22756 sum22756To22788
theorem sum22660To22788 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22660 128=212163845954 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22660) (b:=22724) (n:=64) (m:=64) (total:=128) (v:=106228008241) (w:=105935837713) (value:=212163845954) (by decide) (by decide) (by decide) sum22660To22724 sum22724To22788
theorem sum22788To22852 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22788 64=105610936661 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22788) (b:=22820) (n:=32) (m:=32) (total:=64) (v:=52843967112) (w:=52766969549) (value:=105610936661) (by decide) (by decide) (by decide) sum22788To22820 sum22820To22852
theorem sum22884To22930 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22884 46=75592890905 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22884) (b:=22916) (n:=32) (m:=14) (total:=46) (v:=52602254423) (w:=22990636482) (value:=75592890905) (by decide) (by decide) (by decide) sum22884To22916 sum22916To22930
theorem sum22852To22930 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22852 78=128274090877 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22852) (b:=22884) (n:=32) (m:=46) (total:=78) (v:=52681199972) (w:=75592890905) (value:=128274090877) (by decide) (by decide) (by decide) sum22852To22884 sum22884To22930
theorem sum22788To22930 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22788 142=233885027538 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22788) (b:=22852) (n:=64) (m:=78) (total:=142) (v:=105610936661) (w:=128274090877) (value:=233885027538) (by decide) (by decide) (by decide) sum22788To22852 sum22852To22930
theorem sum22660To22930 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22660 270=446048873492 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=22660) (b:=22788) (n:=128) (m:=142) (total:=270) (v:=212163845954) (w:=233885027538) (value:=446048873492) (by decide) (by decide) (by decide) sum22660To22788 sum22788To22930
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 22660 270=446048873492 := sum22660To22930
end FiroozCount.ConfirmedUpper22660To22930
#print axioms FiroozCount.ConfirmedUpper22660To22930.total
