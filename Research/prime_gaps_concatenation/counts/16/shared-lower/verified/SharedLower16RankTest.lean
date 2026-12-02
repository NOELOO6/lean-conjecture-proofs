import SharedLower16lossTable
import Lmo16Index
import Quick16Rank
import SharedLower16RankOracle
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower16
def rankTest (i : ℕ) := deletionCheck (fun _ _ => none) rank Lmo16.numericRank Lmo16.atPrime 100761598 861772 ((lossWord i) >>> 160) (deletions i)
end FiroozCount.SharedLower16
