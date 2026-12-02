import CensusAnchorFrom188416To192512Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom188416To192512
theorem c3328 : batchCheck test 3328 32=true := by decide +kernel
theorem b3328 : (i : ℕ) → (3328 ≤ i) → (i < 3360) → test i=true := batchCheck_ok _ _ _ c3328
theorem c3360 : batchCheck test 3360 32=true := by decide +kernel
theorem b3360 : (i : ℕ) → (3360 ≤ i) → (i < 3392) → test i=true := batchCheck_ok _ _ _ c3360
theorem c3392 : batchCheck test 3392 32=true := by decide +kernel
theorem b3392 : (i : ℕ) → (3392 ≤ i) → (i < 3424) → test i=true := batchCheck_ok _ _ _ c3392
theorem c3424 : batchCheck test 3424 24=true := by decide +kernel
theorem b3424 : (i : ℕ) → (3424 ≤ i) → (i < 3448) → test i=true := batchCheck_ok _ _ _ c3424
end FiroozCount.CensusAnchorFrom188416To192512
