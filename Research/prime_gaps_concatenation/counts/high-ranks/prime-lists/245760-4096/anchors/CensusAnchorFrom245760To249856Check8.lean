import CensusAnchorFrom245760To249856Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom245760To249856
theorem c2048 : batchCheck test 2048 32=true := by decide +kernel
theorem b2048 : (i : ℕ) → (2048 ≤ i) → (i < 2080) → test i=true := batchCheck_ok _ _ _ c2048
theorem c2080 : batchCheck test 2080 32=true := by decide +kernel
theorem b2080 : (i : ℕ) → (2080 ≤ i) → (i < 2112) → test i=true := batchCheck_ok _ _ _ c2080
theorem c2112 : batchCheck test 2112 32=true := by decide +kernel
theorem b2112 : (i : ℕ) → (2112 ≤ i) → (i < 2144) → test i=true := batchCheck_ok _ _ _ c2112
theorem c2144 : batchCheck test 2144 32=true := by decide +kernel
theorem b2144 : (i : ℕ) → (2144 ≤ i) → (i < 2176) → test i=true := batchCheck_ok _ _ _ c2144
theorem c2176 : batchCheck test 2176 32=true := by decide +kernel
theorem b2176 : (i : ℕ) → (2176 ≤ i) → (i < 2208) → test i=true := batchCheck_ok _ _ _ c2176
theorem c2208 : batchCheck test 2208 32=true := by decide +kernel
theorem b2208 : (i : ℕ) → (2208 ≤ i) → (i < 2240) → test i=true := batchCheck_ok _ _ _ c2208
theorem c2240 : batchCheck test 2240 32=true := by decide +kernel
theorem b2240 : (i : ℕ) → (2240 ≤ i) → (i < 2272) → test i=true := batchCheck_ok _ _ _ c2240
theorem c2272 : batchCheck test 2272 32=true := by decide +kernel
theorem b2272 : (i : ℕ) → (2272 ≤ i) → (i < 2304) → test i=true := batchCheck_ok _ _ _ c2272
end FiroozCount.CensusAnchorFrom245760To249856
