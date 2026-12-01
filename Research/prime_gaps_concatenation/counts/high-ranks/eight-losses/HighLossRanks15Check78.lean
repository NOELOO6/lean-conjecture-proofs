import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c19968 : batchCheck test 19968 32=true := by decide +kernel
theorem b19968 : (i : ℕ) → (19968 ≤ i) → (i < 20000) → test i=true := batchCheck_ok _ _ _ c19968
theorem c20000 : batchCheck test 20000 32=true := by decide +kernel
theorem b20000 : (i : ℕ) → (20000 ≤ i) → (i < 20032) → test i=true := batchCheck_ok _ _ _ c20000
theorem c20032 : batchCheck test 20032 32=true := by decide +kernel
theorem b20032 : (i : ℕ) → (20032 ≤ i) → (i < 20064) → test i=true := batchCheck_ok _ _ _ c20032
theorem c20064 : batchCheck test 20064 32=true := by decide +kernel
theorem b20064 : (i : ℕ) → (20064 ≤ i) → (i < 20096) → test i=true := batchCheck_ok _ _ _ c20064
theorem c20096 : batchCheck test 20096 32=true := by decide +kernel
theorem b20096 : (i : ℕ) → (20096 ≤ i) → (i < 20128) → test i=true := batchCheck_ok _ _ _ c20096
theorem c20128 : batchCheck test 20128 32=true := by decide +kernel
theorem b20128 : (i : ℕ) → (20128 ≤ i) → (i < 20160) → test i=true := batchCheck_ok _ _ _ c20128
theorem c20160 : batchCheck test 20160 32=true := by decide +kernel
theorem b20160 : (i : ℕ) → (20160 ≤ i) → (i < 20192) → test i=true := batchCheck_ok _ _ _ c20160
theorem c20192 : batchCheck test 20192 32=true := by decide +kernel
theorem b20192 : (i : ℕ) → (20192 ≤ i) → (i < 20224) → test i=true := batchCheck_ok _ _ _ c20192
end FiroozCount.HighLossRanks15
