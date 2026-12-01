import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c22528 : batchCheck test 22528 32=true := by decide +kernel
theorem b22528 : (i : ℕ) → (22528 ≤ i) → (i < 22560) → test i=true := batchCheck_ok _ _ _ c22528
theorem c22560 : batchCheck test 22560 32=true := by decide +kernel
theorem b22560 : (i : ℕ) → (22560 ≤ i) → (i < 22592) → test i=true := batchCheck_ok _ _ _ c22560
theorem c22592 : batchCheck test 22592 32=true := by decide +kernel
theorem b22592 : (i : ℕ) → (22592 ≤ i) → (i < 22624) → test i=true := batchCheck_ok _ _ _ c22592
theorem c22624 : batchCheck test 22624 32=true := by decide +kernel
theorem b22624 : (i : ℕ) → (22624 ≤ i) → (i < 22656) → test i=true := batchCheck_ok _ _ _ c22624
theorem c22656 : batchCheck test 22656 32=true := by decide +kernel
theorem b22656 : (i : ℕ) → (22656 ≤ i) → (i < 22688) → test i=true := batchCheck_ok _ _ _ c22656
theorem c22688 : batchCheck test 22688 32=true := by decide +kernel
theorem b22688 : (i : ℕ) → (22688 ≤ i) → (i < 22720) → test i=true := batchCheck_ok _ _ _ c22688
theorem c22720 : batchCheck test 22720 32=true := by decide +kernel
theorem b22720 : (i : ℕ) → (22720 ≤ i) → (i < 22752) → test i=true := batchCheck_ok _ _ _ c22720
theorem c22752 : batchCheck test 22752 32=true := by decide +kernel
theorem b22752 : (i : ℕ) → (22752 ≤ i) → (i < 22784) → test i=true := batchCheck_ok _ _ _ c22752
end FiroozCount.HighLossRanks15
