import SharedLower5prevTable
import Loss5Input
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def gapTest (q : ℕ) := decide (previous q=0) || checkedGap Lmo5.smallRank 184 q (previous q)
end FiroozCount.SharedLower5
