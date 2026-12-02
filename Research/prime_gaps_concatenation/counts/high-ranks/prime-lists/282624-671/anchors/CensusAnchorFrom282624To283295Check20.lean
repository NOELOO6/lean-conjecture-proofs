import CensusAnchorFrom282624To283295Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom282624To283295
theorem c5120 : batchCheck test 5120 32=true := by decide +kernel
theorem b5120 : (i : ℕ) → (5120 ≤ i) → (i < 5152) → test i=true := batchCheck_ok _ _ _ c5120
theorem c5152 : batchCheck test 5152 32=true := by decide +kernel
theorem b5152 : (i : ℕ) → (5152 ≤ i) → (i < 5184) → test i=true := batchCheck_ok _ _ _ c5152
theorem c5184 : batchCheck test 5184 32=true := by decide +kernel
theorem b5184 : (i : ℕ) → (5184 ≤ i) → (i < 5216) → test i=true := batchCheck_ok _ _ _ c5184
theorem c5216 : batchCheck test 5216 32=true := by decide +kernel
theorem b5216 : (i : ℕ) → (5216 ≤ i) → (i < 5248) → test i=true := batchCheck_ok _ _ _ c5216
theorem c5248 : batchCheck test 5248 32=true := by decide +kernel
theorem b5248 : (i : ℕ) → (5248 ≤ i) → (i < 5280) → test i=true := batchCheck_ok _ _ _ c5248
theorem c5280 : batchCheck test 5280 32=true := by decide +kernel
theorem b5280 : (i : ℕ) → (5280 ≤ i) → (i < 5312) → test i=true := batchCheck_ok _ _ _ c5280
theorem c5312 : batchCheck test 5312 32=true := by decide +kernel
theorem b5312 : (i : ℕ) → (5312 ≤ i) → (i < 5344) → test i=true := batchCheck_ok _ _ _ c5312
theorem c5344 : batchCheck test 5344 32=true := by decide +kernel
theorem b5344 : (i : ℕ) → (5344 ≤ i) → (i < 5376) → test i=true := batchCheck_ok _ _ _ c5344
end FiroozCount.CensusAnchorFrom282624To283295
