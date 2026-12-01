import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2752 : ∀ i, 2752 ≤ i → i < 2756 → goodRank i=true := batchCheck_ok _ 2752 4 (by decide +kernel)
theorem RankAt2756 : ∀ i, 2756 ≤ i → i < 2760 → goodRank i=true := batchCheck_ok _ 2756 4 (by decide +kernel)
theorem RankAt2760 : ∀ i, 2760 ≤ i → i < 2764 → goodRank i=true := batchCheck_ok _ 2760 4 (by decide +kernel)
theorem RankAt2764 : ∀ i, 2764 ≤ i → i < 2768 → goodRank i=true := batchCheck_ok _ 2764 4 (by decide +kernel)
theorem RankAt2768 : ∀ i, 2768 ≤ i → i < 2772 → goodRank i=true := batchCheck_ok _ 2768 4 (by decide +kernel)
theorem RankAt2772 : ∀ i, 2772 ≤ i → i < 2776 → goodRank i=true := batchCheck_ok _ 2772 4 (by decide +kernel)
theorem RankAt2776 : ∀ i, 2776 ≤ i → i < 2780 → goodRank i=true := batchCheck_ok _ 2776 4 (by decide +kernel)
theorem RankAt2780 : ∀ i, 2780 ≤ i → i < 2784 → goodRank i=true := batchCheck_ok _ 2780 4 (by decide +kernel)
theorem RankAt2784 : ∀ i, 2784 ≤ i → i < 2788 → goodRank i=true := batchCheck_ok _ 2784 4 (by decide +kernel)
theorem RankAt2788 : ∀ i, 2788 ≤ i → i < 2792 → goodRank i=true := batchCheck_ok _ 2788 4 (by decide +kernel)
theorem RankAt2792 : ∀ i, 2792 ≤ i → i < 2796 → goodRank i=true := batchCheck_ok _ 2792 4 (by decide +kernel)
theorem RankAt2796 : ∀ i, 2796 ≤ i → i < 2800 → goodRank i=true := batchCheck_ok _ 2796 4 (by decide +kernel)
theorem RankAt2800 : ∀ i, 2800 ≤ i → i < 2804 → goodRank i=true := batchCheck_ok _ 2800 4 (by decide +kernel)
theorem RankAt2804 : ∀ i, 2804 ≤ i → i < 2808 → goodRank i=true := batchCheck_ok _ 2804 4 (by decide +kernel)
theorem RankAt2808 : ∀ i, 2808 ≤ i → i < 2812 → goodRank i=true := batchCheck_ok _ 2808 4 (by decide +kernel)
theorem RankAt2812 : ∀ i, 2812 ≤ i → i < 2816 → goodRank i=true := batchCheck_ok _ 2812 4 (by decide +kernel)
theorem RankAt2752To2760 : ∀ i, 2752 ≤ i → i < 2760 → goodRank i=true := check_join RankAt2752 RankAt2756
theorem RankAt2760To2768 : ∀ i, 2760 ≤ i → i < 2768 → goodRank i=true := check_join RankAt2760 RankAt2764
theorem RankAt2752To2768 : ∀ i, 2752 ≤ i → i < 2768 → goodRank i=true := check_join RankAt2752To2760 RankAt2760To2768
theorem RankAt2768To2776 : ∀ i, 2768 ≤ i → i < 2776 → goodRank i=true := check_join RankAt2768 RankAt2772
theorem RankAt2776To2784 : ∀ i, 2776 ≤ i → i < 2784 → goodRank i=true := check_join RankAt2776 RankAt2780
theorem RankAt2768To2784 : ∀ i, 2768 ≤ i → i < 2784 → goodRank i=true := check_join RankAt2768To2776 RankAt2776To2784
theorem RankAt2752To2784 : ∀ i, 2752 ≤ i → i < 2784 → goodRank i=true := check_join RankAt2752To2768 RankAt2768To2784
theorem RankAt2784To2792 : ∀ i, 2784 ≤ i → i < 2792 → goodRank i=true := check_join RankAt2784 RankAt2788
theorem RankAt2792To2800 : ∀ i, 2792 ≤ i → i < 2800 → goodRank i=true := check_join RankAt2792 RankAt2796
theorem RankAt2784To2800 : ∀ i, 2784 ≤ i → i < 2800 → goodRank i=true := check_join RankAt2784To2792 RankAt2792To2800
theorem RankAt2800To2808 : ∀ i, 2800 ≤ i → i < 2808 → goodRank i=true := check_join RankAt2800 RankAt2804
theorem RankAt2808To2816 : ∀ i, 2808 ≤ i → i < 2816 → goodRank i=true := check_join RankAt2808 RankAt2812
theorem RankAt2800To2816 : ∀ i, 2800 ≤ i → i < 2816 → goodRank i=true := check_join RankAt2800To2808 RankAt2808To2816
theorem RankAt2784To2816 : ∀ i, 2784 ≤ i → i < 2816 → goodRank i=true := check_join RankAt2784To2800 RankAt2800To2816
theorem RankAt2752To2816 : ∀ i, 2752 ≤ i → i < 2816 → goodRank i=true := check_join RankAt2752To2784 RankAt2784To2816
end FiroozCount.BaseLookups15
