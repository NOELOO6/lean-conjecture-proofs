import GridBlocksTile0
import GridBlocksTile1
import GridBlocksTile2
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def b1_3 := joinBlock tile1 tile2
def b0_3 := joinBlock tile0 b1_3
end FiroozCount.GridBlocks
