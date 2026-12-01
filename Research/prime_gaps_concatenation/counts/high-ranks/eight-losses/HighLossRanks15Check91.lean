import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c23296 : batchCheck test 23296 32=true := by decide +kernel
theorem b23296 : (i : ℕ) → (23296 ≤ i) → (i < 23328) → test i=true := batchCheck_ok _ _ _ c23296
theorem c23328 : batchCheck test 23328 32=true := by decide +kernel
theorem b23328 : (i : ℕ) → (23328 ≤ i) → (i < 23360) → test i=true := batchCheck_ok _ _ _ c23328
theorem c23360 : batchCheck test 23360 32=true := by decide +kernel
theorem b23360 : (i : ℕ) → (23360 ≤ i) → (i < 23392) → test i=true := batchCheck_ok _ _ _ c23360
theorem c23392 : batchCheck test 23392 32=true := by decide +kernel
theorem b23392 : (i : ℕ) → (23392 ≤ i) → (i < 23424) → test i=true := batchCheck_ok _ _ _ c23392
theorem c23424 : batchCheck test 23424 32=true := by decide +kernel
theorem b23424 : (i : ℕ) → (23424 ≤ i) → (i < 23456) → test i=true := batchCheck_ok _ _ _ c23424
theorem c23456 : batchCheck test 23456 32=true := by decide +kernel
theorem b23456 : (i : ℕ) → (23456 ≤ i) → (i < 23488) → test i=true := batchCheck_ok _ _ _ c23456
theorem c23488 : batchCheck test 23488 32=true := by decide +kernel
theorem b23488 : (i : ℕ) → (23488 ≤ i) → (i < 23520) → test i=true := batchCheck_ok _ _ _ c23488
theorem c23520 : batchCheck test 23520 32=true := by decide +kernel
theorem b23520 : (i : ℕ) → (23520 ≤ i) → (i < 23552) → test i=true := batchCheck_ok _ _ _ c23520
end FiroozCount.HighLossRanks15
