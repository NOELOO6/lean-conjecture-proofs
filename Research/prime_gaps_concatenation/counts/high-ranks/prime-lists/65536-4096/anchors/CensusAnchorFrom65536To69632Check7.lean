import CensusAnchorFrom65536To69632Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom65536To69632
theorem c1792 : batchCheck test 1792 32=true := by decide +kernel
theorem b1792 : (i : ℕ) → (1792 ≤ i) → (i < 1824) → test i=true := batchCheck_ok _ _ _ c1792
theorem c1824 : batchCheck test 1824 12=true := by decide +kernel
theorem b1824 : (i : ℕ) → (1824 ≤ i) → (i < 1836) → test i=true := batchCheck_ok _ _ _ c1824
end FiroozCount.CensusAnchorFrom65536To69632
