import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c22016 : batchCheck test 22016 32=true := by decide +kernel
theorem b22016 : (i : ℕ) → (22016 ≤ i) → (i < 22048) → test i=true := batchCheck_ok _ _ _ c22016
theorem c22048 : batchCheck test 22048 32=true := by decide +kernel
theorem b22048 : (i : ℕ) → (22048 ≤ i) → (i < 22080) → test i=true := batchCheck_ok _ _ _ c22048
theorem c22080 : batchCheck test 22080 32=true := by decide +kernel
theorem b22080 : (i : ℕ) → (22080 ≤ i) → (i < 22112) → test i=true := batchCheck_ok _ _ _ c22080
theorem c22112 : batchCheck test 22112 32=true := by decide +kernel
theorem b22112 : (i : ℕ) → (22112 ≤ i) → (i < 22144) → test i=true := batchCheck_ok _ _ _ c22112
theorem c22144 : batchCheck test 22144 32=true := by decide +kernel
theorem b22144 : (i : ℕ) → (22144 ≤ i) → (i < 22176) → test i=true := batchCheck_ok _ _ _ c22144
theorem c22176 : batchCheck test 22176 32=true := by decide +kernel
theorem b22176 : (i : ℕ) → (22176 ≤ i) → (i < 22208) → test i=true := batchCheck_ok _ _ _ c22176
theorem c22208 : batchCheck test 22208 32=true := by decide +kernel
theorem b22208 : (i : ℕ) → (22208 ≤ i) → (i < 22240) → test i=true := batchCheck_ok _ _ _ c22208
theorem c22240 : batchCheck test 22240 32=true := by decide +kernel
theorem b22240 : (i : ℕ) → (22240 ≤ i) → (i < 22272) → test i=true := batchCheck_ok _ _ _ c22240
end FiroozCount.HighLossRanks15
