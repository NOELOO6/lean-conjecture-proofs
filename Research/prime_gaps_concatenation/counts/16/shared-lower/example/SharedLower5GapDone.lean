import SharedLower5GapPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem allGap (i : ℕ) (h : i<185) : gapTest i=true := GapAt0To185 i (Nat.zero_le _) h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.allGap
