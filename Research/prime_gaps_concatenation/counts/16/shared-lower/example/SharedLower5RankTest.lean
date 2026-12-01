import SharedLower5lossTable
import Loss5Input
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def rankTest (i : ℕ) := deletionCheck (fun _ _=>none) Loss5.pc Lmo5.smallRank Lmo5.atPrime 316 184 ((lossWord i)>>>160) (deletions i)
end FiroozCount.SharedLower5
