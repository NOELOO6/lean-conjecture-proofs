import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2816 : ∀ i, 2816 ≤ i → i < 2820 → goodRank i=true := batchCheck_ok _ 2816 4 (by decide +kernel)
theorem RankAt2820 : ∀ i, 2820 ≤ i → i < 2824 → goodRank i=true := batchCheck_ok _ 2820 4 (by decide +kernel)
theorem RankAt2824 : ∀ i, 2824 ≤ i → i < 2828 → goodRank i=true := batchCheck_ok _ 2824 4 (by decide +kernel)
theorem RankAt2828 : ∀ i, 2828 ≤ i → i < 2832 → goodRank i=true := batchCheck_ok _ 2828 4 (by decide +kernel)
theorem RankAt2832 : ∀ i, 2832 ≤ i → i < 2836 → goodRank i=true := batchCheck_ok _ 2832 4 (by decide +kernel)
theorem RankAt2836 : ∀ i, 2836 ≤ i → i < 2840 → goodRank i=true := batchCheck_ok _ 2836 4 (by decide +kernel)
theorem RankAt2840 : ∀ i, 2840 ≤ i → i < 2844 → goodRank i=true := batchCheck_ok _ 2840 4 (by decide +kernel)
theorem RankAt2844 : ∀ i, 2844 ≤ i → i < 2848 → goodRank i=true := batchCheck_ok _ 2844 4 (by decide +kernel)
theorem RankAt2848 : ∀ i, 2848 ≤ i → i < 2852 → goodRank i=true := batchCheck_ok _ 2848 4 (by decide +kernel)
theorem RankAt2852 : ∀ i, 2852 ≤ i → i < 2856 → goodRank i=true := batchCheck_ok _ 2852 4 (by decide +kernel)
theorem RankAt2856 : ∀ i, 2856 ≤ i → i < 2860 → goodRank i=true := batchCheck_ok _ 2856 4 (by decide +kernel)
theorem RankAt2860 : ∀ i, 2860 ≤ i → i < 2864 → goodRank i=true := batchCheck_ok _ 2860 4 (by decide +kernel)
theorem RankAt2864 : ∀ i, 2864 ≤ i → i < 2868 → goodRank i=true := batchCheck_ok _ 2864 4 (by decide +kernel)
theorem RankAt2868 : ∀ i, 2868 ≤ i → i < 2872 → goodRank i=true := batchCheck_ok _ 2868 4 (by decide +kernel)
theorem RankAt2872 : ∀ i, 2872 ≤ i → i < 2876 → goodRank i=true := batchCheck_ok _ 2872 4 (by decide +kernel)
theorem RankAt2876 : ∀ i, 2876 ≤ i → i < 2880 → goodRank i=true := batchCheck_ok _ 2876 4 (by decide +kernel)
theorem RankAt2816To2824 : ∀ i, 2816 ≤ i → i < 2824 → goodRank i=true := check_join RankAt2816 RankAt2820
theorem RankAt2824To2832 : ∀ i, 2824 ≤ i → i < 2832 → goodRank i=true := check_join RankAt2824 RankAt2828
theorem RankAt2816To2832 : ∀ i, 2816 ≤ i → i < 2832 → goodRank i=true := check_join RankAt2816To2824 RankAt2824To2832
theorem RankAt2832To2840 : ∀ i, 2832 ≤ i → i < 2840 → goodRank i=true := check_join RankAt2832 RankAt2836
theorem RankAt2840To2848 : ∀ i, 2840 ≤ i → i < 2848 → goodRank i=true := check_join RankAt2840 RankAt2844
theorem RankAt2832To2848 : ∀ i, 2832 ≤ i → i < 2848 → goodRank i=true := check_join RankAt2832To2840 RankAt2840To2848
theorem RankAt2816To2848 : ∀ i, 2816 ≤ i → i < 2848 → goodRank i=true := check_join RankAt2816To2832 RankAt2832To2848
theorem RankAt2848To2856 : ∀ i, 2848 ≤ i → i < 2856 → goodRank i=true := check_join RankAt2848 RankAt2852
theorem RankAt2856To2864 : ∀ i, 2856 ≤ i → i < 2864 → goodRank i=true := check_join RankAt2856 RankAt2860
theorem RankAt2848To2864 : ∀ i, 2848 ≤ i → i < 2864 → goodRank i=true := check_join RankAt2848To2856 RankAt2856To2864
theorem RankAt2864To2872 : ∀ i, 2864 ≤ i → i < 2872 → goodRank i=true := check_join RankAt2864 RankAt2868
theorem RankAt2872To2880 : ∀ i, 2872 ≤ i → i < 2880 → goodRank i=true := check_join RankAt2872 RankAt2876
theorem RankAt2864To2880 : ∀ i, 2864 ≤ i → i < 2880 → goodRank i=true := check_join RankAt2864To2872 RankAt2872To2880
theorem RankAt2848To2880 : ∀ i, 2848 ≤ i → i < 2880 → goodRank i=true := check_join RankAt2848To2864 RankAt2864To2880
theorem RankAt2816To2880 : ∀ i, 2816 ≤ i → i < 2880 → goodRank i=true := check_join RankAt2816To2848 RankAt2848To2880
end FiroozCount.BaseLookups15
