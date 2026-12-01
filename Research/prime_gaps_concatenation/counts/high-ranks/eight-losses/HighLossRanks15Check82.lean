import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c20992 : batchCheck test 20992 32=true := by decide +kernel
theorem b20992 : (i : ℕ) → (20992 ≤ i) → (i < 21024) → test i=true := batchCheck_ok _ _ _ c20992
theorem c21024 : batchCheck test 21024 32=true := by decide +kernel
theorem b21024 : (i : ℕ) → (21024 ≤ i) → (i < 21056) → test i=true := batchCheck_ok _ _ _ c21024
theorem c21056 : batchCheck test 21056 32=true := by decide +kernel
theorem b21056 : (i : ℕ) → (21056 ≤ i) → (i < 21088) → test i=true := batchCheck_ok _ _ _ c21056
theorem c21088 : batchCheck test 21088 32=true := by decide +kernel
theorem b21088 : (i : ℕ) → (21088 ≤ i) → (i < 21120) → test i=true := batchCheck_ok _ _ _ c21088
theorem c21120 : batchCheck test 21120 32=true := by decide +kernel
theorem b21120 : (i : ℕ) → (21120 ≤ i) → (i < 21152) → test i=true := batchCheck_ok _ _ _ c21120
theorem c21152 : batchCheck test 21152 32=true := by decide +kernel
theorem b21152 : (i : ℕ) → (21152 ≤ i) → (i < 21184) → test i=true := batchCheck_ok _ _ _ c21152
theorem c21184 : batchCheck test 21184 32=true := by decide +kernel
theorem b21184 : (i : ℕ) → (21184 ≤ i) → (i < 21216) → test i=true := batchCheck_ok _ _ _ c21184
theorem c21216 : batchCheck test 21216 32=true := by decide +kernel
theorem b21216 : (i : ℕ) → (21216 ≤ i) → (i < 21248) → test i=true := batchCheck_ok _ _ _ c21216
end FiroozCount.HighLossRanks15
