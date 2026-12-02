import CensusAnchorFrom274432To278528Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom274432To278528
theorem c5632 : batchCheck test 5632 13=true := by decide +kernel
theorem b5632 : (i : ℕ) → (5632 ≤ i) → (i < 5645) → test i=true := batchCheck_ok _ _ _ c5632
end FiroozCount.CensusAnchorFrom274432To278528
