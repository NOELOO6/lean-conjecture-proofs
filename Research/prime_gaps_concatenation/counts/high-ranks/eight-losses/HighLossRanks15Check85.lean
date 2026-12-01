import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c21760 : batchCheck test 21760 32=true := by decide +kernel
theorem b21760 : (i : ℕ) → (21760 ≤ i) → (i < 21792) → test i=true := batchCheck_ok _ _ _ c21760
theorem c21792 : batchCheck test 21792 32=true := by decide +kernel
theorem b21792 : (i : ℕ) → (21792 ≤ i) → (i < 21824) → test i=true := batchCheck_ok _ _ _ c21792
theorem c21824 : batchCheck test 21824 32=true := by decide +kernel
theorem b21824 : (i : ℕ) → (21824 ≤ i) → (i < 21856) → test i=true := batchCheck_ok _ _ _ c21824
theorem c21856 : batchCheck test 21856 32=true := by decide +kernel
theorem b21856 : (i : ℕ) → (21856 ≤ i) → (i < 21888) → test i=true := batchCheck_ok _ _ _ c21856
theorem c21888 : batchCheck test 21888 32=true := by decide +kernel
theorem b21888 : (i : ℕ) → (21888 ≤ i) → (i < 21920) → test i=true := batchCheck_ok _ _ _ c21888
theorem c21920 : batchCheck test 21920 32=true := by decide +kernel
theorem b21920 : (i : ℕ) → (21920 ≤ i) → (i < 21952) → test i=true := batchCheck_ok _ _ _ c21920
theorem c21952 : batchCheck test 21952 32=true := by decide +kernel
theorem b21952 : (i : ℕ) → (21952 ≤ i) → (i < 21984) → test i=true := batchCheck_ok _ _ _ c21952
theorem c21984 : batchCheck test 21984 32=true := by decide +kernel
theorem b21984 : (i : ℕ) → (21984 ≤ i) → (i < 22016) → test i=true := batchCheck_ok _ _ _ c21984
end FiroozCount.HighLossRanks15
