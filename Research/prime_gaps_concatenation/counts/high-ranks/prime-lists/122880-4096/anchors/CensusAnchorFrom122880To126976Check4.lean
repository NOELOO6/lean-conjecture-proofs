import CensusAnchorFrom122880To126976Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom122880To126976
theorem c1024 : batchCheck test 1024 32=true := by decide +kernel
theorem b1024 : (i : ℕ) → (1024 ≤ i) → (i < 1056) → test i=true := batchCheck_ok _ _ _ c1024
theorem c1056 : batchCheck test 1056 32=true := by decide +kernel
theorem b1056 : (i : ℕ) → (1056 ≤ i) → (i < 1088) → test i=true := batchCheck_ok _ _ _ c1056
theorem c1088 : batchCheck test 1088 32=true := by decide +kernel
theorem b1088 : (i : ℕ) → (1088 ≤ i) → (i < 1120) → test i=true := batchCheck_ok _ _ _ c1088
theorem c1120 : batchCheck test 1120 32=true := by decide +kernel
theorem b1120 : (i : ℕ) → (1120 ≤ i) → (i < 1152) → test i=true := batchCheck_ok _ _ _ c1120
theorem c1152 : batchCheck test 1152 32=true := by decide +kernel
theorem b1152 : (i : ℕ) → (1152 ≤ i) → (i < 1184) → test i=true := batchCheck_ok _ _ _ c1152
theorem c1184 : batchCheck test 1184 32=true := by decide +kernel
theorem b1184 : (i : ℕ) → (1184 ≤ i) → (i < 1216) → test i=true := batchCheck_ok _ _ _ c1184
theorem c1216 : batchCheck test 1216 32=true := by decide +kernel
theorem b1216 : (i : ℕ) → (1216 ≤ i) → (i < 1248) → test i=true := batchCheck_ok _ _ _ c1216
theorem c1248 : batchCheck test 1248 32=true := by decide +kernel
theorem b1248 : (i : ℕ) → (1248 ≤ i) → (i < 1280) → test i=true := batchCheck_ok _ _ _ c1248
end FiroozCount.CensusAnchorFrom122880To126976
