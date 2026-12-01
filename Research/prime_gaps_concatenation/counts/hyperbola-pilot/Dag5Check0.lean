import Dag5Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.D5
theorem c0 : batchCheck test 0 256=true := by decide +kernel
theorem b0 : (i : ℕ) → (0 ≤ i) → (i < 256) → test i=true := batchCheck_ok _ _ _ c0
theorem c256 : batchCheck test 256 168=true := by decide +kernel
theorem b256 : (i : ℕ) → (256 ≤ i) → (i < 424) → test i=true := batchCheck_ok _ _ _ c256
end FiroozCount.D5
