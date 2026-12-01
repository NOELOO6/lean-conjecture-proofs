import GridBlocksTable
import GridExtensionTile3
import GridExtensionTile4
namespace FiroozCount.GridExtension
open Wheel30
open GridBlocks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def b3_5 := joinBlock tile3 tile4
def b0_5 := joinBlock GridBlocks.b0_3 b3_5
end FiroozCount.GridExtension
