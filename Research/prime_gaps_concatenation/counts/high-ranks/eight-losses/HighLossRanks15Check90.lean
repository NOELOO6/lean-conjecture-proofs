import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c23040 : batchCheck test 23040 32=true := by decide +kernel
theorem b23040 : (i : ℕ) → (23040 ≤ i) → (i < 23072) → test i=true := batchCheck_ok _ _ _ c23040
theorem c23072 : batchCheck test 23072 32=true := by decide +kernel
theorem b23072 : (i : ℕ) → (23072 ≤ i) → (i < 23104) → test i=true := batchCheck_ok _ _ _ c23072
theorem c23104 : batchCheck test 23104 32=true := by decide +kernel
theorem b23104 : (i : ℕ) → (23104 ≤ i) → (i < 23136) → test i=true := batchCheck_ok _ _ _ c23104
theorem c23136 : batchCheck test 23136 32=true := by decide +kernel
theorem b23136 : (i : ℕ) → (23136 ≤ i) → (i < 23168) → test i=true := batchCheck_ok _ _ _ c23136
theorem c23168 : batchCheck test 23168 32=true := by decide +kernel
theorem b23168 : (i : ℕ) → (23168 ≤ i) → (i < 23200) → test i=true := batchCheck_ok _ _ _ c23168
theorem c23200 : batchCheck test 23200 32=true := by decide +kernel
theorem b23200 : (i : ℕ) → (23200 ≤ i) → (i < 23232) → test i=true := batchCheck_ok _ _ _ c23200
theorem c23232 : batchCheck test 23232 32=true := by decide +kernel
theorem b23232 : (i : ℕ) → (23232 ≤ i) → (i < 23264) → test i=true := batchCheck_ok _ _ _ c23232
theorem c23264 : batchCheck test 23264 32=true := by decide +kernel
theorem b23264 : (i : ℕ) → (23264 ≤ i) → (i < 23296) → test i=true := batchCheck_ok _ _ _ c23264
end FiroozCount.HighLossRanks15
