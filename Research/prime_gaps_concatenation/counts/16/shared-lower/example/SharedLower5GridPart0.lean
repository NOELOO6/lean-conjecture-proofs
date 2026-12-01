import SharedLower5GridTest
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem GridAt0 : ∀ i, 0 ≤ i → i < 1 → gridTest i=true := batchCheck_ok _ 0 1 (by decide +kernel)
end FiroozCount.SharedLower5
