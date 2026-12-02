import CensusAnchorFrom258048To262144Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom258048To262144
theorem c4864 : batchCheck test 4864 32=true := by decide +kernel
theorem b4864 : (i : ℕ) → (4864 ≤ i) → (i < 4896) → test i=true := batchCheck_ok _ _ _ c4864
theorem c4896 : batchCheck test 4896 32=true := by decide +kernel
theorem b4896 : (i : ℕ) → (4896 ≤ i) → (i < 4928) → test i=true := batchCheck_ok _ _ _ c4896
theorem c4928 : batchCheck test 4928 32=true := by decide +kernel
theorem b4928 : (i : ℕ) → (4928 ≤ i) → (i < 4960) → test i=true := batchCheck_ok _ _ _ c4928
theorem c4960 : batchCheck test 4960 32=true := by decide +kernel
theorem b4960 : (i : ℕ) → (4960 ≤ i) → (i < 4992) → test i=true := batchCheck_ok _ _ _ c4960
theorem c4992 : batchCheck test 4992 32=true := by decide +kernel
theorem b4992 : (i : ℕ) → (4992 ≤ i) → (i < 5024) → test i=true := batchCheck_ok _ _ _ c4992
theorem c5024 : batchCheck test 5024 32=true := by decide +kernel
theorem b5024 : (i : ℕ) → (5024 ≤ i) → (i < 5056) → test i=true := batchCheck_ok _ _ _ c5024
theorem c5056 : batchCheck test 5056 32=true := by decide +kernel
theorem b5056 : (i : ℕ) → (5056 ≤ i) → (i < 5088) → test i=true := batchCheck_ok _ _ _ c5056
theorem c5088 : batchCheck test 5088 32=true := by decide +kernel
theorem b5088 : (i : ℕ) → (5088 ≤ i) → (i < 5120) → test i=true := batchCheck_ok _ _ _ c5088
end FiroozCount.CensusAnchorFrom258048To262144
