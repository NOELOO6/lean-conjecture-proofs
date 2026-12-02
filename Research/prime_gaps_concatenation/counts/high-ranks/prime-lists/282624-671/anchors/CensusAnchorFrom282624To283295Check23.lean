import CensusAnchorFrom282624To283295Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom282624To283295
theorem c5888 : batchCheck test 5888 18=true := by decide +kernel
theorem b5888 : (i : ℕ) → (5888 ≤ i) → (i < 5906) → test i=true := batchCheck_ok _ _ _ c5888
end FiroozCount.CensusAnchorFrom282624To283295
