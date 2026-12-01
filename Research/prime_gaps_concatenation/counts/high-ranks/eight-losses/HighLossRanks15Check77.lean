import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c19712 : batchCheck test 19712 32=true := by decide +kernel
theorem b19712 : (i : ℕ) → (19712 ≤ i) → (i < 19744) → test i=true := batchCheck_ok _ _ _ c19712
theorem c19744 : batchCheck test 19744 32=true := by decide +kernel
theorem b19744 : (i : ℕ) → (19744 ≤ i) → (i < 19776) → test i=true := batchCheck_ok _ _ _ c19744
theorem c19776 : batchCheck test 19776 32=true := by decide +kernel
theorem b19776 : (i : ℕ) → (19776 ≤ i) → (i < 19808) → test i=true := batchCheck_ok _ _ _ c19776
theorem c19808 : batchCheck test 19808 32=true := by decide +kernel
theorem b19808 : (i : ℕ) → (19808 ≤ i) → (i < 19840) → test i=true := batchCheck_ok _ _ _ c19808
theorem c19840 : batchCheck test 19840 32=true := by decide +kernel
theorem b19840 : (i : ℕ) → (19840 ≤ i) → (i < 19872) → test i=true := batchCheck_ok _ _ _ c19840
theorem c19872 : batchCheck test 19872 32=true := by decide +kernel
theorem b19872 : (i : ℕ) → (19872 ≤ i) → (i < 19904) → test i=true := batchCheck_ok _ _ _ c19872
theorem c19904 : batchCheck test 19904 32=true := by decide +kernel
theorem b19904 : (i : ℕ) → (19904 ≤ i) → (i < 19936) → test i=true := batchCheck_ok _ _ _ c19904
theorem c19936 : batchCheck test 19936 32=true := by decide +kernel
theorem b19936 : (i : ℕ) → (19936 ≤ i) → (i < 19968) → test i=true := batchCheck_ok _ _ _ c19936
end FiroozCount.HighLossRanks15
