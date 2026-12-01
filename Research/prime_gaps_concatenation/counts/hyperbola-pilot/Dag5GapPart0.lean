import Dag5GapBase
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D5
theorem gap0Checked : batchCheck gapTest 0 128=true := by decide +kernel
theorem gap0 : ∀ i, 0 ≤ i → i < 128 → gapTest i=true := batchCheck_ok _ _ _ gap0Checked
theorem gap128Checked : batchCheck gapTest 128 57=true := by decide +kernel
theorem gap128 : ∀ i, 128 ≤ i → i < 185 → gapTest i=true := batchCheck_ok _ _ _ gap128Checked
end FiroozCount.D5
