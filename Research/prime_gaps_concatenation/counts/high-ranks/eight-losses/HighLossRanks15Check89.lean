import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c22784 : batchCheck test 22784 32=true := by decide +kernel
theorem b22784 : (i : ℕ) → (22784 ≤ i) → (i < 22816) → test i=true := batchCheck_ok _ _ _ c22784
theorem c22816 : batchCheck test 22816 32=true := by decide +kernel
theorem b22816 : (i : ℕ) → (22816 ≤ i) → (i < 22848) → test i=true := batchCheck_ok _ _ _ c22816
theorem c22848 : batchCheck test 22848 32=true := by decide +kernel
theorem b22848 : (i : ℕ) → (22848 ≤ i) → (i < 22880) → test i=true := batchCheck_ok _ _ _ c22848
theorem c22880 : batchCheck test 22880 32=true := by decide +kernel
theorem b22880 : (i : ℕ) → (22880 ≤ i) → (i < 22912) → test i=true := batchCheck_ok _ _ _ c22880
theorem c22912 : batchCheck test 22912 32=true := by decide +kernel
theorem b22912 : (i : ℕ) → (22912 ≤ i) → (i < 22944) → test i=true := batchCheck_ok _ _ _ c22912
theorem c22944 : batchCheck test 22944 32=true := by decide +kernel
theorem b22944 : (i : ℕ) → (22944 ≤ i) → (i < 22976) → test i=true := batchCheck_ok _ _ _ c22944
theorem c22976 : batchCheck test 22976 32=true := by decide +kernel
theorem b22976 : (i : ℕ) → (22976 ≤ i) → (i < 23008) → test i=true := batchCheck_ok _ _ _ c22976
theorem c23008 : batchCheck test 23008 32=true := by decide +kernel
theorem b23008 : (i : ℕ) → (23008 ≤ i) → (i < 23040) → test i=true := batchCheck_ok _ _ _ c23008
end FiroozCount.HighLossRanks15
