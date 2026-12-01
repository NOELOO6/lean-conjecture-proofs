import IndependentCubicLeaves15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.IndependentCubicLeaves15
theorem c6912 : batchCheck test 6912 32=true := by decide +kernel
theorem b6912 : (i : ℕ) → (6912 ≤ i) → (i < 6944) → test i=true := batchCheck_ok _ _ _ c6912
theorem c6944 : batchCheck test 6944 32=true := by decide +kernel
theorem b6944 : (i : ℕ) → (6944 ≤ i) → (i < 6976) → test i=true := batchCheck_ok _ _ _ c6944
theorem c6976 : batchCheck test 6976 32=true := by decide +kernel
theorem b6976 : (i : ℕ) → (6976 ≤ i) → (i < 7008) → test i=true := batchCheck_ok _ _ _ c6976
theorem c7008 : batchCheck test 7008 32=true := by decide +kernel
theorem b7008 : (i : ℕ) → (7008 ≤ i) → (i < 7040) → test i=true := batchCheck_ok _ _ _ c7008
theorem c7040 : batchCheck test 7040 32=true := by decide +kernel
theorem b7040 : (i : ℕ) → (7040 ≤ i) → (i < 7072) → test i=true := batchCheck_ok _ _ _ c7040
theorem c7072 : batchCheck test 7072 32=true := by decide +kernel
theorem b7072 : (i : ℕ) → (7072 ≤ i) → (i < 7104) → test i=true := batchCheck_ok _ _ _ c7072
theorem c7104 : batchCheck test 7104 32=true := by decide +kernel
theorem b7104 : (i : ℕ) → (7104 ≤ i) → (i < 7136) → test i=true := batchCheck_ok _ _ _ c7104
theorem c7136 : batchCheck test 7136 32=true := by decide +kernel
theorem b7136 : (i : ℕ) → (7136 ≤ i) → (i < 7168) → test i=true := batchCheck_ok _ _ _ c7136
end FiroozCount.IndependentCubicLeaves15
