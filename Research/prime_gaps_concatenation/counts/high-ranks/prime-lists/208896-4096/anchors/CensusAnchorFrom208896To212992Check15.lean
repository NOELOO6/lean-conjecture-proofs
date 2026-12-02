import CensusAnchorFrom208896To212992Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom208896To212992
theorem c3840 : batchCheck test 3840 32=true := by decide +kernel
theorem b3840 : (i : ℕ) → (3840 ≤ i) → (i < 3872) → test i=true := batchCheck_ok _ _ _ c3840
theorem c3872 : batchCheck test 3872 14=true := by decide +kernel
theorem b3872 : (i : ℕ) → (3872 ≤ i) → (i < 3886) → test i=true := batchCheck_ok _ _ _ c3872
end FiroozCount.CensusAnchorFrom208896To212992
