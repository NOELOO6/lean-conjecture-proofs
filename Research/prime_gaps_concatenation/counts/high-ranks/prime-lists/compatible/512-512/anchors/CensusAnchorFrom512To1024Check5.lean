import CensusAnchorFrom512To1024Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom512To1024
theorem c1280 : batchCheck test 1280 32=true := by decide +kernel
theorem b1280 : (i : ℕ) → (1280 ≤ i) → (i < 1312) → test i=true := batchCheck_ok _ _ _ c1280
theorem c1312 : batchCheck test 1312 32=true := by decide +kernel
theorem b1312 : (i : ℕ) → (1312 ≤ i) → (i < 1344) → test i=true := batchCheck_ok _ _ _ c1312
theorem c1344 : batchCheck test 1344 32=true := by decide +kernel
theorem b1344 : (i : ℕ) → (1344 ≤ i) → (i < 1376) → test i=true := batchCheck_ok _ _ _ c1344
theorem c1376 : batchCheck test 1376 10=true := by decide +kernel
theorem b1376 : (i : ℕ) → (1376 ≤ i) → (i < 1386) → test i=true := batchCheck_ok _ _ _ c1376
end FiroozCount.CensusAnchorFrom512To1024
