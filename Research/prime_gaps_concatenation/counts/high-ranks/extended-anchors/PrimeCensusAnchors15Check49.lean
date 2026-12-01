import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c12544 : batchCheck test 12544 32=true := by decide +kernel
theorem b12544 : (i : ℕ) → (12544 ≤ i) → (i < 12576) → test i=true := batchCheck_ok _ _ _ c12544
theorem c12576 : batchCheck test 12576 32=true := by decide +kernel
theorem b12576 : (i : ℕ) → (12576 ≤ i) → (i < 12608) → test i=true := batchCheck_ok _ _ _ c12576
theorem c12608 : batchCheck test 12608 32=true := by decide +kernel
theorem b12608 : (i : ℕ) → (12608 ≤ i) → (i < 12640) → test i=true := batchCheck_ok _ _ _ c12608
theorem c12640 : batchCheck test 12640 32=true := by decide +kernel
theorem b12640 : (i : ℕ) → (12640 ≤ i) → (i < 12672) → test i=true := batchCheck_ok _ _ _ c12640
theorem c12672 : batchCheck test 12672 32=true := by decide +kernel
theorem b12672 : (i : ℕ) → (12672 ≤ i) → (i < 12704) → test i=true := batchCheck_ok _ _ _ c12672
theorem c12704 : batchCheck test 12704 32=true := by decide +kernel
theorem b12704 : (i : ℕ) → (12704 ≤ i) → (i < 12736) → test i=true := batchCheck_ok _ _ _ c12704
theorem c12736 : batchCheck test 12736 32=true := by decide +kernel
theorem b12736 : (i : ℕ) → (12736 ≤ i) → (i < 12768) → test i=true := batchCheck_ok _ _ _ c12736
theorem c12768 : batchCheck test 12768 32=true := by decide +kernel
theorem b12768 : (i : ℕ) → (12768 ≤ i) → (i < 12800) → test i=true := batchCheck_ok _ _ _ c12768
end FiroozCount.PrimeCensusAnchors15
