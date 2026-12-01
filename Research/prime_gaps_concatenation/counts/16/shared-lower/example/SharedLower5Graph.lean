import SharedLower5nodeTable
import SharedLower5termTable
import SharedLower5lossTable
import SharedLower5prevTable
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def step := linkedLossStep gate terms deletions rows 33 30
end FiroozCount.SharedLower5
