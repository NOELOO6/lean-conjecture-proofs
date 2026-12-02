import CensusAnchorFrom233472To237568Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom233472To237568
theorem c4352 : batchCheck test 4352 32=true := by decide +kernel
theorem b4352 : (i : ℕ) → (4352 ≤ i) → (i < 4384) → test i=true := batchCheck_ok _ _ _ c4352
theorem c4384 : batchCheck test 4384 32=true := by decide +kernel
theorem b4384 : (i : ℕ) → (4384 ≤ i) → (i < 4416) → test i=true := batchCheck_ok _ _ _ c4384
theorem c4416 : batchCheck test 4416 32=true := by decide +kernel
theorem b4416 : (i : ℕ) → (4416 ≤ i) → (i < 4448) → test i=true := batchCheck_ok _ _ _ c4416
theorem c4448 : batchCheck test 4448 32=true := by decide +kernel
theorem b4448 : (i : ℕ) → (4448 ≤ i) → (i < 4480) → test i=true := batchCheck_ok _ _ _ c4448
theorem c4480 : batchCheck test 4480 16=true := by decide +kernel
theorem b4480 : (i : ℕ) → (4480 ≤ i) → (i < 4496) → test i=true := batchCheck_ok _ _ _ c4480
end FiroozCount.CensusAnchorFrom233472To237568
