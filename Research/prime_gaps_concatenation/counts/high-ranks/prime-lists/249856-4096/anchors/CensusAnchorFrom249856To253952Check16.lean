import CensusAnchorFrom249856To253952Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom249856To253952
theorem c4096 : batchCheck test 4096 32=true := by decide +kernel
theorem b4096 : (i : ℕ) → (4096 ≤ i) → (i < 4128) → test i=true := batchCheck_ok _ _ _ c4096
theorem c4128 : batchCheck test 4128 32=true := by decide +kernel
theorem b4128 : (i : ℕ) → (4128 ≤ i) → (i < 4160) → test i=true := batchCheck_ok _ _ _ c4128
theorem c4160 : batchCheck test 4160 32=true := by decide +kernel
theorem b4160 : (i : ℕ) → (4160 ≤ i) → (i < 4192) → test i=true := batchCheck_ok _ _ _ c4160
theorem c4192 : batchCheck test 4192 32=true := by decide +kernel
theorem b4192 : (i : ℕ) → (4192 ≤ i) → (i < 4224) → test i=true := batchCheck_ok _ _ _ c4192
theorem c4224 : batchCheck test 4224 32=true := by decide +kernel
theorem b4224 : (i : ℕ) → (4224 ≤ i) → (i < 4256) → test i=true := batchCheck_ok _ _ _ c4224
theorem c4256 : batchCheck test 4256 32=true := by decide +kernel
theorem b4256 : (i : ℕ) → (4256 ≤ i) → (i < 4288) → test i=true := batchCheck_ok _ _ _ c4256
theorem c4288 : batchCheck test 4288 32=true := by decide +kernel
theorem b4288 : (i : ℕ) → (4288 ≤ i) → (i < 4320) → test i=true := batchCheck_ok _ _ _ c4288
theorem c4320 : batchCheck test 4320 32=true := by decide +kernel
theorem b4320 : (i : ℕ) → (4320 ≤ i) → (i < 4352) → test i=true := batchCheck_ok _ _ _ c4320
end FiroozCount.CensusAnchorFrom249856To253952
