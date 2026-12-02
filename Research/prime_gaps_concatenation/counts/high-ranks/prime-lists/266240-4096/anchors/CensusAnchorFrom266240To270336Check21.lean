import CensusAnchorFrom266240To270336Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom266240To270336
theorem c5376 : batchCheck test 5376 10=true := by decide +kernel
theorem b5376 : (i : ℕ) → (5376 ≤ i) → (i < 5386) → test i=true := batchCheck_ok _ _ _ c5376
end FiroozCount.CensusAnchorFrom266240To270336
