import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2432 : ∀ i, 2432 ≤ i → i < 2436 → goodRank i=true := batchCheck_ok _ 2432 4 (by decide +kernel)
theorem RankAt2436 : ∀ i, 2436 ≤ i → i < 2440 → goodRank i=true := batchCheck_ok _ 2436 4 (by decide +kernel)
theorem RankAt2440 : ∀ i, 2440 ≤ i → i < 2444 → goodRank i=true := batchCheck_ok _ 2440 4 (by decide +kernel)
theorem RankAt2444 : ∀ i, 2444 ≤ i → i < 2448 → goodRank i=true := batchCheck_ok _ 2444 4 (by decide +kernel)
theorem RankAt2448 : ∀ i, 2448 ≤ i → i < 2452 → goodRank i=true := batchCheck_ok _ 2448 4 (by decide +kernel)
theorem RankAt2452 : ∀ i, 2452 ≤ i → i < 2456 → goodRank i=true := batchCheck_ok _ 2452 4 (by decide +kernel)
theorem RankAt2456 : ∀ i, 2456 ≤ i → i < 2460 → goodRank i=true := batchCheck_ok _ 2456 4 (by decide +kernel)
theorem RankAt2460 : ∀ i, 2460 ≤ i → i < 2464 → goodRank i=true := batchCheck_ok _ 2460 4 (by decide +kernel)
theorem RankAt2464 : ∀ i, 2464 ≤ i → i < 2468 → goodRank i=true := batchCheck_ok _ 2464 4 (by decide +kernel)
theorem RankAt2468 : ∀ i, 2468 ≤ i → i < 2472 → goodRank i=true := batchCheck_ok _ 2468 4 (by decide +kernel)
theorem RankAt2472 : ∀ i, 2472 ≤ i → i < 2476 → goodRank i=true := batchCheck_ok _ 2472 4 (by decide +kernel)
theorem RankAt2476 : ∀ i, 2476 ≤ i → i < 2480 → goodRank i=true := batchCheck_ok _ 2476 4 (by decide +kernel)
theorem RankAt2480 : ∀ i, 2480 ≤ i → i < 2484 → goodRank i=true := batchCheck_ok _ 2480 4 (by decide +kernel)
theorem RankAt2484 : ∀ i, 2484 ≤ i → i < 2488 → goodRank i=true := batchCheck_ok _ 2484 4 (by decide +kernel)
theorem RankAt2488 : ∀ i, 2488 ≤ i → i < 2492 → goodRank i=true := batchCheck_ok _ 2488 4 (by decide +kernel)
theorem RankAt2492 : ∀ i, 2492 ≤ i → i < 2496 → goodRank i=true := batchCheck_ok _ 2492 4 (by decide +kernel)
theorem RankAt2432To2440 : ∀ i, 2432 ≤ i → i < 2440 → goodRank i=true := check_join RankAt2432 RankAt2436
theorem RankAt2440To2448 : ∀ i, 2440 ≤ i → i < 2448 → goodRank i=true := check_join RankAt2440 RankAt2444
theorem RankAt2432To2448 : ∀ i, 2432 ≤ i → i < 2448 → goodRank i=true := check_join RankAt2432To2440 RankAt2440To2448
theorem RankAt2448To2456 : ∀ i, 2448 ≤ i → i < 2456 → goodRank i=true := check_join RankAt2448 RankAt2452
theorem RankAt2456To2464 : ∀ i, 2456 ≤ i → i < 2464 → goodRank i=true := check_join RankAt2456 RankAt2460
theorem RankAt2448To2464 : ∀ i, 2448 ≤ i → i < 2464 → goodRank i=true := check_join RankAt2448To2456 RankAt2456To2464
theorem RankAt2432To2464 : ∀ i, 2432 ≤ i → i < 2464 → goodRank i=true := check_join RankAt2432To2448 RankAt2448To2464
theorem RankAt2464To2472 : ∀ i, 2464 ≤ i → i < 2472 → goodRank i=true := check_join RankAt2464 RankAt2468
theorem RankAt2472To2480 : ∀ i, 2472 ≤ i → i < 2480 → goodRank i=true := check_join RankAt2472 RankAt2476
theorem RankAt2464To2480 : ∀ i, 2464 ≤ i → i < 2480 → goodRank i=true := check_join RankAt2464To2472 RankAt2472To2480
theorem RankAt2480To2488 : ∀ i, 2480 ≤ i → i < 2488 → goodRank i=true := check_join RankAt2480 RankAt2484
theorem RankAt2488To2496 : ∀ i, 2488 ≤ i → i < 2496 → goodRank i=true := check_join RankAt2488 RankAt2492
theorem RankAt2480To2496 : ∀ i, 2480 ≤ i → i < 2496 → goodRank i=true := check_join RankAt2480To2488 RankAt2488To2496
theorem RankAt2464To2496 : ∀ i, 2464 ≤ i → i < 2496 → goodRank i=true := check_join RankAt2464To2480 RankAt2480To2496
theorem RankAt2432To2496 : ∀ i, 2432 ≤ i → i < 2496 → goodRank i=true := check_join RankAt2432To2464 RankAt2464To2496
end FiroozCount.BaseLookups15
