import CensusAnchorFrom155648To159744Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom155648To159744
theorem c2816 : batchCheck test 2816 6=true := by decide +kernel
theorem b2816 : (i : ℕ) → (2816 ≤ i) → (i < 2822) → test i=true := batchCheck_ok _ _ _ c2816
end FiroozCount.CensusAnchorFrom155648To159744
