import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c7680 : batchCheck test 7680 32=true := by decide +kernel
theorem b7680 : (i : ℕ) → (7680 ≤ i) → (i < 7712) → test i=true := batchCheck_ok _ _ _ c7680
theorem c7712 : batchCheck test 7712 32=true := by decide +kernel
theorem b7712 : (i : ℕ) → (7712 ≤ i) → (i < 7744) → test i=true := batchCheck_ok _ _ _ c7712
theorem c7744 : batchCheck test 7744 32=true := by decide +kernel
theorem b7744 : (i : ℕ) → (7744 ≤ i) → (i < 7776) → test i=true := batchCheck_ok _ _ _ c7744
theorem c7776 : batchCheck test 7776 32=true := by decide +kernel
theorem b7776 : (i : ℕ) → (7776 ≤ i) → (i < 7808) → test i=true := batchCheck_ok _ _ _ c7776
theorem c7808 : batchCheck test 7808 28=true := by decide +kernel
theorem b7808 : (i : ℕ) → (7808 ≤ i) → (i < 7836) → test i=true := batchCheck_ok _ _ _ c7808
end FiroozCount.IndependentCubicLeaves15
