import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c13824 : batchCheck test 13824 32=true := by decide +kernel
theorem b13824 : (i : ℕ) → (13824 ≤ i) → (i < 13856) → test i=true := batchCheck_ok _ _ _ c13824
theorem c13856 : batchCheck test 13856 32=true := by decide +kernel
theorem b13856 : (i : ℕ) → (13856 ≤ i) → (i < 13888) → test i=true := batchCheck_ok _ _ _ c13856
theorem c13888 : batchCheck test 13888 32=true := by decide +kernel
theorem b13888 : (i : ℕ) → (13888 ≤ i) → (i < 13920) → test i=true := batchCheck_ok _ _ _ c13888
theorem c13920 : batchCheck test 13920 32=true := by decide +kernel
theorem b13920 : (i : ℕ) → (13920 ≤ i) → (i < 13952) → test i=true := batchCheck_ok _ _ _ c13920
theorem c13952 : batchCheck test 13952 32=true := by decide +kernel
theorem b13952 : (i : ℕ) → (13952 ≤ i) → (i < 13984) → test i=true := batchCheck_ok _ _ _ c13952
theorem c13984 : batchCheck test 13984 32=true := by decide +kernel
theorem b13984 : (i : ℕ) → (13984 ≤ i) → (i < 14016) → test i=true := batchCheck_ok _ _ _ c13984
theorem c14016 : batchCheck test 14016 32=true := by decide +kernel
theorem b14016 : (i : ℕ) → (14016 ≤ i) → (i < 14048) → test i=true := batchCheck_ok _ _ _ c14016
theorem c14048 : batchCheck test 14048 32=true := by decide +kernel
theorem b14048 : (i : ℕ) → (14048 ≤ i) → (i < 14080) → test i=true := batchCheck_ok _ _ _ c14048
end FiroozCount.PrimeCensusAnchors15
