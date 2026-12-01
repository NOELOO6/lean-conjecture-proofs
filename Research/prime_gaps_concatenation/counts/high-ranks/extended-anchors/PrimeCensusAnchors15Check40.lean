import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c10240 : batchCheck test 10240 32=true := by decide +kernel
theorem b10240 : (i : ℕ) → (10240 ≤ i) → (i < 10272) → test i=true := batchCheck_ok _ _ _ c10240
theorem c10272 : batchCheck test 10272 32=true := by decide +kernel
theorem b10272 : (i : ℕ) → (10272 ≤ i) → (i < 10304) → test i=true := batchCheck_ok _ _ _ c10272
theorem c10304 : batchCheck test 10304 32=true := by decide +kernel
theorem b10304 : (i : ℕ) → (10304 ≤ i) → (i < 10336) → test i=true := batchCheck_ok _ _ _ c10304
theorem c10336 : batchCheck test 10336 32=true := by decide +kernel
theorem b10336 : (i : ℕ) → (10336 ≤ i) → (i < 10368) → test i=true := batchCheck_ok _ _ _ c10336
theorem c10368 : batchCheck test 10368 32=true := by decide +kernel
theorem b10368 : (i : ℕ) → (10368 ≤ i) → (i < 10400) → test i=true := batchCheck_ok _ _ _ c10368
theorem c10400 : batchCheck test 10400 32=true := by decide +kernel
theorem b10400 : (i : ℕ) → (10400 ≤ i) → (i < 10432) → test i=true := batchCheck_ok _ _ _ c10400
theorem c10432 : batchCheck test 10432 32=true := by decide +kernel
theorem b10432 : (i : ℕ) → (10432 ≤ i) → (i < 10464) → test i=true := batchCheck_ok _ _ _ c10432
theorem c10464 : batchCheck test 10464 32=true := by decide +kernel
theorem b10464 : (i : ℕ) → (10464 ≤ i) → (i < 10496) → test i=true := batchCheck_ok _ _ _ c10464
end FiroozCount.PrimeCensusAnchors15
