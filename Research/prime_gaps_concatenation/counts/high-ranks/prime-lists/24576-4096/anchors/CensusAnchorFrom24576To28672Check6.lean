import CensusAnchorFrom24576To28672Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom24576To28672
theorem c1536 : batchCheck test 1536 26=true := by decide +kernel
theorem b1536 : (i : ℕ) → (1536 ≤ i) → (i < 1562) → test i=true := batchCheck_ok _ _ _ c1536
end FiroozCount.CensusAnchorFrom24576To28672
