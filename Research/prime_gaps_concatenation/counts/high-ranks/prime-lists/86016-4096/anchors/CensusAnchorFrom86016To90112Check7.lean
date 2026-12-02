import CensusAnchorFrom86016To90112Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom86016To90112
theorem c1792 : batchCheck test 1792 32=true := by decide +kernel
theorem b1792 : (i : ℕ) → (1792 ≤ i) → (i < 1824) → test i=true := batchCheck_ok _ _ _ c1792
theorem c1824 : batchCheck test 1824 32=true := by decide +kernel
theorem b1824 : (i : ℕ) → (1824 ≤ i) → (i < 1856) → test i=true := batchCheck_ok _ _ _ c1824
theorem c1856 : batchCheck test 1856 32=true := by decide +kernel
theorem b1856 : (i : ℕ) → (1856 ≤ i) → (i < 1888) → test i=true := batchCheck_ok _ _ _ c1856
theorem c1888 : batchCheck test 1888 32=true := by decide +kernel
theorem b1888 : (i : ℕ) → (1888 ≤ i) → (i < 1920) → test i=true := batchCheck_ok _ _ _ c1888
theorem c1920 : batchCheck test 1920 32=true := by decide +kernel
theorem b1920 : (i : ℕ) → (1920 ≤ i) → (i < 1952) → test i=true := batchCheck_ok _ _ _ c1920
theorem c1952 : batchCheck test 1952 26=true := by decide +kernel
theorem b1952 : (i : ℕ) → (1952 ≤ i) → (i < 1978) → test i=true := batchCheck_ok _ _ _ c1952
end FiroozCount.CensusAnchorFrom86016To90112
