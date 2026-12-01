import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c9472 : batchCheck test 9472 32=true := by decide +kernel
theorem b9472 : (i : ℕ) → (9472 ≤ i) → (i < 9504) → test i=true := batchCheck_ok _ _ _ c9472
theorem c9504 : batchCheck test 9504 32=true := by decide +kernel
theorem b9504 : (i : ℕ) → (9504 ≤ i) → (i < 9536) → test i=true := batchCheck_ok _ _ _ c9504
theorem c9536 : batchCheck test 9536 32=true := by decide +kernel
theorem b9536 : (i : ℕ) → (9536 ≤ i) → (i < 9568) → test i=true := batchCheck_ok _ _ _ c9536
theorem c9568 : batchCheck test 9568 32=true := by decide +kernel
theorem b9568 : (i : ℕ) → (9568 ≤ i) → (i < 9600) → test i=true := batchCheck_ok _ _ _ c9568
theorem c9600 : batchCheck test 9600 32=true := by decide +kernel
theorem b9600 : (i : ℕ) → (9600 ≤ i) → (i < 9632) → test i=true := batchCheck_ok _ _ _ c9600
theorem c9632 : batchCheck test 9632 32=true := by decide +kernel
theorem b9632 : (i : ℕ) → (9632 ≤ i) → (i < 9664) → test i=true := batchCheck_ok _ _ _ c9632
theorem c9664 : batchCheck test 9664 32=true := by decide +kernel
theorem b9664 : (i : ℕ) → (9664 ≤ i) → (i < 9696) → test i=true := batchCheck_ok _ _ _ c9664
theorem c9696 : batchCheck test 9696 32=true := by decide +kernel
theorem b9696 : (i : ℕ) → (9696 ≤ i) → (i < 9728) → test i=true := batchCheck_ok _ _ _ c9696
end FiroozCount.PrimeCensusAnchors15
