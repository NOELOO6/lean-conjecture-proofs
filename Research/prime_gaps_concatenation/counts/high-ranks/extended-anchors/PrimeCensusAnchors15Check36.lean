import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c9216 : batchCheck test 9216 32=true := by decide +kernel
theorem b9216 : (i : ℕ) → (9216 ≤ i) → (i < 9248) → test i=true := batchCheck_ok _ _ _ c9216
theorem c9248 : batchCheck test 9248 32=true := by decide +kernel
theorem b9248 : (i : ℕ) → (9248 ≤ i) → (i < 9280) → test i=true := batchCheck_ok _ _ _ c9248
theorem c9280 : batchCheck test 9280 32=true := by decide +kernel
theorem b9280 : (i : ℕ) → (9280 ≤ i) → (i < 9312) → test i=true := batchCheck_ok _ _ _ c9280
theorem c9312 : batchCheck test 9312 32=true := by decide +kernel
theorem b9312 : (i : ℕ) → (9312 ≤ i) → (i < 9344) → test i=true := batchCheck_ok _ _ _ c9312
theorem c9344 : batchCheck test 9344 32=true := by decide +kernel
theorem b9344 : (i : ℕ) → (9344 ≤ i) → (i < 9376) → test i=true := batchCheck_ok _ _ _ c9344
theorem c9376 : batchCheck test 9376 32=true := by decide +kernel
theorem b9376 : (i : ℕ) → (9376 ≤ i) → (i < 9408) → test i=true := batchCheck_ok _ _ _ c9376
theorem c9408 : batchCheck test 9408 32=true := by decide +kernel
theorem b9408 : (i : ℕ) → (9408 ≤ i) → (i < 9440) → test i=true := batchCheck_ok _ _ _ c9408
theorem c9440 : batchCheck test 9440 32=true := by decide +kernel
theorem b9440 : (i : ℕ) → (9440 ≤ i) → (i < 9472) → test i=true := batchCheck_ok _ _ _ c9440
end FiroozCount.PrimeCensusAnchors15
