import SharedLower5termTable
import Loss5Input
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
def leafTest (i : ℕ) := let t:=terms i;decide (Loss5.quick t.x t.p=some t.val)
end FiroozCount.SharedLower5
