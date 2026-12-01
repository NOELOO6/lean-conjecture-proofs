import SieveLedger5Source
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem TerminalAt0 : ∀ i, 0 ≤ i → i < 31 → terminal i=true := batchCheck_ok _ 0 31 (by decide +kernel)
end FiroozCount.SieveLedger5
