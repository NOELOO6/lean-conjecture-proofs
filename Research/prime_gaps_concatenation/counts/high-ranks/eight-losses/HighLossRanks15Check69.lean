import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c17664 : batchCheck test 17664 32=true := by decide +kernel
theorem b17664 : (i : ℕ) → (17664 ≤ i) → (i < 17696) → test i=true := batchCheck_ok _ _ _ c17664
theorem c17696 : batchCheck test 17696 32=true := by decide +kernel
theorem b17696 : (i : ℕ) → (17696 ≤ i) → (i < 17728) → test i=true := batchCheck_ok _ _ _ c17696
theorem c17728 : batchCheck test 17728 32=true := by decide +kernel
theorem b17728 : (i : ℕ) → (17728 ≤ i) → (i < 17760) → test i=true := batchCheck_ok _ _ _ c17728
theorem c17760 : batchCheck test 17760 32=true := by decide +kernel
theorem b17760 : (i : ℕ) → (17760 ≤ i) → (i < 17792) → test i=true := batchCheck_ok _ _ _ c17760
theorem c17792 : batchCheck test 17792 32=true := by decide +kernel
theorem b17792 : (i : ℕ) → (17792 ≤ i) → (i < 17824) → test i=true := batchCheck_ok _ _ _ c17792
theorem c17824 : batchCheck test 17824 32=true := by decide +kernel
theorem b17824 : (i : ℕ) → (17824 ≤ i) → (i < 17856) → test i=true := batchCheck_ok _ _ _ c17824
theorem c17856 : batchCheck test 17856 32=true := by decide +kernel
theorem b17856 : (i : ℕ) → (17856 ≤ i) → (i < 17888) → test i=true := batchCheck_ok _ _ _ c17856
theorem c17888 : batchCheck test 17888 32=true := by decide +kernel
theorem b17888 : (i : ℕ) → (17888 ≤ i) → (i < 17920) → test i=true := batchCheck_ok _ _ _ c17888
end FiroozCount.HighLossRanks15
