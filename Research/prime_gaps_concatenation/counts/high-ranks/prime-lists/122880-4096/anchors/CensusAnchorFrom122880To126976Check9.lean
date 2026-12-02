import CensusAnchorFrom122880To126976Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom122880To126976
theorem c2304 : batchCheck test 2304 31=true := by decide +kernel
theorem b2304 : (i : ℕ) → (2304 ≤ i) → (i < 2335) → test i=true := batchCheck_ok _ _ _ c2304
end FiroozCount.CensusAnchorFrom122880To126976
