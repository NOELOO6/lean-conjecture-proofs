import CensusAnchorFrom114688To118784Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom114688To118784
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
theorem c1696 : batchCheck test 1696 32=true := by decide +kernel
theorem b1696 : (i : ℕ) → (1696 ≤ i) → (i < 1728) → test i=true := batchCheck_ok _ _ _ c1696
theorem c1728 : batchCheck test 1728 32=true := by decide +kernel
theorem b1728 : (i : ℕ) → (1728 ≤ i) → (i < 1760) → test i=true := batchCheck_ok _ _ _ c1728
theorem c1760 : batchCheck test 1760 32=true := by decide +kernel
theorem b1760 : (i : ℕ) → (1760 ≤ i) → (i < 1792) → test i=true := batchCheck_ok _ _ _ c1760
end FiroozCount.CensusAnchorFrom114688To118784
