import CensusAnchorFrom200704To204800Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom200704To204800
theorem c3584 : batchCheck test 3584 32=true := by decide +kernel
theorem b3584 : (i : ℕ) → (3584 ≤ i) → (i < 3616) → test i=true := batchCheck_ok _ _ _ c3584
theorem c3616 : batchCheck test 3616 32=true := by decide +kernel
theorem b3616 : (i : ℕ) → (3616 ≤ i) → (i < 3648) → test i=true := batchCheck_ok _ _ _ c3616
theorem c3648 : batchCheck test 3648 32=true := by decide +kernel
theorem b3648 : (i : ℕ) → (3648 ≤ i) → (i < 3680) → test i=true := batchCheck_ok _ _ _ c3648
theorem c3680 : batchCheck test 3680 32=true := by decide +kernel
theorem b3680 : (i : ℕ) → (3680 ≤ i) → (i < 3712) → test i=true := batchCheck_ok _ _ _ c3680
theorem c3712 : batchCheck test 3712 4=true := by decide +kernel
theorem b3712 : (i : ℕ) → (3712 ≤ i) → (i < 3716) → test i=true := batchCheck_ok _ _ _ c3712
end FiroozCount.CensusAnchorFrom200704To204800
