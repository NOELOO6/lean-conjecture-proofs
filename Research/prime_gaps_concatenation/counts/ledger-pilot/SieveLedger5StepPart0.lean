import SieveLedger5Graph
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem StepAt0 : ∀ i, 0 ≤ i → i < 57 → step i=true := batchCheck_ok _ 0 57 (by decide +kernel)
end FiroozCount.SieveLedger5
