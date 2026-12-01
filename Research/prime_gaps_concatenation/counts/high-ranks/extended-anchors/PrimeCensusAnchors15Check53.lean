import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c13568 : batchCheck test 13568 32=true := by decide +kernel
theorem b13568 : (i : ℕ) → (13568 ≤ i) → (i < 13600) → test i=true := batchCheck_ok _ _ _ c13568
theorem c13600 : batchCheck test 13600 32=true := by decide +kernel
theorem b13600 : (i : ℕ) → (13600 ≤ i) → (i < 13632) → test i=true := batchCheck_ok _ _ _ c13600
theorem c13632 : batchCheck test 13632 32=true := by decide +kernel
theorem b13632 : (i : ℕ) → (13632 ≤ i) → (i < 13664) → test i=true := batchCheck_ok _ _ _ c13632
theorem c13664 : batchCheck test 13664 32=true := by decide +kernel
theorem b13664 : (i : ℕ) → (13664 ≤ i) → (i < 13696) → test i=true := batchCheck_ok _ _ _ c13664
theorem c13696 : batchCheck test 13696 32=true := by decide +kernel
theorem b13696 : (i : ℕ) → (13696 ≤ i) → (i < 13728) → test i=true := batchCheck_ok _ _ _ c13696
theorem c13728 : batchCheck test 13728 32=true := by decide +kernel
theorem b13728 : (i : ℕ) → (13728 ≤ i) → (i < 13760) → test i=true := batchCheck_ok _ _ _ c13728
theorem c13760 : batchCheck test 13760 32=true := by decide +kernel
theorem b13760 : (i : ℕ) → (13760 ≤ i) → (i < 13792) → test i=true := batchCheck_ok _ _ _ c13760
theorem c13792 : batchCheck test 13792 32=true := by decide +kernel
theorem b13792 : (i : ℕ) → (13792 ≤ i) → (i < 13824) → test i=true := batchCheck_ok _ _ _ c13792
end FiroozCount.PrimeCensusAnchors15
