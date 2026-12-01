import GridBlocksData2
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem g2_c0 : ∀ i, 0 ≤ i → i < 8 → test2 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test2 0 8=true)
theorem g2_c8 : ∀ i, 8 ≤ i → i < 11 → test2 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test2 8 3=true)
theorem g2_j0_11 : ∀ i, 0 ≤ i → i < 11 → test2 i=true := check_join g2_c0 g2_c8
end FiroozCount.GridBlocks
