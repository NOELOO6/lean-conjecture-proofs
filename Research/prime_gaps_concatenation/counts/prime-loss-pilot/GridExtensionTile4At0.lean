import GridExtensionData4
namespace FiroozCount.GridExtension
open Wheel30
open GridBlocks
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem g4_c0 : ∀ i, 0 ≤ i → i < 8 → test4 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test4 0 8=true)
theorem g4_c8 : ∀ i, 8 ≤ i → i < 11 → test4 i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck test4 8 3=true)
theorem g4_j0_11 : ∀ i, 0 ≤ i → i < 11 → test4 i=true := check_join g4_c0 g4_c8
end FiroozCount.GridExtension
