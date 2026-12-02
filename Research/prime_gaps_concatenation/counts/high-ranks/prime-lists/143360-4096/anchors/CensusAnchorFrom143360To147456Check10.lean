import CensusAnchorFrom143360To147456Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom143360To147456
theorem c2560 : batchCheck test 2560 32=true := by decide +kernel
theorem b2560 : (i : ℕ) → (2560 ≤ i) → (i < 2592) → test i=true := batchCheck_ok _ _ _ c2560
theorem c2592 : batchCheck test 2592 10=true := by decide +kernel
theorem b2592 : (i : ℕ) → (2592 ≤ i) → (i < 2602) → test i=true := batchCheck_ok _ _ _ c2592
end FiroozCount.CensusAnchorFrom143360To147456
