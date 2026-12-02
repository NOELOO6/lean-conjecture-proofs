import CensusAnchorFrom217088To221184Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom217088To221184
theorem c4096 : batchCheck test 4096 27=true := by decide +kernel
theorem b4096 : (i : ℕ) → (4096 ≤ i) → (i < 4123) → test i=true := batchCheck_ok _ _ _ c4096
end FiroozCount.CensusAnchorFrom217088To221184
