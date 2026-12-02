import CensusAnchorFrom69632To73728Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom69632To73728
theorem c1792 : batchCheck test 1792 32=true := by decide +kernel
theorem b1792 : (i : ℕ) → (1792 ≤ i) → (i < 1824) → test i=true := batchCheck_ok _ _ _ c1792
theorem c1824 : batchCheck test 1824 32=true := by decide +kernel
theorem b1824 : (i : ℕ) → (1824 ≤ i) → (i < 1856) → test i=true := batchCheck_ok _ _ _ c1824
theorem c1856 : batchCheck test 1856 11=true := by decide +kernel
theorem b1856 : (i : ℕ) → (1856 ≤ i) → (i < 1867) → test i=true := batchCheck_ok _ _ _ c1856
end FiroozCount.CensusAnchorFrom69632To73728
