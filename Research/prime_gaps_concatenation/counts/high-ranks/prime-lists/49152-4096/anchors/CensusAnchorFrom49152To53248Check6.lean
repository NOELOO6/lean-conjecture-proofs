import CensusAnchorFrom49152To53248Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom49152To53248
theorem c1536 : batchCheck test 1536 32=true := by decide +kernel
theorem b1536 : (i : ℕ) → (1536 ≤ i) → (i < 1568) → test i=true := batchCheck_ok _ _ _ c1536
theorem c1568 : batchCheck test 1568 32=true := by decide +kernel
theorem b1568 : (i : ℕ) → (1568 ≤ i) → (i < 1600) → test i=true := batchCheck_ok _ _ _ c1568
theorem c1600 : batchCheck test 1600 32=true := by decide +kernel
theorem b1600 : (i : ℕ) → (1600 ≤ i) → (i < 1632) → test i=true := batchCheck_ok _ _ _ c1600
theorem c1632 : batchCheck test 1632 32=true := by decide +kernel
theorem b1632 : (i : ℕ) → (1632 ≤ i) → (i < 1664) → test i=true := batchCheck_ok _ _ _ c1632
theorem c1664 : batchCheck test 1664 32=true := by decide +kernel
theorem b1664 : (i : ℕ) → (1664 ≤ i) → (i < 1696) → test i=true := batchCheck_ok _ _ _ c1664
theorem c1696 : batchCheck test 1696 17=true := by decide +kernel
theorem b1696 : (i : ℕ) → (1696 ≤ i) → (i < 1713) → test i=true := batchCheck_ok _ _ _ c1696
end FiroozCount.CensusAnchorFrom49152To53248
