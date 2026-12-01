import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c17920 : batchCheck test 17920 32=true := by decide +kernel
theorem b17920 : (i : ℕ) → (17920 ≤ i) → (i < 17952) → test i=true := batchCheck_ok _ _ _ c17920
theorem c17952 : batchCheck test 17952 32=true := by decide +kernel
theorem b17952 : (i : ℕ) → (17952 ≤ i) → (i < 17984) → test i=true := batchCheck_ok _ _ _ c17952
theorem c17984 : batchCheck test 17984 32=true := by decide +kernel
theorem b17984 : (i : ℕ) → (17984 ≤ i) → (i < 18016) → test i=true := batchCheck_ok _ _ _ c17984
theorem c18016 : batchCheck test 18016 32=true := by decide +kernel
theorem b18016 : (i : ℕ) → (18016 ≤ i) → (i < 18048) → test i=true := batchCheck_ok _ _ _ c18016
theorem c18048 : batchCheck test 18048 32=true := by decide +kernel
theorem b18048 : (i : ℕ) → (18048 ≤ i) → (i < 18080) → test i=true := batchCheck_ok _ _ _ c18048
theorem c18080 : batchCheck test 18080 32=true := by decide +kernel
theorem b18080 : (i : ℕ) → (18080 ≤ i) → (i < 18112) → test i=true := batchCheck_ok _ _ _ c18080
theorem c18112 : batchCheck test 18112 32=true := by decide +kernel
theorem b18112 : (i : ℕ) → (18112 ≤ i) → (i < 18144) → test i=true := batchCheck_ok _ _ _ c18112
theorem c18144 : batchCheck test 18144 32=true := by decide +kernel
theorem b18144 : (i : ℕ) → (18144 ≤ i) → (i < 18176) → test i=true := batchCheck_ok _ _ _ c18144
end FiroozCount.HighLossRanks15
