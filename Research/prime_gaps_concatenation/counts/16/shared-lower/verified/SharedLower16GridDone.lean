import SharedLower16GridJoin1At0
import SharedLower16GridJoin1At64
import SharedLower16GridJoin1At128
import SharedLower16GridJoin1At192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower16
theorem GridAt0To524288 : ∀ i, 0 ≤ i → i < 524288 → gridTest i=true := check_join GridAt0To262144 GridAt262144To524288
theorem GridAt524288To979165 : ∀ i, 524288 ≤ i → i < 979165 → gridTest i=true := check_join GridAt524288To786432 GridAt786432To979165
theorem GridAt0To979165 : ∀ i, 0 ≤ i → i < 979165 → gridTest i=true := check_join GridAt0To524288 GridAt524288To979165
theorem allGrid (i : ℕ) (h : i<979165) : gridTest i=true := GridAt0To979165 i (Nat.zero_le _) h
end FiroozCount.SharedLower16
#print axioms FiroozCount.SharedLower16.allGrid
