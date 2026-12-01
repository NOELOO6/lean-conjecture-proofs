import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c14848 : batchCheck test 14848 32=true := by decide +kernel
theorem b14848 : (i : ℕ) → (14848 ≤ i) → (i < 14880) → test i=true := batchCheck_ok _ _ _ c14848
theorem c14880 : batchCheck test 14880 32=true := by decide +kernel
theorem b14880 : (i : ℕ) → (14880 ≤ i) → (i < 14912) → test i=true := batchCheck_ok _ _ _ c14880
theorem c14912 : batchCheck test 14912 32=true := by decide +kernel
theorem b14912 : (i : ℕ) → (14912 ≤ i) → (i < 14944) → test i=true := batchCheck_ok _ _ _ c14912
theorem c14944 : batchCheck test 14944 32=true := by decide +kernel
theorem b14944 : (i : ℕ) → (14944 ≤ i) → (i < 14976) → test i=true := batchCheck_ok _ _ _ c14944
theorem c14976 : batchCheck test 14976 32=true := by decide +kernel
theorem b14976 : (i : ℕ) → (14976 ≤ i) → (i < 15008) → test i=true := batchCheck_ok _ _ _ c14976
theorem c15008 : batchCheck test 15008 32=true := by decide +kernel
theorem b15008 : (i : ℕ) → (15008 ≤ i) → (i < 15040) → test i=true := batchCheck_ok _ _ _ c15008
theorem c15040 : batchCheck test 15040 32=true := by decide +kernel
theorem b15040 : (i : ℕ) → (15040 ≤ i) → (i < 15072) → test i=true := batchCheck_ok _ _ _ c15040
theorem c15072 : batchCheck test 15072 32=true := by decide +kernel
theorem b15072 : (i : ℕ) → (15072 ≤ i) → (i < 15104) → test i=true := batchCheck_ok _ _ _ c15072
end FiroozCount.HighLossRanks15
