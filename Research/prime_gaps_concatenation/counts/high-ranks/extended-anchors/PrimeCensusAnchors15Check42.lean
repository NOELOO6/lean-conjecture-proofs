import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c10752 : batchCheck test 10752 32=true := by decide +kernel
theorem b10752 : (i : ℕ) → (10752 ≤ i) → (i < 10784) → test i=true := batchCheck_ok _ _ _ c10752
theorem c10784 : batchCheck test 10784 32=true := by decide +kernel
theorem b10784 : (i : ℕ) → (10784 ≤ i) → (i < 10816) → test i=true := batchCheck_ok _ _ _ c10784
theorem c10816 : batchCheck test 10816 32=true := by decide +kernel
theorem b10816 : (i : ℕ) → (10816 ≤ i) → (i < 10848) → test i=true := batchCheck_ok _ _ _ c10816
theorem c10848 : batchCheck test 10848 32=true := by decide +kernel
theorem b10848 : (i : ℕ) → (10848 ≤ i) → (i < 10880) → test i=true := batchCheck_ok _ _ _ c10848
theorem c10880 : batchCheck test 10880 32=true := by decide +kernel
theorem b10880 : (i : ℕ) → (10880 ≤ i) → (i < 10912) → test i=true := batchCheck_ok _ _ _ c10880
theorem c10912 : batchCheck test 10912 32=true := by decide +kernel
theorem b10912 : (i : ℕ) → (10912 ≤ i) → (i < 10944) → test i=true := batchCheck_ok _ _ _ c10912
theorem c10944 : batchCheck test 10944 32=true := by decide +kernel
theorem b10944 : (i : ℕ) → (10944 ≤ i) → (i < 10976) → test i=true := batchCheck_ok _ _ _ c10944
theorem c10976 : batchCheck test 10976 32=true := by decide +kernel
theorem b10976 : (i : ℕ) → (10976 ≤ i) → (i < 11008) → test i=true := batchCheck_ok _ _ _ c10976
end FiroozCount.PrimeCensusAnchors15
