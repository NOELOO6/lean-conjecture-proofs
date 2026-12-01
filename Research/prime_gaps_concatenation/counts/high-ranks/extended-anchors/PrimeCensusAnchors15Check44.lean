import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c11264 : batchCheck test 11264 32=true := by decide +kernel
theorem b11264 : (i : ℕ) → (11264 ≤ i) → (i < 11296) → test i=true := batchCheck_ok _ _ _ c11264
theorem c11296 : batchCheck test 11296 32=true := by decide +kernel
theorem b11296 : (i : ℕ) → (11296 ≤ i) → (i < 11328) → test i=true := batchCheck_ok _ _ _ c11296
theorem c11328 : batchCheck test 11328 32=true := by decide +kernel
theorem b11328 : (i : ℕ) → (11328 ≤ i) → (i < 11360) → test i=true := batchCheck_ok _ _ _ c11328
theorem c11360 : batchCheck test 11360 32=true := by decide +kernel
theorem b11360 : (i : ℕ) → (11360 ≤ i) → (i < 11392) → test i=true := batchCheck_ok _ _ _ c11360
theorem c11392 : batchCheck test 11392 32=true := by decide +kernel
theorem b11392 : (i : ℕ) → (11392 ≤ i) → (i < 11424) → test i=true := batchCheck_ok _ _ _ c11392
theorem c11424 : batchCheck test 11424 32=true := by decide +kernel
theorem b11424 : (i : ℕ) → (11424 ≤ i) → (i < 11456) → test i=true := batchCheck_ok _ _ _ c11424
theorem c11456 : batchCheck test 11456 32=true := by decide +kernel
theorem b11456 : (i : ℕ) → (11456 ≤ i) → (i < 11488) → test i=true := batchCheck_ok _ _ _ c11456
theorem c11488 : batchCheck test 11488 32=true := by decide +kernel
theorem b11488 : (i : ℕ) → (11488 ≤ i) → (i < 11520) → test i=true := batchCheck_ok _ _ _ c11488
end FiroozCount.PrimeCensusAnchors15
