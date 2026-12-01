import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c20736 : batchCheck test 20736 32=true := by decide +kernel
theorem b20736 : (i : ℕ) → (20736 ≤ i) → (i < 20768) → test i=true := batchCheck_ok _ _ _ c20736
theorem c20768 : batchCheck test 20768 32=true := by decide +kernel
theorem b20768 : (i : ℕ) → (20768 ≤ i) → (i < 20800) → test i=true := batchCheck_ok _ _ _ c20768
theorem c20800 : batchCheck test 20800 32=true := by decide +kernel
theorem b20800 : (i : ℕ) → (20800 ≤ i) → (i < 20832) → test i=true := batchCheck_ok _ _ _ c20800
theorem c20832 : batchCheck test 20832 32=true := by decide +kernel
theorem b20832 : (i : ℕ) → (20832 ≤ i) → (i < 20864) → test i=true := batchCheck_ok _ _ _ c20832
theorem c20864 : batchCheck test 20864 32=true := by decide +kernel
theorem b20864 : (i : ℕ) → (20864 ≤ i) → (i < 20896) → test i=true := batchCheck_ok _ _ _ c20864
theorem c20896 : batchCheck test 20896 32=true := by decide +kernel
theorem b20896 : (i : ℕ) → (20896 ≤ i) → (i < 20928) → test i=true := batchCheck_ok _ _ _ c20896
theorem c20928 : batchCheck test 20928 32=true := by decide +kernel
theorem b20928 : (i : ℕ) → (20928 ≤ i) → (i < 20960) → test i=true := batchCheck_ok _ _ _ c20928
theorem c20960 : batchCheck test 20960 32=true := by decide +kernel
theorem b20960 : (i : ℕ) → (20960 ≤ i) → (i < 20992) → test i=true := batchCheck_ok _ _ _ c20960
end FiroozCount.HighLossRanks15
