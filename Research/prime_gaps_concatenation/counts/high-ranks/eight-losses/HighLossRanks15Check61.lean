import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c15616 : batchCheck test 15616 32=true := by decide +kernel
theorem b15616 : (i : ℕ) → (15616 ≤ i) → (i < 15648) → test i=true := batchCheck_ok _ _ _ c15616
theorem c15648 : batchCheck test 15648 32=true := by decide +kernel
theorem b15648 : (i : ℕ) → (15648 ≤ i) → (i < 15680) → test i=true := batchCheck_ok _ _ _ c15648
theorem c15680 : batchCheck test 15680 32=true := by decide +kernel
theorem b15680 : (i : ℕ) → (15680 ≤ i) → (i < 15712) → test i=true := batchCheck_ok _ _ _ c15680
theorem c15712 : batchCheck test 15712 32=true := by decide +kernel
theorem b15712 : (i : ℕ) → (15712 ≤ i) → (i < 15744) → test i=true := batchCheck_ok _ _ _ c15712
theorem c15744 : batchCheck test 15744 32=true := by decide +kernel
theorem b15744 : (i : ℕ) → (15744 ≤ i) → (i < 15776) → test i=true := batchCheck_ok _ _ _ c15744
theorem c15776 : batchCheck test 15776 32=true := by decide +kernel
theorem b15776 : (i : ℕ) → (15776 ≤ i) → (i < 15808) → test i=true := batchCheck_ok _ _ _ c15776
theorem c15808 : batchCheck test 15808 32=true := by decide +kernel
theorem b15808 : (i : ℕ) → (15808 ≤ i) → (i < 15840) → test i=true := batchCheck_ok _ _ _ c15808
theorem c15840 : batchCheck test 15840 32=true := by decide +kernel
theorem b15840 : (i : ℕ) → (15840 ≤ i) → (i < 15872) → test i=true := batchCheck_ok _ _ _ c15840
end FiroozCount.HighLossRanks15
