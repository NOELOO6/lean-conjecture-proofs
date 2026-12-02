import CensusAnchorFrom176128To180224Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom176128To180224
theorem c3072 : batchCheck test 3072 32=true := by decide +kernel
theorem b3072 : (i : ℕ) → (3072 ≤ i) → (i < 3104) → test i=true := batchCheck_ok _ _ _ c3072
theorem c3104 : batchCheck test 3104 32=true := by decide +kernel
theorem b3104 : (i : ℕ) → (3104 ≤ i) → (i < 3136) → test i=true := batchCheck_ok _ _ _ c3104
theorem c3136 : batchCheck test 3136 32=true := by decide +kernel
theorem b3136 : (i : ℕ) → (3136 ≤ i) → (i < 3168) → test i=true := batchCheck_ok _ _ _ c3136
theorem c3168 : batchCheck test 3168 32=true := by decide +kernel
theorem b3168 : (i : ℕ) → (3168 ≤ i) → (i < 3200) → test i=true := batchCheck_ok _ _ _ c3168
theorem c3200 : batchCheck test 3200 1=true := by decide +kernel
theorem b3200 : (i : ℕ) → (3200 ≤ i) → (i < 3201) → test i=true := batchCheck_ok _ _ _ c3200
end FiroozCount.CensusAnchorFrom176128To180224
