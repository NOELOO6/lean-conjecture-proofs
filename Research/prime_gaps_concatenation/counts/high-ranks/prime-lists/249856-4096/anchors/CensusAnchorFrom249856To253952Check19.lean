import CensusAnchorFrom249856To253952Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom249856To253952
theorem c4864 : batchCheck test 4864 32=true := by decide +kernel
theorem b4864 : (i : ℕ) → (4864 ≤ i) → (i < 4896) → test i=true := batchCheck_ok _ _ _ c4864
theorem c4896 : batchCheck test 4896 32=true := by decide +kernel
theorem b4896 : (i : ℕ) → (4896 ≤ i) → (i < 4928) → test i=true := batchCheck_ok _ _ _ c4896
theorem c4928 : batchCheck test 4928 32=true := by decide +kernel
theorem b4928 : (i : ℕ) → (4928 ≤ i) → (i < 4960) → test i=true := batchCheck_ok _ _ _ c4928
theorem c4960 : batchCheck test 4960 2=true := by decide +kernel
theorem b4960 : (i : ℕ) → (4960 ≤ i) → (i < 4962) → test i=true := batchCheck_ok _ _ _ c4960
end FiroozCount.CensusAnchorFrom249856To253952
