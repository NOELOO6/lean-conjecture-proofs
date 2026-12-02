import CensusAnchorFrom102400To106496Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom102400To106496
theorem c2048 : batchCheck test 2048 32=true := by decide +kernel
theorem b2048 : (i : ℕ) → (2048 ≤ i) → (i < 2080) → test i=true := batchCheck_ok _ _ _ c2048
theorem c2080 : batchCheck test 2080 32=true := by decide +kernel
theorem b2080 : (i : ℕ) → (2080 ≤ i) → (i < 2112) → test i=true := batchCheck_ok _ _ _ c2080
theorem c2112 : batchCheck test 2112 12=true := by decide +kernel
theorem b2112 : (i : ℕ) → (2112 ≤ i) → (i < 2124) → test i=true := batchCheck_ok _ _ _ c2112
end FiroozCount.CensusAnchorFrom102400To106496
