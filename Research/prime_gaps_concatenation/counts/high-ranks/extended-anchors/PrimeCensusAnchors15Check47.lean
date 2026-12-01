import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c12032 : batchCheck test 12032 32=true := by decide +kernel
theorem b12032 : (i : ℕ) → (12032 ≤ i) → (i < 12064) → test i=true := batchCheck_ok _ _ _ c12032
theorem c12064 : batchCheck test 12064 32=true := by decide +kernel
theorem b12064 : (i : ℕ) → (12064 ≤ i) → (i < 12096) → test i=true := batchCheck_ok _ _ _ c12064
theorem c12096 : batchCheck test 12096 32=true := by decide +kernel
theorem b12096 : (i : ℕ) → (12096 ≤ i) → (i < 12128) → test i=true := batchCheck_ok _ _ _ c12096
theorem c12128 : batchCheck test 12128 32=true := by decide +kernel
theorem b12128 : (i : ℕ) → (12128 ≤ i) → (i < 12160) → test i=true := batchCheck_ok _ _ _ c12128
theorem c12160 : batchCheck test 12160 32=true := by decide +kernel
theorem b12160 : (i : ℕ) → (12160 ≤ i) → (i < 12192) → test i=true := batchCheck_ok _ _ _ c12160
theorem c12192 : batchCheck test 12192 32=true := by decide +kernel
theorem b12192 : (i : ℕ) → (12192 ≤ i) → (i < 12224) → test i=true := batchCheck_ok _ _ _ c12192
theorem c12224 : batchCheck test 12224 32=true := by decide +kernel
theorem b12224 : (i : ℕ) → (12224 ≤ i) → (i < 12256) → test i=true := batchCheck_ok _ _ _ c12224
theorem c12256 : batchCheck test 12256 32=true := by decide +kernel
theorem b12256 : (i : ℕ) → (12256 ≤ i) → (i < 12288) → test i=true := batchCheck_ok _ _ _ c12256
end FiroozCount.PrimeCensusAnchors15
