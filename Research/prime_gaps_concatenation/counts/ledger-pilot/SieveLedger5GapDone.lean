import SieveLedger5GapPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem allGap (i : ℕ) (h : i<185) : gapsTest i=true := GapAt0To185 i (Nat.zero_le _) h
end FiroozCount.SieveLedger5
#print axioms FiroozCount.SieveLedger5.allGap
