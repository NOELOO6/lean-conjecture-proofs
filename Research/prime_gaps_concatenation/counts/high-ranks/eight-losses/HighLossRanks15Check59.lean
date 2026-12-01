import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c15104 : batchCheck test 15104 32=true := by decide +kernel
theorem b15104 : (i : ℕ) → (15104 ≤ i) → (i < 15136) → test i=true := batchCheck_ok _ _ _ c15104
theorem c15136 : batchCheck test 15136 32=true := by decide +kernel
theorem b15136 : (i : ℕ) → (15136 ≤ i) → (i < 15168) → test i=true := batchCheck_ok _ _ _ c15136
theorem c15168 : batchCheck test 15168 32=true := by decide +kernel
theorem b15168 : (i : ℕ) → (15168 ≤ i) → (i < 15200) → test i=true := batchCheck_ok _ _ _ c15168
theorem c15200 : batchCheck test 15200 32=true := by decide +kernel
theorem b15200 : (i : ℕ) → (15200 ≤ i) → (i < 15232) → test i=true := batchCheck_ok _ _ _ c15200
theorem c15232 : batchCheck test 15232 32=true := by decide +kernel
theorem b15232 : (i : ℕ) → (15232 ≤ i) → (i < 15264) → test i=true := batchCheck_ok _ _ _ c15232
theorem c15264 : batchCheck test 15264 32=true := by decide +kernel
theorem b15264 : (i : ℕ) → (15264 ≤ i) → (i < 15296) → test i=true := batchCheck_ok _ _ _ c15264
theorem c15296 : batchCheck test 15296 32=true := by decide +kernel
theorem b15296 : (i : ℕ) → (15296 ≤ i) → (i < 15328) → test i=true := batchCheck_ok _ _ _ c15296
theorem c15328 : batchCheck test 15328 32=true := by decide +kernel
theorem b15328 : (i : ℕ) → (15328 ≤ i) → (i < 15360) → test i=true := batchCheck_ok _ _ _ c15328
end FiroozCount.HighLossRanks15
