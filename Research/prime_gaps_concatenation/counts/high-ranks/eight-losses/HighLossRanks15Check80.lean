import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c20480 : batchCheck test 20480 32=true := by decide +kernel
theorem b20480 : (i : ℕ) → (20480 ≤ i) → (i < 20512) → test i=true := batchCheck_ok _ _ _ c20480
theorem c20512 : batchCheck test 20512 32=true := by decide +kernel
theorem b20512 : (i : ℕ) → (20512 ≤ i) → (i < 20544) → test i=true := batchCheck_ok _ _ _ c20512
theorem c20544 : batchCheck test 20544 32=true := by decide +kernel
theorem b20544 : (i : ℕ) → (20544 ≤ i) → (i < 20576) → test i=true := batchCheck_ok _ _ _ c20544
theorem c20576 : batchCheck test 20576 32=true := by decide +kernel
theorem b20576 : (i : ℕ) → (20576 ≤ i) → (i < 20608) → test i=true := batchCheck_ok _ _ _ c20576
theorem c20608 : batchCheck test 20608 32=true := by decide +kernel
theorem b20608 : (i : ℕ) → (20608 ≤ i) → (i < 20640) → test i=true := batchCheck_ok _ _ _ c20608
theorem c20640 : batchCheck test 20640 32=true := by decide +kernel
theorem b20640 : (i : ℕ) → (20640 ≤ i) → (i < 20672) → test i=true := batchCheck_ok _ _ _ c20640
theorem c20672 : batchCheck test 20672 32=true := by decide +kernel
theorem b20672 : (i : ℕ) → (20672 ≤ i) → (i < 20704) → test i=true := batchCheck_ok _ _ _ c20672
theorem c20704 : batchCheck test 20704 32=true := by decide +kernel
theorem b20704 : (i : ℕ) → (20704 ≤ i) → (i < 20736) → test i=true := batchCheck_ok _ _ _ c20704
end FiroozCount.HighLossRanks15
