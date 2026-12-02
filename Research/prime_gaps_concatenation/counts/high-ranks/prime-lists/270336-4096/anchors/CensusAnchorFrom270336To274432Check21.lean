import CensusAnchorFrom270336To274432Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom270336To274432
theorem c5376 : batchCheck test 5376 32=true := by decide +kernel
theorem b5376 : (i : ℕ) → (5376 ≤ i) → (i < 5408) → test i=true := batchCheck_ok _ _ _ c5376
theorem c5408 : batchCheck test 5408 32=true := by decide +kernel
theorem b5408 : (i : ℕ) → (5408 ≤ i) → (i < 5440) → test i=true := batchCheck_ok _ _ _ c5408
theorem c5440 : batchCheck test 5440 32=true := by decide +kernel
theorem b5440 : (i : ℕ) → (5440 ≤ i) → (i < 5472) → test i=true := batchCheck_ok _ _ _ c5440
theorem c5472 : batchCheck test 5472 32=true := by decide +kernel
theorem b5472 : (i : ℕ) → (5472 ≤ i) → (i < 5504) → test i=true := batchCheck_ok _ _ _ c5472
theorem c5504 : batchCheck test 5504 32=true := by decide +kernel
theorem b5504 : (i : ℕ) → (5504 ≤ i) → (i < 5536) → test i=true := batchCheck_ok _ _ _ c5504
theorem c5536 : batchCheck test 5536 5=true := by decide +kernel
theorem b5536 : (i : ℕ) → (5536 ≤ i) → (i < 5541) → test i=true := batchCheck_ok _ _ _ c5536
end FiroozCount.CensusAnchorFrom270336To274432
