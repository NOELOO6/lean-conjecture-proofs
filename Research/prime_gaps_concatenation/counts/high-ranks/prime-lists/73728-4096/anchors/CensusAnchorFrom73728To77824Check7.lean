import CensusAnchorFrom73728To77824Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom73728To77824
theorem c1792 : batchCheck test 1792 32=true := by decide +kernel
theorem b1792 : (i : ℕ) → (1792 ≤ i) → (i < 1824) → test i=true := batchCheck_ok _ _ _ c1792
theorem c1824 : batchCheck test 1824 32=true := by decide +kernel
theorem b1824 : (i : ℕ) → (1824 ≤ i) → (i < 1856) → test i=true := batchCheck_ok _ _ _ c1824
theorem c1856 : batchCheck test 1856 32=true := by decide +kernel
theorem b1856 : (i : ℕ) → (1856 ≤ i) → (i < 1888) → test i=true := batchCheck_ok _ _ _ c1856
theorem c1888 : batchCheck test 1888 10=true := by decide +kernel
theorem b1888 : (i : ℕ) → (1888 ≤ i) → (i < 1898) → test i=true := batchCheck_ok _ _ _ c1888
end FiroozCount.CensusAnchorFrom73728To77824
