import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c5888 : batchCheck test 5888 32=true := by decide +kernel
theorem b5888 : (i : ℕ) → (5888 ≤ i) → (i < 5920) → test i=true := batchCheck_ok _ _ _ c5888
theorem c5920 : batchCheck test 5920 32=true := by decide +kernel
theorem b5920 : (i : ℕ) → (5920 ≤ i) → (i < 5952) → test i=true := batchCheck_ok _ _ _ c5920
theorem c5952 : batchCheck test 5952 32=true := by decide +kernel
theorem b5952 : (i : ℕ) → (5952 ≤ i) → (i < 5984) → test i=true := batchCheck_ok _ _ _ c5952
theorem c5984 : batchCheck test 5984 32=true := by decide +kernel
theorem b5984 : (i : ℕ) → (5984 ≤ i) → (i < 6016) → test i=true := batchCheck_ok _ _ _ c5984
theorem c6016 : batchCheck test 6016 32=true := by decide +kernel
theorem b6016 : (i : ℕ) → (6016 ≤ i) → (i < 6048) → test i=true := batchCheck_ok _ _ _ c6016
theorem c6048 : batchCheck test 6048 32=true := by decide +kernel
theorem b6048 : (i : ℕ) → (6048 ≤ i) → (i < 6080) → test i=true := batchCheck_ok _ _ _ c6048
theorem c6080 : batchCheck test 6080 32=true := by decide +kernel
theorem b6080 : (i : ℕ) → (6080 ≤ i) → (i < 6112) → test i=true := batchCheck_ok _ _ _ c6080
theorem c6112 : batchCheck test 6112 32=true := by decide +kernel
theorem b6112 : (i : ℕ) → (6112 ≤ i) → (i < 6144) → test i=true := batchCheck_ok _ _ _ c6112
end FiroozCount.IndependentCubicLeaves15
