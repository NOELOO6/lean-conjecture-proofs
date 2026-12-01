import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c11776 : batchCheck test 11776 32=true := by decide +kernel
theorem b11776 : (i : ℕ) → (11776 ≤ i) → (i < 11808) → test i=true := batchCheck_ok _ _ _ c11776
theorem c11808 : batchCheck test 11808 32=true := by decide +kernel
theorem b11808 : (i : ℕ) → (11808 ≤ i) → (i < 11840) → test i=true := batchCheck_ok _ _ _ c11808
theorem c11840 : batchCheck test 11840 32=true := by decide +kernel
theorem b11840 : (i : ℕ) → (11840 ≤ i) → (i < 11872) → test i=true := batchCheck_ok _ _ _ c11840
theorem c11872 : batchCheck test 11872 32=true := by decide +kernel
theorem b11872 : (i : ℕ) → (11872 ≤ i) → (i < 11904) → test i=true := batchCheck_ok _ _ _ c11872
theorem c11904 : batchCheck test 11904 32=true := by decide +kernel
theorem b11904 : (i : ℕ) → (11904 ≤ i) → (i < 11936) → test i=true := batchCheck_ok _ _ _ c11904
theorem c11936 : batchCheck test 11936 32=true := by decide +kernel
theorem b11936 : (i : ℕ) → (11936 ≤ i) → (i < 11968) → test i=true := batchCheck_ok _ _ _ c11936
theorem c11968 : batchCheck test 11968 32=true := by decide +kernel
theorem b11968 : (i : ℕ) → (11968 ≤ i) → (i < 12000) → test i=true := batchCheck_ok _ _ _ c11968
theorem c12000 : batchCheck test 12000 32=true := by decide +kernel
theorem b12000 : (i : ℕ) → (12000 ≤ i) → (i < 12032) → test i=true := batchCheck_ok _ _ _ c12000
end FiroozCount.PrimeCensusAnchors15
