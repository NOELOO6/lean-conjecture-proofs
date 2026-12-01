import CensusAnchorFrom32768To36864Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom32768To36864
theorem c1536 : batchCheck test 1536 32=true := by decide +kernel
theorem b1536 : (i : ℕ) → (1536 ≤ i) → (i < 1568) → test i=true := batchCheck_ok _ _ _ c1536
theorem c1568 : batchCheck test 1568 32=true := by decide +kernel
theorem b1568 : (i : ℕ) → (1568 ≤ i) → (i < 1600) → test i=true := batchCheck_ok _ _ _ c1568
theorem c1600 : batchCheck test 1600 10=true := by decide +kernel
theorem b1600 : (i : ℕ) → (1600 ≤ i) → (i < 1610) → test i=true := batchCheck_ok _ _ _ c1600
end FiroozCount.CensusAnchorFrom32768To36864
