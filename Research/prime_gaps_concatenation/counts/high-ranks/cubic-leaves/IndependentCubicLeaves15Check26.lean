import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c6656 : batchCheck test 6656 32=true := by decide +kernel
theorem b6656 : (i : ℕ) → (6656 ≤ i) → (i < 6688) → test i=true := batchCheck_ok _ _ _ c6656
theorem c6688 : batchCheck test 6688 32=true := by decide +kernel
theorem b6688 : (i : ℕ) → (6688 ≤ i) → (i < 6720) → test i=true := batchCheck_ok _ _ _ c6688
theorem c6720 : batchCheck test 6720 32=true := by decide +kernel
theorem b6720 : (i : ℕ) → (6720 ≤ i) → (i < 6752) → test i=true := batchCheck_ok _ _ _ c6720
theorem c6752 : batchCheck test 6752 32=true := by decide +kernel
theorem b6752 : (i : ℕ) → (6752 ≤ i) → (i < 6784) → test i=true := batchCheck_ok _ _ _ c6752
theorem c6784 : batchCheck test 6784 32=true := by decide +kernel
theorem b6784 : (i : ℕ) → (6784 ≤ i) → (i < 6816) → test i=true := batchCheck_ok _ _ _ c6784
theorem c6816 : batchCheck test 6816 32=true := by decide +kernel
theorem b6816 : (i : ℕ) → (6816 ≤ i) → (i < 6848) → test i=true := batchCheck_ok _ _ _ c6816
theorem c6848 : batchCheck test 6848 32=true := by decide +kernel
theorem b6848 : (i : ℕ) → (6848 ≤ i) → (i < 6880) → test i=true := batchCheck_ok _ _ _ c6848
theorem c6880 : batchCheck test 6880 32=true := by decide +kernel
theorem b6880 : (i : ℕ) → (6880 ≤ i) → (i < 6912) → test i=true := batchCheck_ok _ _ _ c6880
end FiroozCount.IndependentCubicLeaves15
