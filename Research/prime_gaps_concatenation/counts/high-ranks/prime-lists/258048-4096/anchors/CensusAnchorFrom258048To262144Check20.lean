import CensusAnchorFrom258048To262144Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom258048To262144
theorem c5120 : batchCheck test 5120 27=true := by decide +kernel
theorem b5120 : (i : ℕ) → (5120 ≤ i) → (i < 5147) → test i=true := batchCheck_ok _ _ _ c5120
end FiroozCount.CensusAnchorFrom258048To262144
