import Lmo5FactorLookup
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Lmo5
theorem fc0 : batchCheck ftest 0 128=true := by decide +kernel
theorem fr0 : (i : ℕ) → (0 ≤ i) → (i < 128) → ftest i=true := batchCheck_ok ftest 0 128 fc0
theorem fc128 : batchCheck ftest 128 57=true := by decide +kernel
theorem fr128 : (i : ℕ) → (128 ≤ i) → (i < 185) → ftest i=true := batchCheck_ok ftest 128 57 fc128
end FiroozCount.Lmo5
