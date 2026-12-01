import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c8448 : batchCheck test 8448 32=true := by decide +kernel
theorem b8448 : (i : ℕ) → (8448 ≤ i) → (i < 8480) → test i=true := batchCheck_ok _ _ _ c8448
theorem c8480 : batchCheck test 8480 32=true := by decide +kernel
theorem b8480 : (i : ℕ) → (8480 ≤ i) → (i < 8512) → test i=true := batchCheck_ok _ _ _ c8480
theorem c8512 : batchCheck test 8512 32=true := by decide +kernel
theorem b8512 : (i : ℕ) → (8512 ≤ i) → (i < 8544) → test i=true := batchCheck_ok _ _ _ c8512
theorem c8544 : batchCheck test 8544 32=true := by decide +kernel
theorem b8544 : (i : ℕ) → (8544 ≤ i) → (i < 8576) → test i=true := batchCheck_ok _ _ _ c8544
theorem c8576 : batchCheck test 8576 32=true := by decide +kernel
theorem b8576 : (i : ℕ) → (8576 ≤ i) → (i < 8608) → test i=true := batchCheck_ok _ _ _ c8576
theorem c8608 : batchCheck test 8608 32=true := by decide +kernel
theorem b8608 : (i : ℕ) → (8608 ≤ i) → (i < 8640) → test i=true := batchCheck_ok _ _ _ c8608
theorem c8640 : batchCheck test 8640 32=true := by decide +kernel
theorem b8640 : (i : ℕ) → (8640 ≤ i) → (i < 8672) → test i=true := batchCheck_ok _ _ _ c8640
theorem c8672 : batchCheck test 8672 32=true := by decide +kernel
theorem b8672 : (i : ℕ) → (8672 ≤ i) → (i < 8704) → test i=true := batchCheck_ok _ _ _ c8672
end FiroozCount.PrimeCensusAnchors15
