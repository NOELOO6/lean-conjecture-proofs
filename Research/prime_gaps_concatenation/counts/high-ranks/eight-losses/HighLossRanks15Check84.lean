import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c21504 : batchCheck test 21504 32=true := by decide +kernel
theorem b21504 : (i : ℕ) → (21504 ≤ i) → (i < 21536) → test i=true := batchCheck_ok _ _ _ c21504
theorem c21536 : batchCheck test 21536 32=true := by decide +kernel
theorem b21536 : (i : ℕ) → (21536 ≤ i) → (i < 21568) → test i=true := batchCheck_ok _ _ _ c21536
theorem c21568 : batchCheck test 21568 32=true := by decide +kernel
theorem b21568 : (i : ℕ) → (21568 ≤ i) → (i < 21600) → test i=true := batchCheck_ok _ _ _ c21568
theorem c21600 : batchCheck test 21600 32=true := by decide +kernel
theorem b21600 : (i : ℕ) → (21600 ≤ i) → (i < 21632) → test i=true := batchCheck_ok _ _ _ c21600
theorem c21632 : batchCheck test 21632 32=true := by decide +kernel
theorem b21632 : (i : ℕ) → (21632 ≤ i) → (i < 21664) → test i=true := batchCheck_ok _ _ _ c21632
theorem c21664 : batchCheck test 21664 32=true := by decide +kernel
theorem b21664 : (i : ℕ) → (21664 ≤ i) → (i < 21696) → test i=true := batchCheck_ok _ _ _ c21664
theorem c21696 : batchCheck test 21696 32=true := by decide +kernel
theorem b21696 : (i : ℕ) → (21696 ≤ i) → (i < 21728) → test i=true := batchCheck_ok _ _ _ c21696
theorem c21728 : batchCheck test 21728 32=true := by decide +kernel
theorem b21728 : (i : ℕ) → (21728 ≤ i) → (i < 21760) → test i=true := batchCheck_ok _ _ _ c21728
end FiroozCount.HighLossRanks15
