import SharedLower5LeafPart0
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem allLeaf (i : ℕ) (h : i<33) : leafTest i=true := LeafAt0To33 i (Nat.zero_le _) h
end FiroozCount.SharedLower5
#print axioms FiroozCount.SharedLower5.allLeaf
