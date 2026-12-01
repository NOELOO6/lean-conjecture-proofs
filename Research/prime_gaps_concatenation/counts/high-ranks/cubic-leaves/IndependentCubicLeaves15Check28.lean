import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c7168 : batchCheck test 7168 32=true := by decide +kernel
theorem b7168 : (i : ℕ) → (7168 ≤ i) → (i < 7200) → test i=true := batchCheck_ok _ _ _ c7168
theorem c7200 : batchCheck test 7200 32=true := by decide +kernel
theorem b7200 : (i : ℕ) → (7200 ≤ i) → (i < 7232) → test i=true := batchCheck_ok _ _ _ c7200
theorem c7232 : batchCheck test 7232 32=true := by decide +kernel
theorem b7232 : (i : ℕ) → (7232 ≤ i) → (i < 7264) → test i=true := batchCheck_ok _ _ _ c7232
theorem c7264 : batchCheck test 7264 32=true := by decide +kernel
theorem b7264 : (i : ℕ) → (7264 ≤ i) → (i < 7296) → test i=true := batchCheck_ok _ _ _ c7264
theorem c7296 : batchCheck test 7296 32=true := by decide +kernel
theorem b7296 : (i : ℕ) → (7296 ≤ i) → (i < 7328) → test i=true := batchCheck_ok _ _ _ c7296
theorem c7328 : batchCheck test 7328 32=true := by decide +kernel
theorem b7328 : (i : ℕ) → (7328 ≤ i) → (i < 7360) → test i=true := batchCheck_ok _ _ _ c7328
theorem c7360 : batchCheck test 7360 32=true := by decide +kernel
theorem b7360 : (i : ℕ) → (7360 ≤ i) → (i < 7392) → test i=true := batchCheck_ok _ _ _ c7360
theorem c7392 : batchCheck test 7392 32=true := by decide +kernel
theorem b7392 : (i : ℕ) → (7392 ≤ i) → (i < 7424) → test i=true := batchCheck_ok _ _ _ c7392
end FiroozCount.IndependentCubicLeaves15
