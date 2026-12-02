import CensusAnchorFrom147456To151552Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom147456To151552
theorem c2560 : batchCheck test 2560 32=true := by decide +kernel
theorem b2560 : (i : ℕ) → (2560 ≤ i) → (i < 2592) → test i=true := batchCheck_ok _ _ _ c2560
theorem c2592 : batchCheck test 2592 32=true := by decide +kernel
theorem b2592 : (i : ℕ) → (2592 ≤ i) → (i < 2624) → test i=true := batchCheck_ok _ _ _ c2592
theorem c2624 : batchCheck test 2624 32=true := by decide +kernel
theorem b2624 : (i : ℕ) → (2624 ≤ i) → (i < 2656) → test i=true := batchCheck_ok _ _ _ c2624
theorem c2656 : batchCheck test 2656 19=true := by decide +kernel
theorem b2656 : (i : ℕ) → (2656 ≤ i) → (i < 2675) → test i=true := batchCheck_ok _ _ _ c2656
end FiroozCount.CensusAnchorFrom147456To151552
