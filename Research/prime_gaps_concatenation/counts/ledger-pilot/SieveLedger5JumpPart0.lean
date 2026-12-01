import SieveLedger5Source
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem JumpAt0 : ∀ i, 0 ≤ i → i < 32 → jump i=true := batchCheck_ok _ 0 32 (by decide +kernel)
theorem JumpAt32 : ∀ i, 32 ≤ i → i < 57 → jump i=true := batchCheck_ok _ 32 25 (by decide +kernel)
theorem JumpAt0To57 : ∀ i, 0 ≤ i → i < 57 → jump i=true := check_join JumpAt0 JumpAt32
end FiroozCount.SieveLedger5
