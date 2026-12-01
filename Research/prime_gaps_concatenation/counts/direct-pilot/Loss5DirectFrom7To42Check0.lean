import Loss5DirectFrom7To42Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Loss5DirectFrom7To42
theorem c0 : batchCheck test 0 27=true := by decide +kernel
theorem b0 : (i : ℕ) → (0 ≤ i) → (i < 27) → test i=true := batchCheck_ok _ _ _ c0
end FiroozCount.Loss5DirectFrom7To42
