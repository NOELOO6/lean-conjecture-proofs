import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c16896 : batchCheck test 16896 32=true := by decide +kernel
theorem b16896 : (i : ℕ) → (16896 ≤ i) → (i < 16928) → test i=true := batchCheck_ok _ _ _ c16896
theorem c16928 : batchCheck test 16928 32=true := by decide +kernel
theorem b16928 : (i : ℕ) → (16928 ≤ i) → (i < 16960) → test i=true := batchCheck_ok _ _ _ c16928
theorem c16960 : batchCheck test 16960 32=true := by decide +kernel
theorem b16960 : (i : ℕ) → (16960 ≤ i) → (i < 16992) → test i=true := batchCheck_ok _ _ _ c16960
theorem c16992 : batchCheck test 16992 32=true := by decide +kernel
theorem b16992 : (i : ℕ) → (16992 ≤ i) → (i < 17024) → test i=true := batchCheck_ok _ _ _ c16992
theorem c17024 : batchCheck test 17024 32=true := by decide +kernel
theorem b17024 : (i : ℕ) → (17024 ≤ i) → (i < 17056) → test i=true := batchCheck_ok _ _ _ c17024
theorem c17056 : batchCheck test 17056 32=true := by decide +kernel
theorem b17056 : (i : ℕ) → (17056 ≤ i) → (i < 17088) → test i=true := batchCheck_ok _ _ _ c17056
theorem c17088 : batchCheck test 17088 32=true := by decide +kernel
theorem b17088 : (i : ℕ) → (17088 ≤ i) → (i < 17120) → test i=true := batchCheck_ok _ _ _ c17088
theorem c17120 : batchCheck test 17120 32=true := by decide +kernel
theorem b17120 : (i : ℕ) → (17120 ≤ i) → (i < 17152) → test i=true := batchCheck_ok _ _ _ c17120
end FiroozCount.HighLossRanks15
