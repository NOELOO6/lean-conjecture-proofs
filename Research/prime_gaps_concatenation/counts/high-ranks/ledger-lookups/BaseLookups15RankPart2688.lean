import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2688 : ∀ i, 2688 ≤ i → i < 2692 → goodRank i=true := batchCheck_ok _ 2688 4 (by decide +kernel)
theorem RankAt2692 : ∀ i, 2692 ≤ i → i < 2696 → goodRank i=true := batchCheck_ok _ 2692 4 (by decide +kernel)
theorem RankAt2696 : ∀ i, 2696 ≤ i → i < 2700 → goodRank i=true := batchCheck_ok _ 2696 4 (by decide +kernel)
theorem RankAt2700 : ∀ i, 2700 ≤ i → i < 2704 → goodRank i=true := batchCheck_ok _ 2700 4 (by decide +kernel)
theorem RankAt2704 : ∀ i, 2704 ≤ i → i < 2708 → goodRank i=true := batchCheck_ok _ 2704 4 (by decide +kernel)
theorem RankAt2708 : ∀ i, 2708 ≤ i → i < 2712 → goodRank i=true := batchCheck_ok _ 2708 4 (by decide +kernel)
theorem RankAt2712 : ∀ i, 2712 ≤ i → i < 2716 → goodRank i=true := batchCheck_ok _ 2712 4 (by decide +kernel)
theorem RankAt2716 : ∀ i, 2716 ≤ i → i < 2720 → goodRank i=true := batchCheck_ok _ 2716 4 (by decide +kernel)
theorem RankAt2720 : ∀ i, 2720 ≤ i → i < 2724 → goodRank i=true := batchCheck_ok _ 2720 4 (by decide +kernel)
theorem RankAt2724 : ∀ i, 2724 ≤ i → i < 2728 → goodRank i=true := batchCheck_ok _ 2724 4 (by decide +kernel)
theorem RankAt2728 : ∀ i, 2728 ≤ i → i < 2732 → goodRank i=true := batchCheck_ok _ 2728 4 (by decide +kernel)
theorem RankAt2732 : ∀ i, 2732 ≤ i → i < 2736 → goodRank i=true := batchCheck_ok _ 2732 4 (by decide +kernel)
theorem RankAt2736 : ∀ i, 2736 ≤ i → i < 2740 → goodRank i=true := batchCheck_ok _ 2736 4 (by decide +kernel)
theorem RankAt2740 : ∀ i, 2740 ≤ i → i < 2744 → goodRank i=true := batchCheck_ok _ 2740 4 (by decide +kernel)
theorem RankAt2744 : ∀ i, 2744 ≤ i → i < 2748 → goodRank i=true := batchCheck_ok _ 2744 4 (by decide +kernel)
theorem RankAt2748 : ∀ i, 2748 ≤ i → i < 2752 → goodRank i=true := batchCheck_ok _ 2748 4 (by decide +kernel)
theorem RankAt2688To2696 : ∀ i, 2688 ≤ i → i < 2696 → goodRank i=true := check_join RankAt2688 RankAt2692
theorem RankAt2696To2704 : ∀ i, 2696 ≤ i → i < 2704 → goodRank i=true := check_join RankAt2696 RankAt2700
theorem RankAt2688To2704 : ∀ i, 2688 ≤ i → i < 2704 → goodRank i=true := check_join RankAt2688To2696 RankAt2696To2704
theorem RankAt2704To2712 : ∀ i, 2704 ≤ i → i < 2712 → goodRank i=true := check_join RankAt2704 RankAt2708
theorem RankAt2712To2720 : ∀ i, 2712 ≤ i → i < 2720 → goodRank i=true := check_join RankAt2712 RankAt2716
theorem RankAt2704To2720 : ∀ i, 2704 ≤ i → i < 2720 → goodRank i=true := check_join RankAt2704To2712 RankAt2712To2720
theorem RankAt2688To2720 : ∀ i, 2688 ≤ i → i < 2720 → goodRank i=true := check_join RankAt2688To2704 RankAt2704To2720
theorem RankAt2720To2728 : ∀ i, 2720 ≤ i → i < 2728 → goodRank i=true := check_join RankAt2720 RankAt2724
theorem RankAt2728To2736 : ∀ i, 2728 ≤ i → i < 2736 → goodRank i=true := check_join RankAt2728 RankAt2732
theorem RankAt2720To2736 : ∀ i, 2720 ≤ i → i < 2736 → goodRank i=true := check_join RankAt2720To2728 RankAt2728To2736
theorem RankAt2736To2744 : ∀ i, 2736 ≤ i → i < 2744 → goodRank i=true := check_join RankAt2736 RankAt2740
theorem RankAt2744To2752 : ∀ i, 2744 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2744 RankAt2748
theorem RankAt2736To2752 : ∀ i, 2736 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2736To2744 RankAt2744To2752
theorem RankAt2720To2752 : ∀ i, 2720 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2720To2736 RankAt2736To2752
theorem RankAt2688To2752 : ∀ i, 2688 ≤ i → i < 2752 → goodRank i=true := check_join RankAt2688To2720 RankAt2720To2752
end FiroozCount.BaseLookups15
