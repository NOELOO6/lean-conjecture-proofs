import RoughBlocks
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def row0 : Array SweepRow := eval% ((#[7,11,13,17,19,23,29,31,37,41,43] : Array ℕ).map (sweepRow 256))
end FiroozCount.GridBlocks
