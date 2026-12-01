import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2624 : ∀ i, 2624 ≤ i → i < 2628 → goodRank i=true := batchCheck_ok _ 2624 4 (by decide +kernel)
theorem RankAt2628 : ∀ i, 2628 ≤ i → i < 2632 → goodRank i=true := batchCheck_ok _ 2628 4 (by decide +kernel)
theorem RankAt2632 : ∀ i, 2632 ≤ i → i < 2636 → goodRank i=true := batchCheck_ok _ 2632 4 (by decide +kernel)
theorem RankAt2636 : ∀ i, 2636 ≤ i → i < 2640 → goodRank i=true := batchCheck_ok _ 2636 4 (by decide +kernel)
theorem RankAt2640 : ∀ i, 2640 ≤ i → i < 2644 → goodRank i=true := batchCheck_ok _ 2640 4 (by decide +kernel)
theorem RankAt2644 : ∀ i, 2644 ≤ i → i < 2648 → goodRank i=true := batchCheck_ok _ 2644 4 (by decide +kernel)
theorem RankAt2648 : ∀ i, 2648 ≤ i → i < 2652 → goodRank i=true := batchCheck_ok _ 2648 4 (by decide +kernel)
theorem RankAt2652 : ∀ i, 2652 ≤ i → i < 2656 → goodRank i=true := batchCheck_ok _ 2652 4 (by decide +kernel)
theorem RankAt2656 : ∀ i, 2656 ≤ i → i < 2660 → goodRank i=true := batchCheck_ok _ 2656 4 (by decide +kernel)
theorem RankAt2660 : ∀ i, 2660 ≤ i → i < 2664 → goodRank i=true := batchCheck_ok _ 2660 4 (by decide +kernel)
theorem RankAt2664 : ∀ i, 2664 ≤ i → i < 2668 → goodRank i=true := batchCheck_ok _ 2664 4 (by decide +kernel)
theorem RankAt2668 : ∀ i, 2668 ≤ i → i < 2672 → goodRank i=true := batchCheck_ok _ 2668 4 (by decide +kernel)
theorem RankAt2672 : ∀ i, 2672 ≤ i → i < 2676 → goodRank i=true := batchCheck_ok _ 2672 4 (by decide +kernel)
theorem RankAt2676 : ∀ i, 2676 ≤ i → i < 2680 → goodRank i=true := batchCheck_ok _ 2676 4 (by decide +kernel)
theorem RankAt2680 : ∀ i, 2680 ≤ i → i < 2684 → goodRank i=true := batchCheck_ok _ 2680 4 (by decide +kernel)
theorem RankAt2684 : ∀ i, 2684 ≤ i → i < 2688 → goodRank i=true := batchCheck_ok _ 2684 4 (by decide +kernel)
theorem RankAt2624To2632 : ∀ i, 2624 ≤ i → i < 2632 → goodRank i=true := check_join RankAt2624 RankAt2628
theorem RankAt2632To2640 : ∀ i, 2632 ≤ i → i < 2640 → goodRank i=true := check_join RankAt2632 RankAt2636
theorem RankAt2624To2640 : ∀ i, 2624 ≤ i → i < 2640 → goodRank i=true := check_join RankAt2624To2632 RankAt2632To2640
theorem RankAt2640To2648 : ∀ i, 2640 ≤ i → i < 2648 → goodRank i=true := check_join RankAt2640 RankAt2644
theorem RankAt2648To2656 : ∀ i, 2648 ≤ i → i < 2656 → goodRank i=true := check_join RankAt2648 RankAt2652
theorem RankAt2640To2656 : ∀ i, 2640 ≤ i → i < 2656 → goodRank i=true := check_join RankAt2640To2648 RankAt2648To2656
theorem RankAt2624To2656 : ∀ i, 2624 ≤ i → i < 2656 → goodRank i=true := check_join RankAt2624To2640 RankAt2640To2656
theorem RankAt2656To2664 : ∀ i, 2656 ≤ i → i < 2664 → goodRank i=true := check_join RankAt2656 RankAt2660
theorem RankAt2664To2672 : ∀ i, 2664 ≤ i → i < 2672 → goodRank i=true := check_join RankAt2664 RankAt2668
theorem RankAt2656To2672 : ∀ i, 2656 ≤ i → i < 2672 → goodRank i=true := check_join RankAt2656To2664 RankAt2664To2672
theorem RankAt2672To2680 : ∀ i, 2672 ≤ i → i < 2680 → goodRank i=true := check_join RankAt2672 RankAt2676
theorem RankAt2680To2688 : ∀ i, 2680 ≤ i → i < 2688 → goodRank i=true := check_join RankAt2680 RankAt2684
theorem RankAt2672To2688 : ∀ i, 2672 ≤ i → i < 2688 → goodRank i=true := check_join RankAt2672To2680 RankAt2680To2688
theorem RankAt2656To2688 : ∀ i, 2656 ≤ i → i < 2688 → goodRank i=true := check_join RankAt2656To2672 RankAt2672To2688
theorem RankAt2624To2688 : ∀ i, 2624 ≤ i → i < 2688 → goodRank i=true := check_join RankAt2624To2656 RankAt2656To2688
end FiroozCount.BaseLookups15
