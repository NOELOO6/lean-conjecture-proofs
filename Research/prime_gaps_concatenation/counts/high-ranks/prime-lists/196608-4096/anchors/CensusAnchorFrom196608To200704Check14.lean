import CensusAnchorFrom196608To200704Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom196608To200704
theorem c3584 : batchCheck test 3584 32=true := by decide +kernel
theorem b3584 : (i : ℕ) → (3584 ≤ i) → (i < 3616) → test i=true := batchCheck_ok _ _ _ c3584
end FiroozCount.CensusAnchorFrom196608To200704
