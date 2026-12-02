import CensusAnchorFrom151552To155648Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom151552To155648
theorem c2560 : batchCheck test 2560 32=true := by decide +kernel
theorem b2560 : (i : ℕ) → (2560 ≤ i) → (i < 2592) → test i=true := batchCheck_ok _ _ _ c2560
theorem c2592 : batchCheck test 2592 32=true := by decide +kernel
theorem b2592 : (i : ℕ) → (2592 ≤ i) → (i < 2624) → test i=true := batchCheck_ok _ _ _ c2592
theorem c2624 : batchCheck test 2624 32=true := by decide +kernel
theorem b2624 : (i : ℕ) → (2624 ≤ i) → (i < 2656) → test i=true := batchCheck_ok _ _ _ c2624
theorem c2656 : batchCheck test 2656 32=true := by decide +kernel
theorem b2656 : (i : ℕ) → (2656 ≤ i) → (i < 2688) → test i=true := batchCheck_ok _ _ _ c2656
theorem c2688 : batchCheck test 2688 32=true := by decide +kernel
theorem b2688 : (i : ℕ) → (2688 ≤ i) → (i < 2720) → test i=true := batchCheck_ok _ _ _ c2688
theorem c2720 : batchCheck test 2720 25=true := by decide +kernel
theorem b2720 : (i : ℕ) → (2720 ≤ i) → (i < 2745) → test i=true := batchCheck_ok _ _ _ c2720
end FiroozCount.CensusAnchorFrom151552To155648
