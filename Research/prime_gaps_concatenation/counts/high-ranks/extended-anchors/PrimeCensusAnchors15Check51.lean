import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c13056 : batchCheck test 13056 32=true := by decide +kernel
theorem b13056 : (i : ℕ) → (13056 ≤ i) → (i < 13088) → test i=true := batchCheck_ok _ _ _ c13056
theorem c13088 : batchCheck test 13088 32=true := by decide +kernel
theorem b13088 : (i : ℕ) → (13088 ≤ i) → (i < 13120) → test i=true := batchCheck_ok _ _ _ c13088
theorem c13120 : batchCheck test 13120 32=true := by decide +kernel
theorem b13120 : (i : ℕ) → (13120 ≤ i) → (i < 13152) → test i=true := batchCheck_ok _ _ _ c13120
theorem c13152 : batchCheck test 13152 32=true := by decide +kernel
theorem b13152 : (i : ℕ) → (13152 ≤ i) → (i < 13184) → test i=true := batchCheck_ok _ _ _ c13152
theorem c13184 : batchCheck test 13184 32=true := by decide +kernel
theorem b13184 : (i : ℕ) → (13184 ≤ i) → (i < 13216) → test i=true := batchCheck_ok _ _ _ c13184
theorem c13216 : batchCheck test 13216 32=true := by decide +kernel
theorem b13216 : (i : ℕ) → (13216 ≤ i) → (i < 13248) → test i=true := batchCheck_ok _ _ _ c13216
theorem c13248 : batchCheck test 13248 32=true := by decide +kernel
theorem b13248 : (i : ℕ) → (13248 ≤ i) → (i < 13280) → test i=true := batchCheck_ok _ _ _ c13248
theorem c13280 : batchCheck test 13280 32=true := by decide +kernel
theorem b13280 : (i : ℕ) → (13280 ≤ i) → (i < 13312) → test i=true := batchCheck_ok _ _ _ c13280
end FiroozCount.PrimeCensusAnchors15
