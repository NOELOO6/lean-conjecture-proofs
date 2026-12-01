import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c18176 : batchCheck test 18176 32=true := by decide +kernel
theorem b18176 : (i : ℕ) → (18176 ≤ i) → (i < 18208) → test i=true := batchCheck_ok _ _ _ c18176
theorem c18208 : batchCheck test 18208 32=true := by decide +kernel
theorem b18208 : (i : ℕ) → (18208 ≤ i) → (i < 18240) → test i=true := batchCheck_ok _ _ _ c18208
theorem c18240 : batchCheck test 18240 32=true := by decide +kernel
theorem b18240 : (i : ℕ) → (18240 ≤ i) → (i < 18272) → test i=true := batchCheck_ok _ _ _ c18240
theorem c18272 : batchCheck test 18272 32=true := by decide +kernel
theorem b18272 : (i : ℕ) → (18272 ≤ i) → (i < 18304) → test i=true := batchCheck_ok _ _ _ c18272
theorem c18304 : batchCheck test 18304 32=true := by decide +kernel
theorem b18304 : (i : ℕ) → (18304 ≤ i) → (i < 18336) → test i=true := batchCheck_ok _ _ _ c18304
theorem c18336 : batchCheck test 18336 32=true := by decide +kernel
theorem b18336 : (i : ℕ) → (18336 ≤ i) → (i < 18368) → test i=true := batchCheck_ok _ _ _ c18336
theorem c18368 : batchCheck test 18368 32=true := by decide +kernel
theorem b18368 : (i : ℕ) → (18368 ≤ i) → (i < 18400) → test i=true := batchCheck_ok _ _ _ c18368
theorem c18400 : batchCheck test 18400 32=true := by decide +kernel
theorem b18400 : (i : ℕ) → (18400 ≤ i) → (i < 18432) → test i=true := batchCheck_ok _ _ _ c18400
end FiroozCount.HighLossRanks15
