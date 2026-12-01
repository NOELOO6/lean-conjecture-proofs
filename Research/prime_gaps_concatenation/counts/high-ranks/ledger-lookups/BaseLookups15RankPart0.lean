import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt0 : ∀ i, 0 ≤ i → i < 4 → goodRank i=true := batchCheck_ok _ 0 4 (by decide +kernel)
theorem RankAt4 : ∀ i, 4 ≤ i → i < 8 → goodRank i=true := batchCheck_ok _ 4 4 (by decide +kernel)
theorem RankAt8 : ∀ i, 8 ≤ i → i < 12 → goodRank i=true := batchCheck_ok _ 8 4 (by decide +kernel)
theorem RankAt12 : ∀ i, 12 ≤ i → i < 16 → goodRank i=true := batchCheck_ok _ 12 4 (by decide +kernel)
theorem RankAt16 : ∀ i, 16 ≤ i → i < 20 → goodRank i=true := batchCheck_ok _ 16 4 (by decide +kernel)
theorem RankAt20 : ∀ i, 20 ≤ i → i < 24 → goodRank i=true := batchCheck_ok _ 20 4 (by decide +kernel)
theorem RankAt24 : ∀ i, 24 ≤ i → i < 28 → goodRank i=true := batchCheck_ok _ 24 4 (by decide +kernel)
theorem RankAt28 : ∀ i, 28 ≤ i → i < 32 → goodRank i=true := batchCheck_ok _ 28 4 (by decide +kernel)
theorem RankAt32 : ∀ i, 32 ≤ i → i < 36 → goodRank i=true := batchCheck_ok _ 32 4 (by decide +kernel)
theorem RankAt36 : ∀ i, 36 ≤ i → i < 40 → goodRank i=true := batchCheck_ok _ 36 4 (by decide +kernel)
theorem RankAt40 : ∀ i, 40 ≤ i → i < 44 → goodRank i=true := batchCheck_ok _ 40 4 (by decide +kernel)
theorem RankAt44 : ∀ i, 44 ≤ i → i < 48 → goodRank i=true := batchCheck_ok _ 44 4 (by decide +kernel)
theorem RankAt48 : ∀ i, 48 ≤ i → i < 52 → goodRank i=true := batchCheck_ok _ 48 4 (by decide +kernel)
theorem RankAt52 : ∀ i, 52 ≤ i → i < 56 → goodRank i=true := batchCheck_ok _ 52 4 (by decide +kernel)
theorem RankAt56 : ∀ i, 56 ≤ i → i < 60 → goodRank i=true := batchCheck_ok _ 56 4 (by decide +kernel)
theorem RankAt60 : ∀ i, 60 ≤ i → i < 64 → goodRank i=true := batchCheck_ok _ 60 4 (by decide +kernel)
theorem RankAt0To8 : ∀ i, 0 ≤ i → i < 8 → goodRank i=true := check_join RankAt0 RankAt4
theorem RankAt8To16 : ∀ i, 8 ≤ i → i < 16 → goodRank i=true := check_join RankAt8 RankAt12
theorem RankAt0To16 : ∀ i, 0 ≤ i → i < 16 → goodRank i=true := check_join RankAt0To8 RankAt8To16
theorem RankAt16To24 : ∀ i, 16 ≤ i → i < 24 → goodRank i=true := check_join RankAt16 RankAt20
theorem RankAt24To32 : ∀ i, 24 ≤ i → i < 32 → goodRank i=true := check_join RankAt24 RankAt28
theorem RankAt16To32 : ∀ i, 16 ≤ i → i < 32 → goodRank i=true := check_join RankAt16To24 RankAt24To32
theorem RankAt0To32 : ∀ i, 0 ≤ i → i < 32 → goodRank i=true := check_join RankAt0To16 RankAt16To32
theorem RankAt32To40 : ∀ i, 32 ≤ i → i < 40 → goodRank i=true := check_join RankAt32 RankAt36
theorem RankAt40To48 : ∀ i, 40 ≤ i → i < 48 → goodRank i=true := check_join RankAt40 RankAt44
theorem RankAt32To48 : ∀ i, 32 ≤ i → i < 48 → goodRank i=true := check_join RankAt32To40 RankAt40To48
theorem RankAt48To56 : ∀ i, 48 ≤ i → i < 56 → goodRank i=true := check_join RankAt48 RankAt52
theorem RankAt56To64 : ∀ i, 56 ≤ i → i < 64 → goodRank i=true := check_join RankAt56 RankAt60
theorem RankAt48To64 : ∀ i, 48 ≤ i → i < 64 → goodRank i=true := check_join RankAt48To56 RankAt56To64
theorem RankAt32To64 : ∀ i, 32 ≤ i → i < 64 → goodRank i=true := check_join RankAt32To48 RankAt48To64
theorem RankAt0To64 : ∀ i, 0 ≤ i → i < 64 → goodRank i=true := check_join RankAt0To32 RankAt32To64
end FiroozCount.BaseLookups15
