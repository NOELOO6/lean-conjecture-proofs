import CensusAnchorFrom98304To102400Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom98304To102400
theorem c2048 : batchCheck test 2048 32=true := by decide +kernel
theorem b2048 : (i : ℕ) → (2048 ≤ i) → (i < 2080) → test i=true := batchCheck_ok _ _ _ c2048
theorem c2080 : batchCheck test 2080 13=true := by decide +kernel
theorem b2080 : (i : ℕ) → (2080 ≤ i) → (i < 2093) → test i=true := batchCheck_ok _ _ _ c2080
end FiroozCount.CensusAnchorFrom98304To102400
