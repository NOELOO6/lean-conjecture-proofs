import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c14336 : batchCheck test 14336 32=true := by decide +kernel
theorem b14336 : (i : ℕ) → (14336 ≤ i) → (i < 14368) → test i=true := batchCheck_ok _ _ _ c14336
theorem c14368 : batchCheck test 14368 32=true := by decide +kernel
theorem b14368 : (i : ℕ) → (14368 ≤ i) → (i < 14400) → test i=true := batchCheck_ok _ _ _ c14368
theorem c14400 : batchCheck test 14400 32=true := by decide +kernel
theorem b14400 : (i : ℕ) → (14400 ≤ i) → (i < 14432) → test i=true := batchCheck_ok _ _ _ c14400
theorem c14432 : batchCheck test 14432 32=true := by decide +kernel
theorem b14432 : (i : ℕ) → (14432 ≤ i) → (i < 14464) → test i=true := batchCheck_ok _ _ _ c14432
theorem c14464 : batchCheck test 14464 32=true := by decide +kernel
theorem b14464 : (i : ℕ) → (14464 ≤ i) → (i < 14496) → test i=true := batchCheck_ok _ _ _ c14464
theorem c14496 : batchCheck test 14496 32=true := by decide +kernel
theorem b14496 : (i : ℕ) → (14496 ≤ i) → (i < 14528) → test i=true := batchCheck_ok _ _ _ c14496
theorem c14528 : batchCheck test 14528 32=true := by decide +kernel
theorem b14528 : (i : ℕ) → (14528 ≤ i) → (i < 14560) → test i=true := batchCheck_ok _ _ _ c14528
theorem c14560 : batchCheck test 14560 32=true := by decide +kernel
theorem b14560 : (i : ℕ) → (14560 ≤ i) → (i < 14592) → test i=true := batchCheck_ok _ _ _ c14560
end FiroozCount.PrimeCensusAnchors15
