import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2880 : ∀ i, 2880 ≤ i → i < 2884 → goodRank i=true := batchCheck_ok _ 2880 4 (by decide +kernel)
theorem RankAt2884 : ∀ i, 2884 ≤ i → i < 2888 → goodRank i=true := batchCheck_ok _ 2884 4 (by decide +kernel)
theorem RankAt2888 : ∀ i, 2888 ≤ i → i < 2892 → goodRank i=true := batchCheck_ok _ 2888 4 (by decide +kernel)
theorem RankAt2892 : ∀ i, 2892 ≤ i → i < 2896 → goodRank i=true := batchCheck_ok _ 2892 4 (by decide +kernel)
theorem RankAt2896 : ∀ i, 2896 ≤ i → i < 2897 → goodRank i=true := batchCheck_ok _ 2896 1 (by decide +kernel)
theorem RankAt2880To2888 : ∀ i, 2880 ≤ i → i < 2888 → goodRank i=true := check_join RankAt2880 RankAt2884
theorem RankAt2892To2897 : ∀ i, 2892 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2892 RankAt2896
theorem RankAt2888To2897 : ∀ i, 2888 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2888 RankAt2892To2897
theorem RankAt2880To2897 : ∀ i, 2880 ≤ i → i < 2897 → goodRank i=true := check_join RankAt2880To2888 RankAt2888To2897
end FiroozCount.BaseLookups15
