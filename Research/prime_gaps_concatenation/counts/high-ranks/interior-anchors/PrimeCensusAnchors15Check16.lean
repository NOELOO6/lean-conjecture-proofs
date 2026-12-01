import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c4096 : batchCheck test 4096 32=true := by decide +kernel
theorem b4096 : (i : ℕ) → (4096 ≤ i) → (i < 4128) → test i=true := batchCheck_ok _ _ _ c4096
theorem c4128 : batchCheck test 4128 32=true := by decide +kernel
theorem b4128 : (i : ℕ) → (4128 ≤ i) → (i < 4160) → test i=true := batchCheck_ok _ _ _ c4128
theorem c4160 : batchCheck test 4160 31=true := by decide +kernel
theorem b4160 : (i : ℕ) → (4160 ≤ i) → (i < 4191) → test i=true := batchCheck_ok _ _ _ c4160
end FiroozCount.PrimeCensusAnchors15
