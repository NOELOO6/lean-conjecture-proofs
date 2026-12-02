import CensusAnchorFrom61440To65536Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom61440To65536
theorem c1792 : batchCheck test 1792 12=true := by decide +kernel
theorem b1792 : (i : ℕ) → (1792 ≤ i) → (i < 1804) → test i=true := batchCheck_ok _ _ _ c1792
end FiroozCount.CensusAnchorFrom61440To65536
