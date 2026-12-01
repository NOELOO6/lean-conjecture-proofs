import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c15872 : batchCheck test 15872 32=true := by decide +kernel
theorem b15872 : (i : ℕ) → (15872 ≤ i) → (i < 15904) → test i=true := batchCheck_ok _ _ _ c15872
theorem c15904 : batchCheck test 15904 32=true := by decide +kernel
theorem b15904 : (i : ℕ) → (15904 ≤ i) → (i < 15936) → test i=true := batchCheck_ok _ _ _ c15904
theorem c15936 : batchCheck test 15936 32=true := by decide +kernel
theorem b15936 : (i : ℕ) → (15936 ≤ i) → (i < 15968) → test i=true := batchCheck_ok _ _ _ c15936
theorem c15968 : batchCheck test 15968 32=true := by decide +kernel
theorem b15968 : (i : ℕ) → (15968 ≤ i) → (i < 16000) → test i=true := batchCheck_ok _ _ _ c15968
theorem c16000 : batchCheck test 16000 32=true := by decide +kernel
theorem b16000 : (i : ℕ) → (16000 ≤ i) → (i < 16032) → test i=true := batchCheck_ok _ _ _ c16000
theorem c16032 : batchCheck test 16032 32=true := by decide +kernel
theorem b16032 : (i : ℕ) → (16032 ≤ i) → (i < 16064) → test i=true := batchCheck_ok _ _ _ c16032
theorem c16064 : batchCheck test 16064 32=true := by decide +kernel
theorem b16064 : (i : ℕ) → (16064 ≤ i) → (i < 16096) → test i=true := batchCheck_ok _ _ _ c16064
theorem c16096 : batchCheck test 16096 32=true := by decide +kernel
theorem b16096 : (i : ℕ) → (16096 ≤ i) → (i < 16128) → test i=true := batchCheck_ok _ _ _ c16096
end FiroozCount.HighLossRanks15
