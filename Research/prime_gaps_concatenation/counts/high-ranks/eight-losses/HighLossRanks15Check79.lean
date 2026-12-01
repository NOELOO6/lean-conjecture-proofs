import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c20224 : batchCheck test 20224 32=true := by decide +kernel
theorem b20224 : (i : ℕ) → (20224 ≤ i) → (i < 20256) → test i=true := batchCheck_ok _ _ _ c20224
theorem c20256 : batchCheck test 20256 32=true := by decide +kernel
theorem b20256 : (i : ℕ) → (20256 ≤ i) → (i < 20288) → test i=true := batchCheck_ok _ _ _ c20256
theorem c20288 : batchCheck test 20288 32=true := by decide +kernel
theorem b20288 : (i : ℕ) → (20288 ≤ i) → (i < 20320) → test i=true := batchCheck_ok _ _ _ c20288
theorem c20320 : batchCheck test 20320 32=true := by decide +kernel
theorem b20320 : (i : ℕ) → (20320 ≤ i) → (i < 20352) → test i=true := batchCheck_ok _ _ _ c20320
theorem c20352 : batchCheck test 20352 32=true := by decide +kernel
theorem b20352 : (i : ℕ) → (20352 ≤ i) → (i < 20384) → test i=true := batchCheck_ok _ _ _ c20352
theorem c20384 : batchCheck test 20384 32=true := by decide +kernel
theorem b20384 : (i : ℕ) → (20384 ≤ i) → (i < 20416) → test i=true := batchCheck_ok _ _ _ c20384
theorem c20416 : batchCheck test 20416 32=true := by decide +kernel
theorem b20416 : (i : ℕ) → (20416 ≤ i) → (i < 20448) → test i=true := batchCheck_ok _ _ _ c20416
theorem c20448 : batchCheck test 20448 32=true := by decide +kernel
theorem b20448 : (i : ℕ) → (20448 ≤ i) → (i < 20480) → test i=true := batchCheck_ok _ _ _ c20448
end FiroozCount.HighLossRanks15
