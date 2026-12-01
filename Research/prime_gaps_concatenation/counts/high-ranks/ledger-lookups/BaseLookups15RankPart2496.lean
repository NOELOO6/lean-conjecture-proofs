import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2496 : ∀ i, 2496 ≤ i → i < 2500 → goodRank i=true := batchCheck_ok _ 2496 4 (by decide +kernel)
theorem RankAt2500 : ∀ i, 2500 ≤ i → i < 2504 → goodRank i=true := batchCheck_ok _ 2500 4 (by decide +kernel)
theorem RankAt2504 : ∀ i, 2504 ≤ i → i < 2508 → goodRank i=true := batchCheck_ok _ 2504 4 (by decide +kernel)
theorem RankAt2508 : ∀ i, 2508 ≤ i → i < 2512 → goodRank i=true := batchCheck_ok _ 2508 4 (by decide +kernel)
theorem RankAt2512 : ∀ i, 2512 ≤ i → i < 2516 → goodRank i=true := batchCheck_ok _ 2512 4 (by decide +kernel)
theorem RankAt2516 : ∀ i, 2516 ≤ i → i < 2520 → goodRank i=true := batchCheck_ok _ 2516 4 (by decide +kernel)
theorem RankAt2520 : ∀ i, 2520 ≤ i → i < 2524 → goodRank i=true := batchCheck_ok _ 2520 4 (by decide +kernel)
theorem RankAt2524 : ∀ i, 2524 ≤ i → i < 2528 → goodRank i=true := batchCheck_ok _ 2524 4 (by decide +kernel)
theorem RankAt2528 : ∀ i, 2528 ≤ i → i < 2532 → goodRank i=true := batchCheck_ok _ 2528 4 (by decide +kernel)
theorem RankAt2532 : ∀ i, 2532 ≤ i → i < 2536 → goodRank i=true := batchCheck_ok _ 2532 4 (by decide +kernel)
theorem RankAt2536 : ∀ i, 2536 ≤ i → i < 2540 → goodRank i=true := batchCheck_ok _ 2536 4 (by decide +kernel)
theorem RankAt2540 : ∀ i, 2540 ≤ i → i < 2544 → goodRank i=true := batchCheck_ok _ 2540 4 (by decide +kernel)
theorem RankAt2544 : ∀ i, 2544 ≤ i → i < 2548 → goodRank i=true := batchCheck_ok _ 2544 4 (by decide +kernel)
theorem RankAt2548 : ∀ i, 2548 ≤ i → i < 2552 → goodRank i=true := batchCheck_ok _ 2548 4 (by decide +kernel)
theorem RankAt2552 : ∀ i, 2552 ≤ i → i < 2556 → goodRank i=true := batchCheck_ok _ 2552 4 (by decide +kernel)
theorem RankAt2556 : ∀ i, 2556 ≤ i → i < 2560 → goodRank i=true := batchCheck_ok _ 2556 4 (by decide +kernel)
theorem RankAt2496To2504 : ∀ i, 2496 ≤ i → i < 2504 → goodRank i=true := check_join RankAt2496 RankAt2500
theorem RankAt2504To2512 : ∀ i, 2504 ≤ i → i < 2512 → goodRank i=true := check_join RankAt2504 RankAt2508
theorem RankAt2496To2512 : ∀ i, 2496 ≤ i → i < 2512 → goodRank i=true := check_join RankAt2496To2504 RankAt2504To2512
theorem RankAt2512To2520 : ∀ i, 2512 ≤ i → i < 2520 → goodRank i=true := check_join RankAt2512 RankAt2516
theorem RankAt2520To2528 : ∀ i, 2520 ≤ i → i < 2528 → goodRank i=true := check_join RankAt2520 RankAt2524
theorem RankAt2512To2528 : ∀ i, 2512 ≤ i → i < 2528 → goodRank i=true := check_join RankAt2512To2520 RankAt2520To2528
theorem RankAt2496To2528 : ∀ i, 2496 ≤ i → i < 2528 → goodRank i=true := check_join RankAt2496To2512 RankAt2512To2528
theorem RankAt2528To2536 : ∀ i, 2528 ≤ i → i < 2536 → goodRank i=true := check_join RankAt2528 RankAt2532
theorem RankAt2536To2544 : ∀ i, 2536 ≤ i → i < 2544 → goodRank i=true := check_join RankAt2536 RankAt2540
theorem RankAt2528To2544 : ∀ i, 2528 ≤ i → i < 2544 → goodRank i=true := check_join RankAt2528To2536 RankAt2536To2544
theorem RankAt2544To2552 : ∀ i, 2544 ≤ i → i < 2552 → goodRank i=true := check_join RankAt2544 RankAt2548
theorem RankAt2552To2560 : ∀ i, 2552 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2552 RankAt2556
theorem RankAt2544To2560 : ∀ i, 2544 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2544To2552 RankAt2552To2560
theorem RankAt2528To2560 : ∀ i, 2528 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2528To2544 RankAt2544To2560
theorem RankAt2496To2560 : ∀ i, 2496 ≤ i → i < 2560 → goodRank i=true := check_join RankAt2496To2528 RankAt2528To2560
end FiroozCount.BaseLookups15
