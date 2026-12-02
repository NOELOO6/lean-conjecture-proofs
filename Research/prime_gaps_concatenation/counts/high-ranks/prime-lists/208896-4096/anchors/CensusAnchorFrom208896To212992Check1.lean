import CensusAnchorFrom208896To212992Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom208896To212992
theorem c256 : batchCheck test 256 32=true := by decide +kernel
theorem b256 : (i : ℕ) → (256 ≤ i) → (i < 288) → test i=true := batchCheck_ok _ _ _ c256
theorem c288 : batchCheck test 288 32=true := by decide +kernel
theorem b288 : (i : ℕ) → (288 ≤ i) → (i < 320) → test i=true := batchCheck_ok _ _ _ c288
theorem c320 : batchCheck test 320 32=true := by decide +kernel
theorem b320 : (i : ℕ) → (320 ≤ i) → (i < 352) → test i=true := batchCheck_ok _ _ _ c320
theorem c352 : batchCheck test 352 32=true := by decide +kernel
theorem b352 : (i : ℕ) → (352 ≤ i) → (i < 384) → test i=true := batchCheck_ok _ _ _ c352
theorem c384 : batchCheck test 384 32=true := by decide +kernel
theorem b384 : (i : ℕ) → (384 ≤ i) → (i < 416) → test i=true := batchCheck_ok _ _ _ c384
theorem c416 : batchCheck test 416 32=true := by decide +kernel
theorem b416 : (i : ℕ) → (416 ≤ i) → (i < 448) → test i=true := batchCheck_ok _ _ _ c416
theorem c448 : batchCheck test 448 32=true := by decide +kernel
theorem b448 : (i : ℕ) → (448 ≤ i) → (i < 480) → test i=true := batchCheck_ok _ _ _ c448
theorem c480 : batchCheck test 480 32=true := by decide +kernel
theorem b480 : (i : ℕ) → (480 ≤ i) → (i < 512) → test i=true := batchCheck_ok _ _ _ c480
end FiroozCount.CensusAnchorFrom208896To212992
