import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c16384 : batchCheck test 16384 32=true := by decide +kernel
theorem b16384 : (i : ℕ) → (16384 ≤ i) → (i < 16416) → test i=true := batchCheck_ok _ _ _ c16384
theorem c16416 : batchCheck test 16416 32=true := by decide +kernel
theorem b16416 : (i : ℕ) → (16416 ≤ i) → (i < 16448) → test i=true := batchCheck_ok _ _ _ c16416
theorem c16448 : batchCheck test 16448 32=true := by decide +kernel
theorem b16448 : (i : ℕ) → (16448 ≤ i) → (i < 16480) → test i=true := batchCheck_ok _ _ _ c16448
theorem c16480 : batchCheck test 16480 32=true := by decide +kernel
theorem b16480 : (i : ℕ) → (16480 ≤ i) → (i < 16512) → test i=true := batchCheck_ok _ _ _ c16480
theorem c16512 : batchCheck test 16512 32=true := by decide +kernel
theorem b16512 : (i : ℕ) → (16512 ≤ i) → (i < 16544) → test i=true := batchCheck_ok _ _ _ c16512
theorem c16544 : batchCheck test 16544 32=true := by decide +kernel
theorem b16544 : (i : ℕ) → (16544 ≤ i) → (i < 16576) → test i=true := batchCheck_ok _ _ _ c16544
theorem c16576 : batchCheck test 16576 32=true := by decide +kernel
theorem b16576 : (i : ℕ) → (16576 ≤ i) → (i < 16608) → test i=true := batchCheck_ok _ _ _ c16576
theorem c16608 : batchCheck test 16608 32=true := by decide +kernel
theorem b16608 : (i : ℕ) → (16608 ≤ i) → (i < 16640) → test i=true := batchCheck_ok _ _ _ c16608
end FiroozCount.HighLossRanks15
