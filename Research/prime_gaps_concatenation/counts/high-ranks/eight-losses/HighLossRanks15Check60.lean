import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c15360 : batchCheck test 15360 32=true := by decide +kernel
theorem b15360 : (i : ℕ) → (15360 ≤ i) → (i < 15392) → test i=true := batchCheck_ok _ _ _ c15360
theorem c15392 : batchCheck test 15392 32=true := by decide +kernel
theorem b15392 : (i : ℕ) → (15392 ≤ i) → (i < 15424) → test i=true := batchCheck_ok _ _ _ c15392
theorem c15424 : batchCheck test 15424 32=true := by decide +kernel
theorem b15424 : (i : ℕ) → (15424 ≤ i) → (i < 15456) → test i=true := batchCheck_ok _ _ _ c15424
theorem c15456 : batchCheck test 15456 32=true := by decide +kernel
theorem b15456 : (i : ℕ) → (15456 ≤ i) → (i < 15488) → test i=true := batchCheck_ok _ _ _ c15456
theorem c15488 : batchCheck test 15488 32=true := by decide +kernel
theorem b15488 : (i : ℕ) → (15488 ≤ i) → (i < 15520) → test i=true := batchCheck_ok _ _ _ c15488
theorem c15520 : batchCheck test 15520 32=true := by decide +kernel
theorem b15520 : (i : ℕ) → (15520 ≤ i) → (i < 15552) → test i=true := batchCheck_ok _ _ _ c15520
theorem c15552 : batchCheck test 15552 32=true := by decide +kernel
theorem b15552 : (i : ℕ) → (15552 ≤ i) → (i < 15584) → test i=true := batchCheck_ok _ _ _ c15552
theorem c15584 : batchCheck test 15584 32=true := by decide +kernel
theorem b15584 : (i : ℕ) → (15584 ≤ i) → (i < 15616) → test i=true := batchCheck_ok _ _ _ c15584
end FiroozCount.HighLossRanks15
