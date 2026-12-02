import CensusAnchorFrom270336To274432Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom270336To274432
theorem c0 : batchCheck test 0 32=true := by decide +kernel
theorem b0 : (i : ℕ) → (0 ≤ i) → (i < 32) → test i=true := batchCheck_ok _ _ _ c0
theorem c32 : batchCheck test 32 32=true := by decide +kernel
theorem b32 : (i : ℕ) → (32 ≤ i) → (i < 64) → test i=true := batchCheck_ok _ _ _ c32
theorem c64 : batchCheck test 64 32=true := by decide +kernel
theorem b64 : (i : ℕ) → (64 ≤ i) → (i < 96) → test i=true := batchCheck_ok _ _ _ c64
theorem c96 : batchCheck test 96 32=true := by decide +kernel
theorem b96 : (i : ℕ) → (96 ≤ i) → (i < 128) → test i=true := batchCheck_ok _ _ _ c96
theorem c128 : batchCheck test 128 32=true := by decide +kernel
theorem b128 : (i : ℕ) → (128 ≤ i) → (i < 160) → test i=true := batchCheck_ok _ _ _ c128
theorem c160 : batchCheck test 160 32=true := by decide +kernel
theorem b160 : (i : ℕ) → (160 ≤ i) → (i < 192) → test i=true := batchCheck_ok _ _ _ c160
theorem c192 : batchCheck test 192 32=true := by decide +kernel
theorem b192 : (i : ℕ) → (192 ≤ i) → (i < 224) → test i=true := batchCheck_ok _ _ _ c192
theorem c224 : batchCheck test 224 32=true := by decide +kernel
theorem b224 : (i : ℕ) → (224 ≤ i) → (i < 256) → test i=true := batchCheck_ok _ _ _ c224
end FiroozCount.CensusAnchorFrom270336To274432
