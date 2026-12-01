import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c9984 : batchCheck test 9984 32=true := by decide +kernel
theorem b9984 : (i : ℕ) → (9984 ≤ i) → (i < 10016) → test i=true := batchCheck_ok _ _ _ c9984
theorem c10016 : batchCheck test 10016 32=true := by decide +kernel
theorem b10016 : (i : ℕ) → (10016 ≤ i) → (i < 10048) → test i=true := batchCheck_ok _ _ _ c10016
theorem c10048 : batchCheck test 10048 32=true := by decide +kernel
theorem b10048 : (i : ℕ) → (10048 ≤ i) → (i < 10080) → test i=true := batchCheck_ok _ _ _ c10048
theorem c10080 : batchCheck test 10080 32=true := by decide +kernel
theorem b10080 : (i : ℕ) → (10080 ≤ i) → (i < 10112) → test i=true := batchCheck_ok _ _ _ c10080
theorem c10112 : batchCheck test 10112 32=true := by decide +kernel
theorem b10112 : (i : ℕ) → (10112 ≤ i) → (i < 10144) → test i=true := batchCheck_ok _ _ _ c10112
theorem c10144 : batchCheck test 10144 32=true := by decide +kernel
theorem b10144 : (i : ℕ) → (10144 ≤ i) → (i < 10176) → test i=true := batchCheck_ok _ _ _ c10144
theorem c10176 : batchCheck test 10176 32=true := by decide +kernel
theorem b10176 : (i : ℕ) → (10176 ≤ i) → (i < 10208) → test i=true := batchCheck_ok _ _ _ c10176
theorem c10208 : batchCheck test 10208 32=true := by decide +kernel
theorem b10208 : (i : ℕ) → (10208 ≤ i) → (i < 10240) → test i=true := batchCheck_ok _ _ _ c10208
end FiroozCount.PrimeCensusAnchors15
