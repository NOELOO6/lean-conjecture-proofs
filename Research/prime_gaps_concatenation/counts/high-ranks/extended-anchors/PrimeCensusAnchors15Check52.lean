import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c13312 : batchCheck test 13312 32=true := by decide +kernel
theorem b13312 : (i : ℕ) → (13312 ≤ i) → (i < 13344) → test i=true := batchCheck_ok _ _ _ c13312
theorem c13344 : batchCheck test 13344 32=true := by decide +kernel
theorem b13344 : (i : ℕ) → (13344 ≤ i) → (i < 13376) → test i=true := batchCheck_ok _ _ _ c13344
theorem c13376 : batchCheck test 13376 32=true := by decide +kernel
theorem b13376 : (i : ℕ) → (13376 ≤ i) → (i < 13408) → test i=true := batchCheck_ok _ _ _ c13376
theorem c13408 : batchCheck test 13408 32=true := by decide +kernel
theorem b13408 : (i : ℕ) → (13408 ≤ i) → (i < 13440) → test i=true := batchCheck_ok _ _ _ c13408
theorem c13440 : batchCheck test 13440 32=true := by decide +kernel
theorem b13440 : (i : ℕ) → (13440 ≤ i) → (i < 13472) → test i=true := batchCheck_ok _ _ _ c13440
theorem c13472 : batchCheck test 13472 32=true := by decide +kernel
theorem b13472 : (i : ℕ) → (13472 ≤ i) → (i < 13504) → test i=true := batchCheck_ok _ _ _ c13472
theorem c13504 : batchCheck test 13504 32=true := by decide +kernel
theorem b13504 : (i : ℕ) → (13504 ≤ i) → (i < 13536) → test i=true := batchCheck_ok _ _ _ c13504
theorem c13536 : batchCheck test 13536 32=true := by decide +kernel
theorem b13536 : (i : ℕ) → (13536 ≤ i) → (i < 13568) → test i=true := batchCheck_ok _ _ _ c13536
end FiroozCount.PrimeCensusAnchors15
