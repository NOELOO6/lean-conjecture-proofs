import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c14080 : batchCheck test 14080 32=true := by decide +kernel
theorem b14080 : (i : ℕ) → (14080 ≤ i) → (i < 14112) → test i=true := batchCheck_ok _ _ _ c14080
theorem c14112 : batchCheck test 14112 32=true := by decide +kernel
theorem b14112 : (i : ℕ) → (14112 ≤ i) → (i < 14144) → test i=true := batchCheck_ok _ _ _ c14112
theorem c14144 : batchCheck test 14144 32=true := by decide +kernel
theorem b14144 : (i : ℕ) → (14144 ≤ i) → (i < 14176) → test i=true := batchCheck_ok _ _ _ c14144
theorem c14176 : batchCheck test 14176 32=true := by decide +kernel
theorem b14176 : (i : ℕ) → (14176 ≤ i) → (i < 14208) → test i=true := batchCheck_ok _ _ _ c14176
theorem c14208 : batchCheck test 14208 32=true := by decide +kernel
theorem b14208 : (i : ℕ) → (14208 ≤ i) → (i < 14240) → test i=true := batchCheck_ok _ _ _ c14208
theorem c14240 : batchCheck test 14240 32=true := by decide +kernel
theorem b14240 : (i : ℕ) → (14240 ≤ i) → (i < 14272) → test i=true := batchCheck_ok _ _ _ c14240
theorem c14272 : batchCheck test 14272 32=true := by decide +kernel
theorem b14272 : (i : ℕ) → (14272 ≤ i) → (i < 14304) → test i=true := batchCheck_ok _ _ _ c14272
theorem c14304 : batchCheck test 14304 32=true := by decide +kernel
theorem b14304 : (i : ℕ) → (14304 ≤ i) → (i < 14336) → test i=true := batchCheck_ok _ _ _ c14304
end FiroozCount.PrimeCensusAnchors15
