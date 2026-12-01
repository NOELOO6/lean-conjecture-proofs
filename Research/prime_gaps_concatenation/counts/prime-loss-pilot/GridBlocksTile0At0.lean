import GridBlocksData0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem g0_c0 : ∀ i, 0 ≤ i → i < 8 → test0 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test0 0 8=true)
theorem g0_c8 : ∀ i, 8 ≤ i → i < 11 → test0 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test0 8 3=true)
theorem g0_j0_11 : ∀ i, 0 ≤ i → i < 11 → test0 i=true := check_join g0_c0 g0_c8
end FiroozCount.GridBlocks
