import CensusAnchorFrom126976To131072Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom126976To131072
theorem c2304 : batchCheck test 2304 32=true := by decide +kernel
theorem b2304 : (i : ℕ) → (2304 ≤ i) → (i < 2336) → test i=true := batchCheck_ok _ _ _ c2304
theorem c2336 : batchCheck test 2336 32=true := by decide +kernel
theorem b2336 : (i : ℕ) → (2336 ≤ i) → (i < 2368) → test i=true := batchCheck_ok _ _ _ c2336
theorem c2368 : batchCheck test 2368 15=true := by decide +kernel
theorem b2368 : (i : ℕ) → (2368 ≤ i) → (i < 2383) → test i=true := batchCheck_ok _ _ _ c2368
end FiroozCount.CensusAnchorFrom126976To131072
