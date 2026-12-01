import CensusAnchorFrom28672To32768Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom28672To32768
theorem c1536 : batchCheck test 1536 32=true := by decide +kernel
theorem b1536 : (i : ℕ) → (1536 ≤ i) → (i < 1568) → test i=true := batchCheck_ok _ _ _ c1536
theorem c1568 : batchCheck test 1568 16=true := by decide +kernel
theorem b1568 : (i : ℕ) → (1568 ≤ i) → (i < 1584) → test i=true := batchCheck_ok _ _ _ c1568
end FiroozCount.CensusAnchorFrom28672To32768
