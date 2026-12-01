import BaseLookups15PredecessorsJoin0At0
import BaseLookups15PredecessorsJoin0At64
import BaseLookups15PredecessorsJoin0At128
import BaseLookups15PredecessorsJoin0At192
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt0To262144 : ∀ i, 0 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt0To131072 PredecessorsAt131072To262144
theorem PredecessorsAt262144To400001 : ∀ i, 262144 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt262144To393216 PredecessorsAt393216To400001
theorem PredecessorsAt0To400001 : ∀ i, 0 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt0To262144 PredecessorsAt262144To400001
theorem allPredecessors (i : ℕ) (h : i<400001) : goodGap i=true := PredecessorsAt0To400001 i (Nat.zero_le _) h
end FiroozCount.BaseLookups15
#print axioms FiroozCount.BaseLookups15.allPredecessors
