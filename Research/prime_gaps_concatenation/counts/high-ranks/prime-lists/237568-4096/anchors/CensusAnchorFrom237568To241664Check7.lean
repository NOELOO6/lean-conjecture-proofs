import CensusAnchorFrom237568To241664Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom237568To241664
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
theorem c1952 : batchCheck test 1952 32=true := by decide +kernel
theorem b1952 : (i : ℕ) → (1952 ≤ i) → (i < 1984) → test i=true := batchCheck_ok _ _ _ c1952
theorem c1984 : batchCheck test 1984 32=true := by decide +kernel
theorem b1984 : (i : ℕ) → (1984 ≤ i) → (i < 2016) → test i=true := batchCheck_ok _ _ _ c1984
theorem c2016 : batchCheck test 2016 32=true := by decide +kernel
theorem b2016 : (i : ℕ) → (2016 ≤ i) → (i < 2048) → test i=true := batchCheck_ok _ _ _ c2016
end FiroozCount.CensusAnchorFrom237568To241664
