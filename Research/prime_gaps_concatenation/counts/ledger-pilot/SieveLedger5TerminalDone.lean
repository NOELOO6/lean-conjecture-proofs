import SieveLedger5TerminalPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem allTerminal (i : ℕ) (h : i<31) : terminal i=true := TerminalAt0 i (Nat.zero_le _) h
end FiroozCount.SieveLedger5
#print axioms FiroozCount.SieveLedger5.allTerminal
