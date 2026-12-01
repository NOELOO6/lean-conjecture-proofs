import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c6144 : batchCheck test 6144 32=true := by decide +kernel
theorem b6144 : (i : ℕ) → (6144 ≤ i) → (i < 6176) → test i=true := batchCheck_ok _ _ _ c6144
theorem c6176 : batchCheck test 6176 32=true := by decide +kernel
theorem b6176 : (i : ℕ) → (6176 ≤ i) → (i < 6208) → test i=true := batchCheck_ok _ _ _ c6176
theorem c6208 : batchCheck test 6208 32=true := by decide +kernel
theorem b6208 : (i : ℕ) → (6208 ≤ i) → (i < 6240) → test i=true := batchCheck_ok _ _ _ c6208
theorem c6240 : batchCheck test 6240 32=true := by decide +kernel
theorem b6240 : (i : ℕ) → (6240 ≤ i) → (i < 6272) → test i=true := batchCheck_ok _ _ _ c6240
theorem c6272 : batchCheck test 6272 32=true := by decide +kernel
theorem b6272 : (i : ℕ) → (6272 ≤ i) → (i < 6304) → test i=true := batchCheck_ok _ _ _ c6272
theorem c6304 : batchCheck test 6304 32=true := by decide +kernel
theorem b6304 : (i : ℕ) → (6304 ≤ i) → (i < 6336) → test i=true := batchCheck_ok _ _ _ c6304
theorem c6336 : batchCheck test 6336 32=true := by decide +kernel
theorem b6336 : (i : ℕ) → (6336 ≤ i) → (i < 6368) → test i=true := batchCheck_ok _ _ _ c6336
theorem c6368 : batchCheck test 6368 32=true := by decide +kernel
theorem b6368 : (i : ℕ) → (6368 ≤ i) → (i < 6400) → test i=true := batchCheck_ok _ _ _ c6368
end FiroozCount.IndependentCubicLeaves15
