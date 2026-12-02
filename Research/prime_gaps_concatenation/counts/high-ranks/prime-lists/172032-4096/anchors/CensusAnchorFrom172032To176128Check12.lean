import CensusAnchorFrom172032To176128Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom172032To176128
theorem c3072 : batchCheck test 3072 32=true := by decide +kernel
theorem b3072 : (i : ℕ) → (3072 ≤ i) → (i < 3104) → test i=true := batchCheck_ok _ _ _ c3072
theorem c3104 : batchCheck test 3104 23=true := by decide +kernel
theorem b3104 : (i : ℕ) → (3104 ≤ i) → (i < 3127) → test i=true := batchCheck_ok _ _ _ c3104
end FiroozCount.CensusAnchorFrom172032To176128
