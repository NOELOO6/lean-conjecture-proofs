import SharedLower5LeafTest
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem LeafAt0 : ∀ i, 0 ≤ i → i < 16 → leafTest i=true := batchCheck_ok _ 0 16 (by decide +kernel)
theorem LeafAt16 : ∀ i, 16 ≤ i → i < 32 → leafTest i=true := batchCheck_ok _ 16 16 (by decide +kernel)
theorem LeafAt32 : ∀ i, 32 ≤ i → i < 33 → leafTest i=true := batchCheck_ok _ 32 1 (by decide +kernel)
theorem LeafAt16To33 : ∀ i, 16 ≤ i → i < 33 → leafTest i=true := check_join LeafAt16 LeafAt32
theorem LeafAt0To33 : ∀ i, 0 ≤ i → i < 33 → leafTest i=true := check_join LeafAt0 LeafAt16To33
end FiroozCount.SharedLower5
