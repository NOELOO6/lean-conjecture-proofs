import SharedLower5RankTest
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem RankAt0 : ∀ i, 0 ≤ i → i < 4 → rankTest i=true := batchCheck_ok _ 0 4 (by decide +kernel)
theorem RankAt4 : ∀ i, 4 ≤ i → i < 8 → rankTest i=true := batchCheck_ok _ 4 4 (by decide +kernel)
theorem RankAt8 : ∀ i, 8 ≤ i → i < 12 → rankTest i=true := batchCheck_ok _ 8 4 (by decide +kernel)
theorem RankAt12 : ∀ i, 12 ≤ i → i < 16 → rankTest i=true := batchCheck_ok _ 12 4 (by decide +kernel)
theorem RankAt16 : ∀ i, 16 ≤ i → i < 20 → rankTest i=true := batchCheck_ok _ 16 4 (by decide +kernel)
theorem RankAt20 : ∀ i, 20 ≤ i → i < 24 → rankTest i=true := batchCheck_ok _ 20 4 (by decide +kernel)
theorem RankAt24 : ∀ i, 24 ≤ i → i < 28 → rankTest i=true := batchCheck_ok _ 24 4 (by decide +kernel)
theorem RankAt28 : ∀ i, 28 ≤ i → i < 29 → rankTest i=true := batchCheck_ok _ 28 1 (by decide +kernel)
theorem RankAt0To8 : ∀ i, 0 ≤ i → i < 8 → rankTest i=true := check_join RankAt0 RankAt4
theorem RankAt8To16 : ∀ i, 8 ≤ i → i < 16 → rankTest i=true := check_join RankAt8 RankAt12
theorem RankAt0To16 : ∀ i, 0 ≤ i → i < 16 → rankTest i=true := check_join RankAt0To8 RankAt8To16
theorem RankAt16To24 : ∀ i, 16 ≤ i → i < 24 → rankTest i=true := check_join RankAt16 RankAt20
theorem RankAt24To29 : ∀ i, 24 ≤ i → i < 29 → rankTest i=true := check_join RankAt24 RankAt28
theorem RankAt16To29 : ∀ i, 16 ≤ i → i < 29 → rankTest i=true := check_join RankAt16To24 RankAt24To29
theorem RankAt0To29 : ∀ i, 0 ≤ i → i < 29 → rankTest i=true := check_join RankAt0To16 RankAt16To29
end FiroozCount.SharedLower5
