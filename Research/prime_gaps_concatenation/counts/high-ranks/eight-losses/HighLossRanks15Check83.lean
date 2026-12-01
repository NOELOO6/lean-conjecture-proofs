import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c21248 : batchCheck test 21248 32=true := by decide +kernel
theorem b21248 : (i : ℕ) → (21248 ≤ i) → (i < 21280) → test i=true := batchCheck_ok _ _ _ c21248
theorem c21280 : batchCheck test 21280 32=true := by decide +kernel
theorem b21280 : (i : ℕ) → (21280 ≤ i) → (i < 21312) → test i=true := batchCheck_ok _ _ _ c21280
theorem c21312 : batchCheck test 21312 32=true := by decide +kernel
theorem b21312 : (i : ℕ) → (21312 ≤ i) → (i < 21344) → test i=true := batchCheck_ok _ _ _ c21312
theorem c21344 : batchCheck test 21344 32=true := by decide +kernel
theorem b21344 : (i : ℕ) → (21344 ≤ i) → (i < 21376) → test i=true := batchCheck_ok _ _ _ c21344
theorem c21376 : batchCheck test 21376 32=true := by decide +kernel
theorem b21376 : (i : ℕ) → (21376 ≤ i) → (i < 21408) → test i=true := batchCheck_ok _ _ _ c21376
theorem c21408 : batchCheck test 21408 32=true := by decide +kernel
theorem b21408 : (i : ℕ) → (21408 ≤ i) → (i < 21440) → test i=true := batchCheck_ok _ _ _ c21408
theorem c21440 : batchCheck test 21440 32=true := by decide +kernel
theorem b21440 : (i : ℕ) → (21440 ≤ i) → (i < 21472) → test i=true := batchCheck_ok _ _ _ c21440
theorem c21472 : batchCheck test 21472 32=true := by decide +kernel
theorem b21472 : (i : ℕ) → (21472 ≤ i) → (i < 21504) → test i=true := batchCheck_ok _ _ _ c21472
end FiroozCount.HighLossRanks15
