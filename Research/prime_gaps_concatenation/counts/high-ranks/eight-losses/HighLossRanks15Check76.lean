import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c19456 : batchCheck test 19456 32=true := by decide +kernel
theorem b19456 : (i : ℕ) → (19456 ≤ i) → (i < 19488) → test i=true := batchCheck_ok _ _ _ c19456
theorem c19488 : batchCheck test 19488 32=true := by decide +kernel
theorem b19488 : (i : ℕ) → (19488 ≤ i) → (i < 19520) → test i=true := batchCheck_ok _ _ _ c19488
theorem c19520 : batchCheck test 19520 32=true := by decide +kernel
theorem b19520 : (i : ℕ) → (19520 ≤ i) → (i < 19552) → test i=true := batchCheck_ok _ _ _ c19520
theorem c19552 : batchCheck test 19552 32=true := by decide +kernel
theorem b19552 : (i : ℕ) → (19552 ≤ i) → (i < 19584) → test i=true := batchCheck_ok _ _ _ c19552
theorem c19584 : batchCheck test 19584 32=true := by decide +kernel
theorem b19584 : (i : ℕ) → (19584 ≤ i) → (i < 19616) → test i=true := batchCheck_ok _ _ _ c19584
theorem c19616 : batchCheck test 19616 32=true := by decide +kernel
theorem b19616 : (i : ℕ) → (19616 ≤ i) → (i < 19648) → test i=true := batchCheck_ok _ _ _ c19616
theorem c19648 : batchCheck test 19648 32=true := by decide +kernel
theorem b19648 : (i : ℕ) → (19648 ≤ i) → (i < 19680) → test i=true := batchCheck_ok _ _ _ c19648
theorem c19680 : batchCheck test 19680 32=true := by decide +kernel
theorem b19680 : (i : ℕ) → (19680 ≤ i) → (i < 19712) → test i=true := batchCheck_ok _ _ _ c19680
end FiroozCount.HighLossRanks15
