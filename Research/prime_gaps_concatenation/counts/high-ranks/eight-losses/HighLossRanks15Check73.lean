import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c18688 : batchCheck test 18688 32=true := by decide +kernel
theorem b18688 : (i : ℕ) → (18688 ≤ i) → (i < 18720) → test i=true := batchCheck_ok _ _ _ c18688
theorem c18720 : batchCheck test 18720 32=true := by decide +kernel
theorem b18720 : (i : ℕ) → (18720 ≤ i) → (i < 18752) → test i=true := batchCheck_ok _ _ _ c18720
theorem c18752 : batchCheck test 18752 32=true := by decide +kernel
theorem b18752 : (i : ℕ) → (18752 ≤ i) → (i < 18784) → test i=true := batchCheck_ok _ _ _ c18752
theorem c18784 : batchCheck test 18784 32=true := by decide +kernel
theorem b18784 : (i : ℕ) → (18784 ≤ i) → (i < 18816) → test i=true := batchCheck_ok _ _ _ c18784
theorem c18816 : batchCheck test 18816 32=true := by decide +kernel
theorem b18816 : (i : ℕ) → (18816 ≤ i) → (i < 18848) → test i=true := batchCheck_ok _ _ _ c18816
theorem c18848 : batchCheck test 18848 32=true := by decide +kernel
theorem b18848 : (i : ℕ) → (18848 ≤ i) → (i < 18880) → test i=true := batchCheck_ok _ _ _ c18848
theorem c18880 : batchCheck test 18880 32=true := by decide +kernel
theorem b18880 : (i : ℕ) → (18880 ≤ i) → (i < 18912) → test i=true := batchCheck_ok _ _ _ c18880
theorem c18912 : batchCheck test 18912 32=true := by decide +kernel
theorem b18912 : (i : ℕ) → (18912 ≤ i) → (i < 18944) → test i=true := batchCheck_ok _ _ _ c18912
end FiroozCount.HighLossRanks15
