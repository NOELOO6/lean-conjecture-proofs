import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c22272 : batchCheck test 22272 32=true := by decide +kernel
theorem b22272 : (i : ℕ) → (22272 ≤ i) → (i < 22304) → test i=true := batchCheck_ok _ _ _ c22272
theorem c22304 : batchCheck test 22304 32=true := by decide +kernel
theorem b22304 : (i : ℕ) → (22304 ≤ i) → (i < 22336) → test i=true := batchCheck_ok _ _ _ c22304
theorem c22336 : batchCheck test 22336 32=true := by decide +kernel
theorem b22336 : (i : ℕ) → (22336 ≤ i) → (i < 22368) → test i=true := batchCheck_ok _ _ _ c22336
theorem c22368 : batchCheck test 22368 32=true := by decide +kernel
theorem b22368 : (i : ℕ) → (22368 ≤ i) → (i < 22400) → test i=true := batchCheck_ok _ _ _ c22368
theorem c22400 : batchCheck test 22400 32=true := by decide +kernel
theorem b22400 : (i : ℕ) → (22400 ≤ i) → (i < 22432) → test i=true := batchCheck_ok _ _ _ c22400
theorem c22432 : batchCheck test 22432 32=true := by decide +kernel
theorem b22432 : (i : ℕ) → (22432 ≤ i) → (i < 22464) → test i=true := batchCheck_ok _ _ _ c22432
theorem c22464 : batchCheck test 22464 32=true := by decide +kernel
theorem b22464 : (i : ℕ) → (22464 ≤ i) → (i < 22496) → test i=true := batchCheck_ok _ _ _ c22464
theorem c22496 : batchCheck test 22496 32=true := by decide +kernel
theorem b22496 : (i : ℕ) → (22496 ≤ i) → (i < 22528) → test i=true := batchCheck_ok _ _ _ c22496
end FiroozCount.HighLossRanks15
