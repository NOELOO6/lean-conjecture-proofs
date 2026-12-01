import SieveLedger5StepPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem allStep (i : ℕ) (h : i<57) : step i=true := StepAt0 i (Nat.zero_le _) h
end FiroozCount.SieveLedger5
#print axioms FiroozCount.SieveLedger5.allStep
