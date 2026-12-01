import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c12288 : batchCheck test 12288 32=true := by decide +kernel
theorem b12288 : (i : ℕ) → (12288 ≤ i) → (i < 12320) → test i=true := batchCheck_ok _ _ _ c12288
theorem c12320 : batchCheck test 12320 32=true := by decide +kernel
theorem b12320 : (i : ℕ) → (12320 ≤ i) → (i < 12352) → test i=true := batchCheck_ok _ _ _ c12320
theorem c12352 : batchCheck test 12352 32=true := by decide +kernel
theorem b12352 : (i : ℕ) → (12352 ≤ i) → (i < 12384) → test i=true := batchCheck_ok _ _ _ c12352
theorem c12384 : batchCheck test 12384 32=true := by decide +kernel
theorem b12384 : (i : ℕ) → (12384 ≤ i) → (i < 12416) → test i=true := batchCheck_ok _ _ _ c12384
theorem c12416 : batchCheck test 12416 32=true := by decide +kernel
theorem b12416 : (i : ℕ) → (12416 ≤ i) → (i < 12448) → test i=true := batchCheck_ok _ _ _ c12416
theorem c12448 : batchCheck test 12448 32=true := by decide +kernel
theorem b12448 : (i : ℕ) → (12448 ≤ i) → (i < 12480) → test i=true := batchCheck_ok _ _ _ c12448
theorem c12480 : batchCheck test 12480 32=true := by decide +kernel
theorem b12480 : (i : ℕ) → (12480 ≤ i) → (i < 12512) → test i=true := batchCheck_ok _ _ _ c12480
theorem c12512 : batchCheck test 12512 32=true := by decide +kernel
theorem b12512 : (i : ℕ) → (12512 ≤ i) → (i < 12544) → test i=true := batchCheck_ok _ _ _ c12512
end FiroozCount.PrimeCensusAnchors15
