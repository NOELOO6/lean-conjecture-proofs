import GridBlocksData1
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem g1_c0 : ∀ i, 0 ≤ i → i < 8 → test1 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test1 0 8=true)
theorem g1_c8 : ∀ i, 8 ≤ i → i < 11 → test1 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test1 8 3=true)
theorem g1_j0_11 : ∀ i, 0 ≤ i → i < 11 → test1 i=true := check_join g1_c0 g1_c8
end FiroozCount.GridBlocks
