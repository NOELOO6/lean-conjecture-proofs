import GridBlocksBase
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem ffc0 : ∀ i, 0 ≤ i → i < 4 → familyTest i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck familyTest 0 4=true)
theorem ffc4 : ∀ i, 4 ≤ i → i < 8 → familyTest i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck familyTest 4 4=true)
theorem ffc8 : ∀ i, 8 ≤ i → i < 11 → familyTest i=true := batchCheck_ok _ _ _ (by decide +kernel : batchCheck familyTest 8 3=true)
theorem ffj4_11 : ∀ i, 4 ≤ i → i < 11 → familyTest i=true := check_join ffc4 ffc8
theorem ffj0_11 : ∀ i, 0 ≤ i → i < 11 → familyTest i=true := check_join ffc0 ffj4_11
end FiroozCount.GridBlocks
