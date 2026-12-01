import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c14592 : batchCheck test 14592 32=true := by decide +kernel
theorem b14592 : (i : ℕ) → (14592 ≤ i) → (i < 14624) → test i=true := batchCheck_ok _ _ _ c14592
theorem c14624 : batchCheck test 14624 32=true := by decide +kernel
theorem b14624 : (i : ℕ) → (14624 ≤ i) → (i < 14656) → test i=true := batchCheck_ok _ _ _ c14624
theorem c14656 : batchCheck test 14656 32=true := by decide +kernel
theorem b14656 : (i : ℕ) → (14656 ≤ i) → (i < 14688) → test i=true := batchCheck_ok _ _ _ c14656
theorem c14688 : batchCheck test 14688 32=true := by decide +kernel
theorem b14688 : (i : ℕ) → (14688 ≤ i) → (i < 14720) → test i=true := batchCheck_ok _ _ _ c14688
theorem c14720 : batchCheck test 14720 32=true := by decide +kernel
theorem b14720 : (i : ℕ) → (14720 ≤ i) → (i < 14752) → test i=true := batchCheck_ok _ _ _ c14720
theorem c14752 : batchCheck test 14752 32=true := by decide +kernel
theorem b14752 : (i : ℕ) → (14752 ≤ i) → (i < 14784) → test i=true := batchCheck_ok _ _ _ c14752
theorem c14784 : batchCheck test 14784 32=true := by decide +kernel
theorem b14784 : (i : ℕ) → (14784 ≤ i) → (i < 14816) → test i=true := batchCheck_ok _ _ _ c14784
theorem c14816 : batchCheck test 14816 32=true := by decide +kernel
theorem b14816 : (i : ℕ) → (14816 ≤ i) → (i < 14848) → test i=true := batchCheck_ok _ _ _ c14816
end FiroozCount.PrimeCensusAnchors15
