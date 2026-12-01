import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c10496 : batchCheck test 10496 32=true := by decide +kernel
theorem b10496 : (i : ℕ) → (10496 ≤ i) → (i < 10528) → test i=true := batchCheck_ok _ _ _ c10496
theorem c10528 : batchCheck test 10528 32=true := by decide +kernel
theorem b10528 : (i : ℕ) → (10528 ≤ i) → (i < 10560) → test i=true := batchCheck_ok _ _ _ c10528
theorem c10560 : batchCheck test 10560 32=true := by decide +kernel
theorem b10560 : (i : ℕ) → (10560 ≤ i) → (i < 10592) → test i=true := batchCheck_ok _ _ _ c10560
theorem c10592 : batchCheck test 10592 32=true := by decide +kernel
theorem b10592 : (i : ℕ) → (10592 ≤ i) → (i < 10624) → test i=true := batchCheck_ok _ _ _ c10592
theorem c10624 : batchCheck test 10624 32=true := by decide +kernel
theorem b10624 : (i : ℕ) → (10624 ≤ i) → (i < 10656) → test i=true := batchCheck_ok _ _ _ c10624
theorem c10656 : batchCheck test 10656 32=true := by decide +kernel
theorem b10656 : (i : ℕ) → (10656 ≤ i) → (i < 10688) → test i=true := batchCheck_ok _ _ _ c10656
theorem c10688 : batchCheck test 10688 32=true := by decide +kernel
theorem b10688 : (i : ℕ) → (10688 ≤ i) → (i < 10720) → test i=true := batchCheck_ok _ _ _ c10688
theorem c10720 : batchCheck test 10720 32=true := by decide +kernel
theorem b10720 : (i : ℕ) → (10720 ≤ i) → (i < 10752) → test i=true := batchCheck_ok _ _ _ c10720
end FiroozCount.PrimeCensusAnchors15
