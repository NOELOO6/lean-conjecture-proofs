import CensusAnchorFrom184320To188416Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom184320To188416
theorem c3328 : batchCheck test 3328 13=true := by decide +kernel
theorem b3328 : (i : ℕ) → (3328 ≤ i) → (i < 3341) → test i=true := batchCheck_ok _ _ _ c3328
end FiroozCount.CensusAnchorFrom184320To188416
