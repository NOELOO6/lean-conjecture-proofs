import CensusAnchorFrom221184To225280Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom221184To225280
theorem c4096 : batchCheck test 4096 32=true := by decide +kernel
theorem b4096 : (i : ℕ) → (4096 ≤ i) → (i < 4128) → test i=true := batchCheck_ok _ _ _ c4096
theorem c4128 : batchCheck test 4128 32=true := by decide +kernel
theorem b4128 : (i : ℕ) → (4128 ≤ i) → (i < 4160) → test i=true := batchCheck_ok _ _ _ c4128
theorem c4160 : batchCheck test 4160 32=true := by decide +kernel
theorem b4160 : (i : ℕ) → (4160 ≤ i) → (i < 4192) → test i=true := batchCheck_ok _ _ _ c4160
theorem c4192 : batchCheck test 4192 32=true := by decide +kernel
theorem b4192 : (i : ℕ) → (4192 ≤ i) → (i < 4224) → test i=true := batchCheck_ok _ _ _ c4192
end FiroozCount.CensusAnchorFrom221184To225280
