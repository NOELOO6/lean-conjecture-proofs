import CensusAnchorFrom229376To233472Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom229376To233472
theorem c4352 : batchCheck test 4352 32=true := by decide +kernel
theorem b4352 : (i : ℕ) → (4352 ≤ i) → (i < 4384) → test i=true := batchCheck_ok _ _ _ c4352
theorem c4384 : batchCheck test 4384 3=true := by decide +kernel
theorem b4384 : (i : ℕ) → (4384 ≤ i) → (i < 4387) → test i=true := batchCheck_ok _ _ _ c4384
end FiroozCount.CensusAnchorFrom229376To233472
