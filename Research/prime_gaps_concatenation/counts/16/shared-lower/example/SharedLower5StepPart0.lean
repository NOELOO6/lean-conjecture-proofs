import SharedLower5Graph
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem StepAt0 : ∀ i, 0 ≤ i → i < 62 → step i=true := batchCheck_ok _ 0 62 (by decide +kernel)
end FiroozCount.SharedLower5
