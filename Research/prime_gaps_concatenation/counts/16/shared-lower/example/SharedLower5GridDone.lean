import SharedLower5GridPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem allGrid (i : ℕ) (h : i<1) : gridTest i=true := GridAt0 i (Nat.zero_le _) h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.allGrid
