import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c7936 : batchCheck test 7936 32=true := by decide +kernel
theorem b7936 : (i : ℕ) → (7936 ≤ i) → (i < 7968) → test i=true := batchCheck_ok _ _ _ c7936
theorem c7968 : batchCheck test 7968 32=true := by decide +kernel
theorem b7968 : (i : ℕ) → (7968 ≤ i) → (i < 8000) → test i=true := batchCheck_ok _ _ _ c7968
theorem c8000 : batchCheck test 8000 32=true := by decide +kernel
theorem b8000 : (i : ℕ) → (8000 ≤ i) → (i < 8032) → test i=true := batchCheck_ok _ _ _ c8000
theorem c8032 : batchCheck test 8032 32=true := by decide +kernel
theorem b8032 : (i : ℕ) → (8032 ≤ i) → (i < 8064) → test i=true := batchCheck_ok _ _ _ c8032
theorem c8064 : batchCheck test 8064 32=true := by decide +kernel
theorem b8064 : (i : ℕ) → (8064 ≤ i) → (i < 8096) → test i=true := batchCheck_ok _ _ _ c8064
theorem c8096 : batchCheck test 8096 32=true := by decide +kernel
theorem b8096 : (i : ℕ) → (8096 ≤ i) → (i < 8128) → test i=true := batchCheck_ok _ _ _ c8096
theorem c8128 : batchCheck test 8128 32=true := by decide +kernel
theorem b8128 : (i : ℕ) → (8128 ≤ i) → (i < 8160) → test i=true := batchCheck_ok _ _ _ c8128
theorem c8160 : batchCheck test 8160 32=true := by decide +kernel
theorem b8160 : (i : ℕ) → (8160 ≤ i) → (i < 8192) → test i=true := batchCheck_ok _ _ _ c8160
end FiroozCount.PrimeCensusAnchors15
