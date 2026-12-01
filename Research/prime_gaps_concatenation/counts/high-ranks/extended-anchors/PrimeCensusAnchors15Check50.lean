import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c12800 : batchCheck test 12800 32=true := by decide +kernel
theorem b12800 : (i : ℕ) → (12800 ≤ i) → (i < 12832) → test i=true := batchCheck_ok _ _ _ c12800
theorem c12832 : batchCheck test 12832 32=true := by decide +kernel
theorem b12832 : (i : ℕ) → (12832 ≤ i) → (i < 12864) → test i=true := batchCheck_ok _ _ _ c12832
theorem c12864 : batchCheck test 12864 32=true := by decide +kernel
theorem b12864 : (i : ℕ) → (12864 ≤ i) → (i < 12896) → test i=true := batchCheck_ok _ _ _ c12864
theorem c12896 : batchCheck test 12896 32=true := by decide +kernel
theorem b12896 : (i : ℕ) → (12896 ≤ i) → (i < 12928) → test i=true := batchCheck_ok _ _ _ c12896
theorem c12928 : batchCheck test 12928 32=true := by decide +kernel
theorem b12928 : (i : ℕ) → (12928 ≤ i) → (i < 12960) → test i=true := batchCheck_ok _ _ _ c12928
theorem c12960 : batchCheck test 12960 32=true := by decide +kernel
theorem b12960 : (i : ℕ) → (12960 ≤ i) → (i < 12992) → test i=true := batchCheck_ok _ _ _ c12960
theorem c12992 : batchCheck test 12992 32=true := by decide +kernel
theorem b12992 : (i : ℕ) → (12992 ≤ i) → (i < 13024) → test i=true := batchCheck_ok _ _ _ c12992
theorem c13024 : batchCheck test 13024 32=true := by decide +kernel
theorem b13024 : (i : ℕ) → (13024 ≤ i) → (i < 13056) → test i=true := batchCheck_ok _ _ _ c13024
end FiroozCount.PrimeCensusAnchors15
