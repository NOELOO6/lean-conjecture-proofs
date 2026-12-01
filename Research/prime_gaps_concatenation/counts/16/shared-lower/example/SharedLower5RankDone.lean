import SharedLower5RankPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem allRank (i : ℕ) (h : i<29) : rankTest i=true := RankAt0To29 i (Nat.zero_le _) h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.allRank
