import CoveredRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CoveredRanks15
theorem c3584 : batchCheck test 3584 32=true := by decide +kernel
theorem b3584 : (i : ℕ) → (3584 ≤ i) → (i < 3616) → test i=true := batchCheck_ok _ _ _ c3584
theorem c3616 : batchCheck test 3616 29=true := by decide +kernel
theorem b3616 : (i : ℕ) → (3616 ≤ i) → (i < 3645) → test i=true := batchCheck_ok _ _ _ c3616
end FiroozCount.CoveredRanks15
