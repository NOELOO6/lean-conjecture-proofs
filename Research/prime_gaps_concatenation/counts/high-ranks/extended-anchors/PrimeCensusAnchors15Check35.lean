import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c8960 : batchCheck test 8960 32=true := by decide +kernel
theorem b8960 : (i : ℕ) → (8960 ≤ i) → (i < 8992) → test i=true := batchCheck_ok _ _ _ c8960
theorem c8992 : batchCheck test 8992 32=true := by decide +kernel
theorem b8992 : (i : ℕ) → (8992 ≤ i) → (i < 9024) → test i=true := batchCheck_ok _ _ _ c8992
theorem c9024 : batchCheck test 9024 32=true := by decide +kernel
theorem b9024 : (i : ℕ) → (9024 ≤ i) → (i < 9056) → test i=true := batchCheck_ok _ _ _ c9024
theorem c9056 : batchCheck test 9056 32=true := by decide +kernel
theorem b9056 : (i : ℕ) → (9056 ≤ i) → (i < 9088) → test i=true := batchCheck_ok _ _ _ c9056
theorem c9088 : batchCheck test 9088 32=true := by decide +kernel
theorem b9088 : (i : ℕ) → (9088 ≤ i) → (i < 9120) → test i=true := batchCheck_ok _ _ _ c9088
theorem c9120 : batchCheck test 9120 32=true := by decide +kernel
theorem b9120 : (i : ℕ) → (9120 ≤ i) → (i < 9152) → test i=true := batchCheck_ok _ _ _ c9120
theorem c9152 : batchCheck test 9152 32=true := by decide +kernel
theorem b9152 : (i : ℕ) → (9152 ≤ i) → (i < 9184) → test i=true := batchCheck_ok _ _ _ c9152
theorem c9184 : batchCheck test 9184 32=true := by decide +kernel
theorem b9184 : (i : ℕ) → (9184 ≤ i) → (i < 9216) → test i=true := batchCheck_ok _ _ _ c9184
end FiroozCount.PrimeCensusAnchors15
