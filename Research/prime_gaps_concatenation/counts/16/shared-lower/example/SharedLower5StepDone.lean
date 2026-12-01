import SharedLower5StepPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem allStep (i : ℕ) (h : i<62) : step i=true := StepAt0 i (Nat.zero_le _) h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.allStep
