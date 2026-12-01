import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c17152 : batchCheck test 17152 32=true := by decide +kernel
theorem b17152 : (i : ℕ) → (17152 ≤ i) → (i < 17184) → test i=true := batchCheck_ok _ _ _ c17152
theorem c17184 : batchCheck test 17184 32=true := by decide +kernel
theorem b17184 : (i : ℕ) → (17184 ≤ i) → (i < 17216) → test i=true := batchCheck_ok _ _ _ c17184
theorem c17216 : batchCheck test 17216 32=true := by decide +kernel
theorem b17216 : (i : ℕ) → (17216 ≤ i) → (i < 17248) → test i=true := batchCheck_ok _ _ _ c17216
theorem c17248 : batchCheck test 17248 32=true := by decide +kernel
theorem b17248 : (i : ℕ) → (17248 ≤ i) → (i < 17280) → test i=true := batchCheck_ok _ _ _ c17248
theorem c17280 : batchCheck test 17280 32=true := by decide +kernel
theorem b17280 : (i : ℕ) → (17280 ≤ i) → (i < 17312) → test i=true := batchCheck_ok _ _ _ c17280
theorem c17312 : batchCheck test 17312 32=true := by decide +kernel
theorem b17312 : (i : ℕ) → (17312 ≤ i) → (i < 17344) → test i=true := batchCheck_ok _ _ _ c17312
theorem c17344 : batchCheck test 17344 32=true := by decide +kernel
theorem b17344 : (i : ℕ) → (17344 ≤ i) → (i < 17376) → test i=true := batchCheck_ok _ _ _ c17344
theorem c17376 : batchCheck test 17376 32=true := by decide +kernel
theorem b17376 : (i : ℕ) → (17376 ≤ i) → (i < 17408) → test i=true := batchCheck_ok _ _ _ c17376
end FiroozCount.HighLossRanks15
