import CensusAnchorFrom262144To266240Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom262144To266240
theorem c5120 : batchCheck test 5120 32=true := by decide +kernel
theorem b5120 : (i : ℕ) → (5120 ≤ i) → (i < 5152) → test i=true := batchCheck_ok _ _ _ c5120
theorem c5152 : batchCheck test 5152 32=true := by decide +kernel
theorem b5152 : (i : ℕ) → (5152 ≤ i) → (i < 5184) → test i=true := batchCheck_ok _ _ _ c5152
theorem c5184 : batchCheck test 5184 32=true := by decide +kernel
theorem b5184 : (i : ℕ) → (5184 ≤ i) → (i < 5216) → test i=true := batchCheck_ok _ _ _ c5184
theorem c5216 : batchCheck test 5216 7=true := by decide +kernel
theorem b5216 : (i : ℕ) → (5216 ≤ i) → (i < 5223) → test i=true := batchCheck_ok _ _ _ c5216
end FiroozCount.CensusAnchorFrom262144To266240
