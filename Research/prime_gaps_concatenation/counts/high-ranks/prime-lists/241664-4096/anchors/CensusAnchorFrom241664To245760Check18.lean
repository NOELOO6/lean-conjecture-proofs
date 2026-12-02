import CensusAnchorFrom241664To245760Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom241664To245760
theorem c4608 : batchCheck test 4608 32=true := by decide +kernel
theorem b4608 : (i : ℕ) → (4608 ≤ i) → (i < 4640) → test i=true := batchCheck_ok _ _ _ c4608
theorem c4640 : batchCheck test 4640 32=true := by decide +kernel
theorem b4640 : (i : ℕ) → (4640 ≤ i) → (i < 4672) → test i=true := batchCheck_ok _ _ _ c4640
theorem c4672 : batchCheck test 4672 32=true := by decide +kernel
theorem b4672 : (i : ℕ) → (4672 ≤ i) → (i < 4704) → test i=true := batchCheck_ok _ _ _ c4672
theorem c4704 : batchCheck test 4704 2=true := by decide +kernel
theorem b4704 : (i : ℕ) → (4704 ≤ i) → (i < 4706) → test i=true := batchCheck_ok _ _ _ c4704
end FiroozCount.CensusAnchorFrom241664To245760
