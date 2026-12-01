import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c9728 : batchCheck test 9728 32=true := by decide +kernel
theorem b9728 : (i : ℕ) → (9728 ≤ i) → (i < 9760) → test i=true := batchCheck_ok _ _ _ c9728
theorem c9760 : batchCheck test 9760 32=true := by decide +kernel
theorem b9760 : (i : ℕ) → (9760 ≤ i) → (i < 9792) → test i=true := batchCheck_ok _ _ _ c9760
theorem c9792 : batchCheck test 9792 32=true := by decide +kernel
theorem b9792 : (i : ℕ) → (9792 ≤ i) → (i < 9824) → test i=true := batchCheck_ok _ _ _ c9792
theorem c9824 : batchCheck test 9824 32=true := by decide +kernel
theorem b9824 : (i : ℕ) → (9824 ≤ i) → (i < 9856) → test i=true := batchCheck_ok _ _ _ c9824
theorem c9856 : batchCheck test 9856 32=true := by decide +kernel
theorem b9856 : (i : ℕ) → (9856 ≤ i) → (i < 9888) → test i=true := batchCheck_ok _ _ _ c9856
theorem c9888 : batchCheck test 9888 32=true := by decide +kernel
theorem b9888 : (i : ℕ) → (9888 ≤ i) → (i < 9920) → test i=true := batchCheck_ok _ _ _ c9888
theorem c9920 : batchCheck test 9920 32=true := by decide +kernel
theorem b9920 : (i : ℕ) → (9920 ≤ i) → (i < 9952) → test i=true := batchCheck_ok _ _ _ c9920
theorem c9952 : batchCheck test 9952 32=true := by decide +kernel
theorem b9952 : (i : ℕ) → (9952 ≤ i) → (i < 9984) → test i=true := batchCheck_ok _ _ _ c9952
end FiroozCount.PrimeCensusAnchors15
