import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c23552 : batchCheck test 23552 32=true := by decide +kernel
theorem b23552 : (i : ℕ) → (23552 ≤ i) → (i < 23584) → test i=true := batchCheck_ok _ _ _ c23552
theorem c23584 : batchCheck test 23584 32=true := by decide +kernel
theorem b23584 : (i : ℕ) → (23584 ≤ i) → (i < 23616) → test i=true := batchCheck_ok _ _ _ c23584
theorem c23616 : batchCheck test 23616 24=true := by decide +kernel
theorem b23616 : (i : ℕ) → (23616 ≤ i) → (i < 23640) → test i=true := batchCheck_ok _ _ _ c23616
end FiroozCount.HighLossRanks15
