import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c6400 : batchCheck test 6400 32=true := by decide +kernel
theorem b6400 : (i : ℕ) → (6400 ≤ i) → (i < 6432) → test i=true := batchCheck_ok _ _ _ c6400
theorem c6432 : batchCheck test 6432 32=true := by decide +kernel
theorem b6432 : (i : ℕ) → (6432 ≤ i) → (i < 6464) → test i=true := batchCheck_ok _ _ _ c6432
theorem c6464 : batchCheck test 6464 32=true := by decide +kernel
theorem b6464 : (i : ℕ) → (6464 ≤ i) → (i < 6496) → test i=true := batchCheck_ok _ _ _ c6464
theorem c6496 : batchCheck test 6496 32=true := by decide +kernel
theorem b6496 : (i : ℕ) → (6496 ≤ i) → (i < 6528) → test i=true := batchCheck_ok _ _ _ c6496
theorem c6528 : batchCheck test 6528 32=true := by decide +kernel
theorem b6528 : (i : ℕ) → (6528 ≤ i) → (i < 6560) → test i=true := batchCheck_ok _ _ _ c6528
theorem c6560 : batchCheck test 6560 32=true := by decide +kernel
theorem b6560 : (i : ℕ) → (6560 ≤ i) → (i < 6592) → test i=true := batchCheck_ok _ _ _ c6560
theorem c6592 : batchCheck test 6592 32=true := by decide +kernel
theorem b6592 : (i : ℕ) → (6592 ≤ i) → (i < 6624) → test i=true := batchCheck_ok _ _ _ c6592
theorem c6624 : batchCheck test 6624 32=true := by decide +kernel
theorem b6624 : (i : ℕ) → (6624 ≤ i) → (i < 6656) → test i=true := batchCheck_ok _ _ _ c6624
end FiroozCount.IndependentCubicLeaves15
