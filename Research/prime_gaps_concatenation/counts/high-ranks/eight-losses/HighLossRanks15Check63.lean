import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c16128 : batchCheck test 16128 32=true := by decide +kernel
theorem b16128 : (i : ℕ) → (16128 ≤ i) → (i < 16160) → test i=true := batchCheck_ok _ _ _ c16128
theorem c16160 : batchCheck test 16160 32=true := by decide +kernel
theorem b16160 : (i : ℕ) → (16160 ≤ i) → (i < 16192) → test i=true := batchCheck_ok _ _ _ c16160
theorem c16192 : batchCheck test 16192 32=true := by decide +kernel
theorem b16192 : (i : ℕ) → (16192 ≤ i) → (i < 16224) → test i=true := batchCheck_ok _ _ _ c16192
theorem c16224 : batchCheck test 16224 32=true := by decide +kernel
theorem b16224 : (i : ℕ) → (16224 ≤ i) → (i < 16256) → test i=true := batchCheck_ok _ _ _ c16224
theorem c16256 : batchCheck test 16256 32=true := by decide +kernel
theorem b16256 : (i : ℕ) → (16256 ≤ i) → (i < 16288) → test i=true := batchCheck_ok _ _ _ c16256
theorem c16288 : batchCheck test 16288 32=true := by decide +kernel
theorem b16288 : (i : ℕ) → (16288 ≤ i) → (i < 16320) → test i=true := batchCheck_ok _ _ _ c16288
theorem c16320 : batchCheck test 16320 32=true := by decide +kernel
theorem b16320 : (i : ℕ) → (16320 ≤ i) → (i < 16352) → test i=true := batchCheck_ok _ _ _ c16320
theorem c16352 : batchCheck test 16352 32=true := by decide +kernel
theorem b16352 : (i : ℕ) → (16352 ≤ i) → (i < 16384) → test i=true := batchCheck_ok _ _ _ c16352
end FiroozCount.HighLossRanks15
