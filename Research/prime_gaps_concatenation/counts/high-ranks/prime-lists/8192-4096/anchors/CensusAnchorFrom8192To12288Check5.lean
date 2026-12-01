import CensusAnchorFrom8192To12288Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom8192To12288
theorem c1280 : batchCheck test 1280 32=true := by decide +kernel
theorem b1280 : (i : ℕ) → (1280 ≤ i) → (i < 1312) → test i=true := batchCheck_ok _ _ _ c1280
theorem c1312 : batchCheck test 1312 32=true := by decide +kernel
theorem b1312 : (i : ℕ) → (1312 ≤ i) → (i < 1344) → test i=true := batchCheck_ok _ _ _ c1312
theorem c1344 : batchCheck test 1344 32=true := by decide +kernel
theorem b1344 : (i : ℕ) → (1344 ≤ i) → (i < 1376) → test i=true := batchCheck_ok _ _ _ c1344
theorem c1376 : batchCheck test 1376 32=true := by decide +kernel
theorem b1376 : (i : ℕ) → (1376 ≤ i) → (i < 1408) → test i=true := batchCheck_ok _ _ _ c1376
theorem c1408 : batchCheck test 1408 32=true := by decide +kernel
theorem b1408 : (i : ℕ) → (1408 ≤ i) → (i < 1440) → test i=true := batchCheck_ok _ _ _ c1408
theorem c1440 : batchCheck test 1440 9=true := by decide +kernel
theorem b1440 : (i : ℕ) → (1440 ≤ i) → (i < 1449) → test i=true := batchCheck_ok _ _ _ c1440
end FiroozCount.CensusAnchorFrom8192To12288
