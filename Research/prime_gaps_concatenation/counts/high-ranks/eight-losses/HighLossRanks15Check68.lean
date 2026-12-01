import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c17408 : batchCheck test 17408 32=true := by decide +kernel
theorem b17408 : (i : ℕ) → (17408 ≤ i) → (i < 17440) → test i=true := batchCheck_ok _ _ _ c17408
theorem c17440 : batchCheck test 17440 32=true := by decide +kernel
theorem b17440 : (i : ℕ) → (17440 ≤ i) → (i < 17472) → test i=true := batchCheck_ok _ _ _ c17440
theorem c17472 : batchCheck test 17472 32=true := by decide +kernel
theorem b17472 : (i : ℕ) → (17472 ≤ i) → (i < 17504) → test i=true := batchCheck_ok _ _ _ c17472
theorem c17504 : batchCheck test 17504 32=true := by decide +kernel
theorem b17504 : (i : ℕ) → (17504 ≤ i) → (i < 17536) → test i=true := batchCheck_ok _ _ _ c17504
theorem c17536 : batchCheck test 17536 32=true := by decide +kernel
theorem b17536 : (i : ℕ) → (17536 ≤ i) → (i < 17568) → test i=true := batchCheck_ok _ _ _ c17536
theorem c17568 : batchCheck test 17568 32=true := by decide +kernel
theorem b17568 : (i : ℕ) → (17568 ≤ i) → (i < 17600) → test i=true := batchCheck_ok _ _ _ c17568
theorem c17600 : batchCheck test 17600 32=true := by decide +kernel
theorem b17600 : (i : ℕ) → (17600 ≤ i) → (i < 17632) → test i=true := batchCheck_ok _ _ _ c17600
theorem c17632 : batchCheck test 17632 32=true := by decide +kernel
theorem b17632 : (i : ℕ) → (17632 ≤ i) → (i < 17664) → test i=true := batchCheck_ok _ _ _ c17632
end FiroozCount.HighLossRanks15
