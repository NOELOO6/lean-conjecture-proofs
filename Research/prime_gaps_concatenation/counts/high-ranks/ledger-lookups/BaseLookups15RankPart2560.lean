import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2560 : ∀ i, 2560 ≤ i → i < 2564 → goodRank i=true := batchCheck_ok _ 2560 4 (by decide +kernel)
theorem RankAt2564 : ∀ i, 2564 ≤ i → i < 2568 → goodRank i=true := batchCheck_ok _ 2564 4 (by decide +kernel)
theorem RankAt2568 : ∀ i, 2568 ≤ i → i < 2572 → goodRank i=true := batchCheck_ok _ 2568 4 (by decide +kernel)
theorem RankAt2572 : ∀ i, 2572 ≤ i → i < 2576 → goodRank i=true := batchCheck_ok _ 2572 4 (by decide +kernel)
theorem RankAt2576 : ∀ i, 2576 ≤ i → i < 2580 → goodRank i=true := batchCheck_ok _ 2576 4 (by decide +kernel)
theorem RankAt2580 : ∀ i, 2580 ≤ i → i < 2584 → goodRank i=true := batchCheck_ok _ 2580 4 (by decide +kernel)
theorem RankAt2584 : ∀ i, 2584 ≤ i → i < 2588 → goodRank i=true := batchCheck_ok _ 2584 4 (by decide +kernel)
theorem RankAt2588 : ∀ i, 2588 ≤ i → i < 2592 → goodRank i=true := batchCheck_ok _ 2588 4 (by decide +kernel)
theorem RankAt2592 : ∀ i, 2592 ≤ i → i < 2596 → goodRank i=true := batchCheck_ok _ 2592 4 (by decide +kernel)
theorem RankAt2596 : ∀ i, 2596 ≤ i → i < 2600 → goodRank i=true := batchCheck_ok _ 2596 4 (by decide +kernel)
theorem RankAt2600 : ∀ i, 2600 ≤ i → i < 2604 → goodRank i=true := batchCheck_ok _ 2600 4 (by decide +kernel)
theorem RankAt2604 : ∀ i, 2604 ≤ i → i < 2608 → goodRank i=true := batchCheck_ok _ 2604 4 (by decide +kernel)
theorem RankAt2608 : ∀ i, 2608 ≤ i → i < 2612 → goodRank i=true := batchCheck_ok _ 2608 4 (by decide +kernel)
theorem RankAt2612 : ∀ i, 2612 ≤ i → i < 2616 → goodRank i=true := batchCheck_ok _ 2612 4 (by decide +kernel)
theorem RankAt2616 : ∀ i, 2616 ≤ i → i < 2620 → goodRank i=true := batchCheck_ok _ 2616 4 (by decide +kernel)
theorem RankAt2620 : ∀ i, 2620 ≤ i → i < 2624 → goodRank i=true := batchCheck_ok _ 2620 4 (by decide +kernel)
theorem RankAt2560To2568 : ∀ i, 2560 ≤ i → i < 2568 → goodRank i=true := check_join RankAt2560 RankAt2564
theorem RankAt2568To2576 : ∀ i, 2568 ≤ i → i < 2576 → goodRank i=true := check_join RankAt2568 RankAt2572
theorem RankAt2560To2576 : ∀ i, 2560 ≤ i → i < 2576 → goodRank i=true := check_join RankAt2560To2568 RankAt2568To2576
theorem RankAt2576To2584 : ∀ i, 2576 ≤ i → i < 2584 → goodRank i=true := check_join RankAt2576 RankAt2580
theorem RankAt2584To2592 : ∀ i, 2584 ≤ i → i < 2592 → goodRank i=true := check_join RankAt2584 RankAt2588
theorem RankAt2576To2592 : ∀ i, 2576 ≤ i → i < 2592 → goodRank i=true := check_join RankAt2576To2584 RankAt2584To2592
theorem RankAt2560To2592 : ∀ i, 2560 ≤ i → i < 2592 → goodRank i=true := check_join RankAt2560To2576 RankAt2576To2592
theorem RankAt2592To2600 : ∀ i, 2592 ≤ i → i < 2600 → goodRank i=true := check_join RankAt2592 RankAt2596
theorem RankAt2600To2608 : ∀ i, 2600 ≤ i → i < 2608 → goodRank i=true := check_join RankAt2600 RankAt2604
theorem RankAt2592To2608 : ∀ i, 2592 ≤ i → i < 2608 → goodRank i=true := check_join RankAt2592To2600 RankAt2600To2608
theorem RankAt2608To2616 : ∀ i, 2608 ≤ i → i < 2616 → goodRank i=true := check_join RankAt2608 RankAt2612
theorem RankAt2616To2624 : ∀ i, 2616 ≤ i → i < 2624 → goodRank i=true := check_join RankAt2616 RankAt2620
theorem RankAt2608To2624 : ∀ i, 2608 ≤ i → i < 2624 → goodRank i=true := check_join RankAt2608To2616 RankAt2616To2624
theorem RankAt2592To2624 : ∀ i, 2592 ≤ i → i < 2624 → goodRank i=true := check_join RankAt2592To2608 RankAt2608To2624
theorem RankAt2560To2624 : ∀ i, 2560 ≤ i → i < 2624 → goodRank i=true := check_join RankAt2560To2592 RankAt2592To2624
end FiroozCount.BaseLookups15
