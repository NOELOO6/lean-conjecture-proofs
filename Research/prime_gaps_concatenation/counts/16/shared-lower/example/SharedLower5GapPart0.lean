import SharedLower5GapTest
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem GapAt0 : ∀ i, 0 ≤ i → i < 64 → gapTest i=true := batchCheck_ok _ 0 64 (by decide +kernel)
theorem GapAt64 : ∀ i, 64 ≤ i → i < 128 → gapTest i=true := batchCheck_ok _ 64 64 (by decide +kernel)
theorem GapAt128 : ∀ i, 128 ≤ i → i < 185 → gapTest i=true := batchCheck_ok _ 128 57 (by decide +kernel)
theorem GapAt64To185 : ∀ i, 64 ≤ i → i < 185 → gapTest i=true := check_join GapAt64 GapAt128
theorem GapAt0To185 : ∀ i, 0 ≤ i → i < 185 → gapTest i=true := check_join GapAt0 GapAt64To185
end FiroozCount.SharedLower5
