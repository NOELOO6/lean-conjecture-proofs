import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c11008 : batchCheck test 11008 32=true := by decide +kernel
theorem b11008 : (i : ℕ) → (11008 ≤ i) → (i < 11040) → test i=true := batchCheck_ok _ _ _ c11008
theorem c11040 : batchCheck test 11040 32=true := by decide +kernel
theorem b11040 : (i : ℕ) → (11040 ≤ i) → (i < 11072) → test i=true := batchCheck_ok _ _ _ c11040
theorem c11072 : batchCheck test 11072 32=true := by decide +kernel
theorem b11072 : (i : ℕ) → (11072 ≤ i) → (i < 11104) → test i=true := batchCheck_ok _ _ _ c11072
theorem c11104 : batchCheck test 11104 32=true := by decide +kernel
theorem b11104 : (i : ℕ) → (11104 ≤ i) → (i < 11136) → test i=true := batchCheck_ok _ _ _ c11104
theorem c11136 : batchCheck test 11136 32=true := by decide +kernel
theorem b11136 : (i : ℕ) → (11136 ≤ i) → (i < 11168) → test i=true := batchCheck_ok _ _ _ c11136
theorem c11168 : batchCheck test 11168 32=true := by decide +kernel
theorem b11168 : (i : ℕ) → (11168 ≤ i) → (i < 11200) → test i=true := batchCheck_ok _ _ _ c11168
theorem c11200 : batchCheck test 11200 32=true := by decide +kernel
theorem b11200 : (i : ℕ) → (11200 ≤ i) → (i < 11232) → test i=true := batchCheck_ok _ _ _ c11200
theorem c11232 : batchCheck test 11232 32=true := by decide +kernel
theorem b11232 : (i : ℕ) → (11232 ≤ i) → (i < 11264) → test i=true := batchCheck_ok _ _ _ c11232
end FiroozCount.PrimeCensusAnchors15
