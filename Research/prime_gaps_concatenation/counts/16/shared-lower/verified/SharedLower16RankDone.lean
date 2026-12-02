import SharedLower16RankJoin1At0
import SharedLower16RankJoin1At64
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower16
theorem RankAt0To1800836 : ∀ i, 0 ≤ i → i < 1800836 → rankTest i=true := check_join RankAt0To1572864 RankAt1572864To1800836
theorem allRank (i : ℕ) (h : i<1800836) : rankTest i=true := RankAt0To1800836 i (Nat.zero_le _) h
end FiroozCount.SharedLower16
#print axioms FiroozCount.SharedLower16.allRank
