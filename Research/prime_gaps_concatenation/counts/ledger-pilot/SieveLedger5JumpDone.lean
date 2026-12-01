import SieveLedger5JumpPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem allJump (i : ℕ) (h : i<57) : jump i=true := JumpAt0To57 i (Nat.zero_le _) h
end FiroozCount.SieveLedger5
#print axioms FiroozCount.SieveLedger5.allJump
