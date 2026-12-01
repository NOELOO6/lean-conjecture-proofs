import SieveLedger5Source
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem GapAt0 : ∀ i, 0 ≤ i → i < 96 → gapsTest i=true := batchCheck_ok _ 0 96 (by decide +kernel)
theorem GapAt96 : ∀ i, 96 ≤ i → i < 185 → gapsTest i=true := batchCheck_ok _ 96 89 (by decide +kernel)
theorem GapAt0To185 : ∀ i, 0 ≤ i → i < 185 → gapsTest i=true := check_join GapAt0 GapAt96
end FiroozCount.SieveLedger5
