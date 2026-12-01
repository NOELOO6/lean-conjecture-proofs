import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c14848 : batchCheck test 14848 32=true := by decide +kernel
theorem b14848 : (i : ℕ) → (14848 ≤ i) → (i < 14880) → test i=true := batchCheck_ok _ _ _ c14848
theorem c14880 : batchCheck test 14880 30=true := by decide +kernel
theorem b14880 : (i : ℕ) → (14880 ≤ i) → (i < 14910) → test i=true := batchCheck_ok _ _ _ c14880
end FiroozCount.PrimeCensusAnchors15
