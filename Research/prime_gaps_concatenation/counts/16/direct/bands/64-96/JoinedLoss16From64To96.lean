import JoinLossBands
import Loss16DirectFrom64To66Total
import Loss16DirectFrom66To70Total
import Loss16DirectFrom70To74Total
import Loss16DirectFrom74To78Total
import Loss16DirectFrom78To82Total
import Loss16DirectFrom82To86Total
import Loss16DirectFrom86To90Total
import Loss16DirectFrom90To94Total
import Loss16DirectFrom94To96Total
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.JoinedLoss16From64To96
theorem band64To70 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 64 6=17380182410457 := join_loss_values (n:=2) (m:=4) (by decide) (by decide) (by decide) Loss16DirectFrom64To66.total Loss16DirectFrom66To70.total
theorem band70To78 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 70 8=20125551866563 := join_loss_values (n:=4) (m:=4) (by decide) (by decide) (by decide) Loss16DirectFrom70To74.total Loss16DirectFrom74To78.total
theorem band64To78 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 64 14=37505734277020 := join_loss_values (n:=6) (m:=8) (by decide) (by decide) (by decide) band64To70 band70To78
theorem band78To86 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 78 8=17415484948138 := join_loss_values (n:=4) (m:=4) (by decide) (by decide) (by decide) Loss16DirectFrom78To82.total Loss16DirectFrom82To86.total
theorem band90To96 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 90 6=11089620988999 := join_loss_values (n:=4) (m:=2) (by decide) (by decide) (by decide) Loss16DirectFrom90To94.total Loss16DirectFrom94To96.total
theorem band86To96 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 86 10=19050305726318 := join_loss_values (n:=4) (m:=6) (by decide) (by decide) (by decide) Loss16DirectFrom86To90.total band90To96
theorem band78To96 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 78 18=36465790674456 := join_loss_values (n:=8) (m:=10) (by decide) (by decide) (by decide) band78To86 band86To96
theorem band64To96 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 64 32=73971524951476 := join_loss_values (n:=14) (m:=18) (by decide) (by decide) (by decide) band64To78 band78To96
end FiroozCount.JoinedLoss16From64To96
#print axioms FiroozCount.JoinedLoss16From64To96.band64To96
