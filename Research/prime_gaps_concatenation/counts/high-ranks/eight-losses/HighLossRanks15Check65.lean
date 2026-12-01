import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c16640 : batchCheck test 16640 32=true := by decide +kernel
theorem b16640 : (i : ℕ) → (16640 ≤ i) → (i < 16672) → test i=true := batchCheck_ok _ _ _ c16640
theorem c16672 : batchCheck test 16672 32=true := by decide +kernel
theorem b16672 : (i : ℕ) → (16672 ≤ i) → (i < 16704) → test i=true := batchCheck_ok _ _ _ c16672
theorem c16704 : batchCheck test 16704 32=true := by decide +kernel
theorem b16704 : (i : ℕ) → (16704 ≤ i) → (i < 16736) → test i=true := batchCheck_ok _ _ _ c16704
theorem c16736 : batchCheck test 16736 32=true := by decide +kernel
theorem b16736 : (i : ℕ) → (16736 ≤ i) → (i < 16768) → test i=true := batchCheck_ok _ _ _ c16736
theorem c16768 : batchCheck test 16768 32=true := by decide +kernel
theorem b16768 : (i : ℕ) → (16768 ≤ i) → (i < 16800) → test i=true := batchCheck_ok _ _ _ c16768
theorem c16800 : batchCheck test 16800 32=true := by decide +kernel
theorem b16800 : (i : ℕ) → (16800 ≤ i) → (i < 16832) → test i=true := batchCheck_ok _ _ _ c16800
theorem c16832 : batchCheck test 16832 32=true := by decide +kernel
theorem b16832 : (i : ℕ) → (16832 ≤ i) → (i < 16864) → test i=true := batchCheck_ok _ _ _ c16832
theorem c16864 : batchCheck test 16864 32=true := by decide +kernel
theorem b16864 : (i : ℕ) → (16864 ≤ i) → (i < 16896) → test i=true := batchCheck_ok _ _ _ c16864
end FiroozCount.HighLossRanks15
