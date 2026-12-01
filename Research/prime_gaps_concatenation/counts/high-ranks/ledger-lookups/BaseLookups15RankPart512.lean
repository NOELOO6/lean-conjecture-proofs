import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt512 : ∀ i, 512 ≤ i → i < 516 → goodRank i=true := batchCheck_ok _ 512 4 (by decide +kernel)
theorem RankAt516 : ∀ i, 516 ≤ i → i < 520 → goodRank i=true := batchCheck_ok _ 516 4 (by decide +kernel)
theorem RankAt520 : ∀ i, 520 ≤ i → i < 524 → goodRank i=true := batchCheck_ok _ 520 4 (by decide +kernel)
theorem RankAt524 : ∀ i, 524 ≤ i → i < 528 → goodRank i=true := batchCheck_ok _ 524 4 (by decide +kernel)
theorem RankAt528 : ∀ i, 528 ≤ i → i < 532 → goodRank i=true := batchCheck_ok _ 528 4 (by decide +kernel)
theorem RankAt532 : ∀ i, 532 ≤ i → i < 536 → goodRank i=true := batchCheck_ok _ 532 4 (by decide +kernel)
theorem RankAt536 : ∀ i, 536 ≤ i → i < 540 → goodRank i=true := batchCheck_ok _ 536 4 (by decide +kernel)
theorem RankAt540 : ∀ i, 540 ≤ i → i < 544 → goodRank i=true := batchCheck_ok _ 540 4 (by decide +kernel)
theorem RankAt544 : ∀ i, 544 ≤ i → i < 548 → goodRank i=true := batchCheck_ok _ 544 4 (by decide +kernel)
theorem RankAt548 : ∀ i, 548 ≤ i → i < 552 → goodRank i=true := batchCheck_ok _ 548 4 (by decide +kernel)
theorem RankAt552 : ∀ i, 552 ≤ i → i < 556 → goodRank i=true := batchCheck_ok _ 552 4 (by decide +kernel)
theorem RankAt556 : ∀ i, 556 ≤ i → i < 560 → goodRank i=true := batchCheck_ok _ 556 4 (by decide +kernel)
theorem RankAt560 : ∀ i, 560 ≤ i → i < 564 → goodRank i=true := batchCheck_ok _ 560 4 (by decide +kernel)
theorem RankAt564 : ∀ i, 564 ≤ i → i < 568 → goodRank i=true := batchCheck_ok _ 564 4 (by decide +kernel)
theorem RankAt568 : ∀ i, 568 ≤ i → i < 572 → goodRank i=true := batchCheck_ok _ 568 4 (by decide +kernel)
theorem RankAt572 : ∀ i, 572 ≤ i → i < 576 → goodRank i=true := batchCheck_ok _ 572 4 (by decide +kernel)
theorem RankAt512To520 : ∀ i, 512 ≤ i → i < 520 → goodRank i=true := check_join RankAt512 RankAt516
theorem RankAt520To528 : ∀ i, 520 ≤ i → i < 528 → goodRank i=true := check_join RankAt520 RankAt524
theorem RankAt512To528 : ∀ i, 512 ≤ i → i < 528 → goodRank i=true := check_join RankAt512To520 RankAt520To528
theorem RankAt528To536 : ∀ i, 528 ≤ i → i < 536 → goodRank i=true := check_join RankAt528 RankAt532
theorem RankAt536To544 : ∀ i, 536 ≤ i → i < 544 → goodRank i=true := check_join RankAt536 RankAt540
theorem RankAt528To544 : ∀ i, 528 ≤ i → i < 544 → goodRank i=true := check_join RankAt528To536 RankAt536To544
theorem RankAt512To544 : ∀ i, 512 ≤ i → i < 544 → goodRank i=true := check_join RankAt512To528 RankAt528To544
theorem RankAt544To552 : ∀ i, 544 ≤ i → i < 552 → goodRank i=true := check_join RankAt544 RankAt548
theorem RankAt552To560 : ∀ i, 552 ≤ i → i < 560 → goodRank i=true := check_join RankAt552 RankAt556
theorem RankAt544To560 : ∀ i, 544 ≤ i → i < 560 → goodRank i=true := check_join RankAt544To552 RankAt552To560
theorem RankAt560To568 : ∀ i, 560 ≤ i → i < 568 → goodRank i=true := check_join RankAt560 RankAt564
theorem RankAt568To576 : ∀ i, 568 ≤ i → i < 576 → goodRank i=true := check_join RankAt568 RankAt572
theorem RankAt560To576 : ∀ i, 560 ≤ i → i < 576 → goodRank i=true := check_join RankAt560To568 RankAt568To576
theorem RankAt544To576 : ∀ i, 544 ≤ i → i < 576 → goodRank i=true := check_join RankAt544To560 RankAt560To576
theorem RankAt512To576 : ∀ i, 512 ≤ i → i < 576 → goodRank i=true := check_join RankAt512To544 RankAt544To576
end FiroozCount.BaseLookups15
