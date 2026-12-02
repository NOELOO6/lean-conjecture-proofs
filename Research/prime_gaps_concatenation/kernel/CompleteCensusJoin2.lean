import ConfirmedUpper55342To57171Total
import ConfirmedUpper57171To59105Total
set_option maxHeartbeats 0
namespace FiroozCount.CompleteCensusJoin2
theorem band55342To59105 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 55342 3763=2378522326194 :=
  join_loss_values (f:=(fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i))) (a:=55342) (b:=57171) (n:=1829) (m:=1934)
    (total:=3763) (v:=1176302791603) (w:=1202219534591) (value:=2378522326194) (by decide) (by decide) (by decide) ConfirmedUpper55342To57171.total ConfirmedUpper57171To59105.total
theorem total : linearSum (fun i=>primeLoss 9999999999999999 861772 (Nat.nth Nat.Prime i)) 55342 3763=2378522326194 := band55342To59105
end FiroozCount.CompleteCensusJoin2
#print axioms FiroozCount.CompleteCensusJoin2.total
