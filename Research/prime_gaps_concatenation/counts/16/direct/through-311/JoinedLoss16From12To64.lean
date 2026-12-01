import JoinLossBands
import Loss16DirectFrom12To32Total
import Loss16DirectFrom32To40Total
import Loss16DirectFrom40To48Total
import Loss16DirectFrom48To52Total
import Loss16DirectFrom52To56Total
import Loss16DirectFrom56To60Total
import Loss16DirectFrom60To64Total
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.JoinedLoss16From12To64
theorem band32To48 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 32 16=100585726652090 := join_loss_bands (n:=8) (m:=8) Loss16DirectFrom32To40.total Loss16DirectFrom40To48.total
theorem band12To48 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 12 36=457824526230384 := join_loss_bands (n:=20) (m:=16) Loss16DirectFrom12To32.total band32To48
theorem band48To56 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 48 8=33558285805059 := join_loss_bands (n:=4) (m:=4) Loss16DirectFrom48To52.total Loss16DirectFrom52To56.total
theorem band56To64 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 56 8=27539808203943 := join_loss_bands (n:=4) (m:=4) Loss16DirectFrom56To60.total Loss16DirectFrom60To64.total
theorem band48To64 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 48 16=61098094009002 := join_loss_bands (n:=8) (m:=8) band48To56 band56To64
theorem band12To64 : linearSum (fun i=>primeLoss 9999999999999999 861772 (Lmo16.atPrime i)) 12 52=518922620239386 := join_loss_bands (n:=36) (m:=16) band12To48 band48To64
end FiroozCount.JoinedLoss16From12To64
#print axioms FiroozCount.JoinedLoss16From12To64.band12To64
