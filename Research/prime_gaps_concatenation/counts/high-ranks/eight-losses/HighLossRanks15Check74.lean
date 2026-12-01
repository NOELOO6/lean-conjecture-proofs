import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c18944 : batchCheck test 18944 32=true := by decide +kernel
theorem b18944 : (i : ℕ) → (18944 ≤ i) → (i < 18976) → test i=true := batchCheck_ok _ _ _ c18944
theorem c18976 : batchCheck test 18976 32=true := by decide +kernel
theorem b18976 : (i : ℕ) → (18976 ≤ i) → (i < 19008) → test i=true := batchCheck_ok _ _ _ c18976
theorem c19008 : batchCheck test 19008 32=true := by decide +kernel
theorem b19008 : (i : ℕ) → (19008 ≤ i) → (i < 19040) → test i=true := batchCheck_ok _ _ _ c19008
theorem c19040 : batchCheck test 19040 32=true := by decide +kernel
theorem b19040 : (i : ℕ) → (19040 ≤ i) → (i < 19072) → test i=true := batchCheck_ok _ _ _ c19040
theorem c19072 : batchCheck test 19072 32=true := by decide +kernel
theorem b19072 : (i : ℕ) → (19072 ≤ i) → (i < 19104) → test i=true := batchCheck_ok _ _ _ c19072
theorem c19104 : batchCheck test 19104 32=true := by decide +kernel
theorem b19104 : (i : ℕ) → (19104 ≤ i) → (i < 19136) → test i=true := batchCheck_ok _ _ _ c19104
theorem c19136 : batchCheck test 19136 32=true := by decide +kernel
theorem b19136 : (i : ℕ) → (19136 ≤ i) → (i < 19168) → test i=true := batchCheck_ok _ _ _ c19136
theorem c19168 : batchCheck test 19168 32=true := by decide +kernel
theorem b19168 : (i : ℕ) → (19168 ≤ i) → (i < 19200) → test i=true := batchCheck_ok _ _ _ c19168
end FiroozCount.HighLossRanks15
