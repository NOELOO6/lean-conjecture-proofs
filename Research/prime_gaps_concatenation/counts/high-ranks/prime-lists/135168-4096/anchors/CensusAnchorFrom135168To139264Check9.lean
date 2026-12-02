import CensusAnchorFrom135168To139264Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom135168To139264
theorem c2304 : batchCheck test 2304 32=true := by decide +kernel
theorem b2304 : (i : ℕ) → (2304 ≤ i) → (i < 2336) → test i=true := batchCheck_ok _ _ _ c2304
theorem c2336 : batchCheck test 2336 32=true := by decide +kernel
theorem b2336 : (i : ℕ) → (2336 ≤ i) → (i < 2368) → test i=true := batchCheck_ok _ _ _ c2336
theorem c2368 : batchCheck test 2368 32=true := by decide +kernel
theorem b2368 : (i : ℕ) → (2368 ≤ i) → (i < 2400) → test i=true := batchCheck_ok _ _ _ c2368
theorem c2400 : batchCheck test 2400 32=true := by decide +kernel
theorem b2400 : (i : ℕ) → (2400 ≤ i) → (i < 2432) → test i=true := batchCheck_ok _ _ _ c2400
theorem c2432 : batchCheck test 2432 32=true := by decide +kernel
theorem b2432 : (i : ℕ) → (2432 ≤ i) → (i < 2464) → test i=true := batchCheck_ok _ _ _ c2432
theorem c2464 : batchCheck test 2464 17=true := by decide +kernel
theorem b2464 : (i : ℕ) → (2464 ≤ i) → (i < 2481) → test i=true := batchCheck_ok _ _ _ c2464
end FiroozCount.CensusAnchorFrom135168To139264
