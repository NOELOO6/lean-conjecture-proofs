import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c7424 : batchCheck test 7424 32=true := by decide +kernel
theorem b7424 : (i : ℕ) → (7424 ≤ i) → (i < 7456) → test i=true := batchCheck_ok _ _ _ c7424
theorem c7456 : batchCheck test 7456 32=true := by decide +kernel
theorem b7456 : (i : ℕ) → (7456 ≤ i) → (i < 7488) → test i=true := batchCheck_ok _ _ _ c7456
theorem c7488 : batchCheck test 7488 32=true := by decide +kernel
theorem b7488 : (i : ℕ) → (7488 ≤ i) → (i < 7520) → test i=true := batchCheck_ok _ _ _ c7488
theorem c7520 : batchCheck test 7520 32=true := by decide +kernel
theorem b7520 : (i : ℕ) → (7520 ≤ i) → (i < 7552) → test i=true := batchCheck_ok _ _ _ c7520
theorem c7552 : batchCheck test 7552 32=true := by decide +kernel
theorem b7552 : (i : ℕ) → (7552 ≤ i) → (i < 7584) → test i=true := batchCheck_ok _ _ _ c7552
theorem c7584 : batchCheck test 7584 32=true := by decide +kernel
theorem b7584 : (i : ℕ) → (7584 ≤ i) → (i < 7616) → test i=true := batchCheck_ok _ _ _ c7584
theorem c7616 : batchCheck test 7616 32=true := by decide +kernel
theorem b7616 : (i : ℕ) → (7616 ≤ i) → (i < 7648) → test i=true := batchCheck_ok _ _ _ c7616
theorem c7648 : batchCheck test 7648 32=true := by decide +kernel
theorem b7648 : (i : ℕ) → (7648 ≤ i) → (i < 7680) → test i=true := batchCheck_ok _ _ _ c7648
end FiroozCount.IndependentCubicLeaves15
