import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c11520 : batchCheck test 11520 32=true := by decide +kernel
theorem b11520 : (i : ℕ) → (11520 ≤ i) → (i < 11552) → test i=true := batchCheck_ok _ _ _ c11520
theorem c11552 : batchCheck test 11552 32=true := by decide +kernel
theorem b11552 : (i : ℕ) → (11552 ≤ i) → (i < 11584) → test i=true := batchCheck_ok _ _ _ c11552
theorem c11584 : batchCheck test 11584 32=true := by decide +kernel
theorem b11584 : (i : ℕ) → (11584 ≤ i) → (i < 11616) → test i=true := batchCheck_ok _ _ _ c11584
theorem c11616 : batchCheck test 11616 32=true := by decide +kernel
theorem b11616 : (i : ℕ) → (11616 ≤ i) → (i < 11648) → test i=true := batchCheck_ok _ _ _ c11616
theorem c11648 : batchCheck test 11648 32=true := by decide +kernel
theorem b11648 : (i : ℕ) → (11648 ≤ i) → (i < 11680) → test i=true := batchCheck_ok _ _ _ c11648
theorem c11680 : batchCheck test 11680 32=true := by decide +kernel
theorem b11680 : (i : ℕ) → (11680 ≤ i) → (i < 11712) → test i=true := batchCheck_ok _ _ _ c11680
theorem c11712 : batchCheck test 11712 32=true := by decide +kernel
theorem b11712 : (i : ℕ) → (11712 ≤ i) → (i < 11744) → test i=true := batchCheck_ok _ _ _ c11712
theorem c11744 : batchCheck test 11744 32=true := by decide +kernel
theorem b11744 : (i : ℕ) → (11744 ≤ i) → (i < 11776) → test i=true := batchCheck_ok _ _ _ c11744
end FiroozCount.PrimeCensusAnchors15
