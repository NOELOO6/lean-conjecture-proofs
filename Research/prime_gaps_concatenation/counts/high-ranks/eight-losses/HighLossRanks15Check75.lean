import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c19200 : batchCheck test 19200 32=true := by decide +kernel
theorem b19200 : (i : ℕ) → (19200 ≤ i) → (i < 19232) → test i=true := batchCheck_ok _ _ _ c19200
theorem c19232 : batchCheck test 19232 32=true := by decide +kernel
theorem b19232 : (i : ℕ) → (19232 ≤ i) → (i < 19264) → test i=true := batchCheck_ok _ _ _ c19232
theorem c19264 : batchCheck test 19264 32=true := by decide +kernel
theorem b19264 : (i : ℕ) → (19264 ≤ i) → (i < 19296) → test i=true := batchCheck_ok _ _ _ c19264
theorem c19296 : batchCheck test 19296 32=true := by decide +kernel
theorem b19296 : (i : ℕ) → (19296 ≤ i) → (i < 19328) → test i=true := batchCheck_ok _ _ _ c19296
theorem c19328 : batchCheck test 19328 32=true := by decide +kernel
theorem b19328 : (i : ℕ) → (19328 ≤ i) → (i < 19360) → test i=true := batchCheck_ok _ _ _ c19328
theorem c19360 : batchCheck test 19360 32=true := by decide +kernel
theorem b19360 : (i : ℕ) → (19360 ≤ i) → (i < 19392) → test i=true := batchCheck_ok _ _ _ c19360
theorem c19392 : batchCheck test 19392 32=true := by decide +kernel
theorem b19392 : (i : ℕ) → (19392 ≤ i) → (i < 19424) → test i=true := batchCheck_ok _ _ _ c19392
theorem c19424 : batchCheck test 19424 32=true := by decide +kernel
theorem b19424 : (i : ℕ) → (19424 ≤ i) → (i < 19456) → test i=true := batchCheck_ok _ _ _ c19424
end FiroozCount.HighLossRanks15
