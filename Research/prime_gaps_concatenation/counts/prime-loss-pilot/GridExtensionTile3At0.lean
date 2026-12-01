import GridExtensionData3
namespace FiroozCount.GridExtension
open Wheel30
open GridBlocks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem g3_c0 : ∀ i, 0 ≤ i → i < 8 → test3 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test3 0 8=true)
theorem g3_c8 : ∀ i, 8 ≤ i → i < 11 → test3 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test3 8 3=true)
theorem g3_j0_11 : ∀ i, 0 ≤ i → i < 11 → test3 i=true := check_join g3_c0 g3_c8
end FiroozCount.GridExtension
