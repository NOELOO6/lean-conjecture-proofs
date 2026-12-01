import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c8192 : batchCheck test 8192 32=true := by decide +kernel
theorem b8192 : (i : ℕ) → (8192 ≤ i) → (i < 8224) → test i=true := batchCheck_ok _ _ _ c8192
theorem c8224 : batchCheck test 8224 32=true := by decide +kernel
theorem b8224 : (i : ℕ) → (8224 ≤ i) → (i < 8256) → test i=true := batchCheck_ok _ _ _ c8224
theorem c8256 : batchCheck test 8256 32=true := by decide +kernel
theorem b8256 : (i : ℕ) → (8256 ≤ i) → (i < 8288) → test i=true := batchCheck_ok _ _ _ c8256
theorem c8288 : batchCheck test 8288 32=true := by decide +kernel
theorem b8288 : (i : ℕ) → (8288 ≤ i) → (i < 8320) → test i=true := batchCheck_ok _ _ _ c8288
theorem c8320 : batchCheck test 8320 32=true := by decide +kernel
theorem b8320 : (i : ℕ) → (8320 ≤ i) → (i < 8352) → test i=true := batchCheck_ok _ _ _ c8320
theorem c8352 : batchCheck test 8352 32=true := by decide +kernel
theorem b8352 : (i : ℕ) → (8352 ≤ i) → (i < 8384) → test i=true := batchCheck_ok _ _ _ c8352
theorem c8384 : batchCheck test 8384 32=true := by decide +kernel
theorem b8384 : (i : ℕ) → (8384 ≤ i) → (i < 8416) → test i=true := batchCheck_ok _ _ _ c8384
theorem c8416 : batchCheck test 8416 32=true := by decide +kernel
theorem b8416 : (i : ℕ) → (8416 ≤ i) → (i < 8448) → test i=true := batchCheck_ok _ _ _ c8416
end FiroozCount.PrimeCensusAnchors15
