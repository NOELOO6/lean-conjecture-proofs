import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1472 : ∀ i, 1472 ≤ i → i < 1476 → goodRank i=true := batchCheck_ok _ 1472 4 (by decide +kernel)
theorem RankAt1476 : ∀ i, 1476 ≤ i → i < 1480 → goodRank i=true := batchCheck_ok _ 1476 4 (by decide +kernel)
theorem RankAt1480 : ∀ i, 1480 ≤ i → i < 1484 → goodRank i=true := batchCheck_ok _ 1480 4 (by decide +kernel)
theorem RankAt1484 : ∀ i, 1484 ≤ i → i < 1488 → goodRank i=true := batchCheck_ok _ 1484 4 (by decide +kernel)
theorem RankAt1488 : ∀ i, 1488 ≤ i → i < 1492 → goodRank i=true := batchCheck_ok _ 1488 4 (by decide +kernel)
theorem RankAt1492 : ∀ i, 1492 ≤ i → i < 1496 → goodRank i=true := batchCheck_ok _ 1492 4 (by decide +kernel)
theorem RankAt1496 : ∀ i, 1496 ≤ i → i < 1500 → goodRank i=true := batchCheck_ok _ 1496 4 (by decide +kernel)
theorem RankAt1500 : ∀ i, 1500 ≤ i → i < 1504 → goodRank i=true := batchCheck_ok _ 1500 4 (by decide +kernel)
theorem RankAt1504 : ∀ i, 1504 ≤ i → i < 1508 → goodRank i=true := batchCheck_ok _ 1504 4 (by decide +kernel)
theorem RankAt1508 : ∀ i, 1508 ≤ i → i < 1512 → goodRank i=true := batchCheck_ok _ 1508 4 (by decide +kernel)
theorem RankAt1512 : ∀ i, 1512 ≤ i → i < 1516 → goodRank i=true := batchCheck_ok _ 1512 4 (by decide +kernel)
theorem RankAt1516 : ∀ i, 1516 ≤ i → i < 1520 → goodRank i=true := batchCheck_ok _ 1516 4 (by decide +kernel)
theorem RankAt1520 : ∀ i, 1520 ≤ i → i < 1524 → goodRank i=true := batchCheck_ok _ 1520 4 (by decide +kernel)
theorem RankAt1524 : ∀ i, 1524 ≤ i → i < 1528 → goodRank i=true := batchCheck_ok _ 1524 4 (by decide +kernel)
theorem RankAt1528 : ∀ i, 1528 ≤ i → i < 1532 → goodRank i=true := batchCheck_ok _ 1528 4 (by decide +kernel)
theorem RankAt1532 : ∀ i, 1532 ≤ i → i < 1536 → goodRank i=true := batchCheck_ok _ 1532 4 (by decide +kernel)
theorem RankAt1472To1480 : ∀ i, 1472 ≤ i → i < 1480 → goodRank i=true := check_join RankAt1472 RankAt1476
theorem RankAt1480To1488 : ∀ i, 1480 ≤ i → i < 1488 → goodRank i=true := check_join RankAt1480 RankAt1484
theorem RankAt1472To1488 : ∀ i, 1472 ≤ i → i < 1488 → goodRank i=true := check_join RankAt1472To1480 RankAt1480To1488
theorem RankAt1488To1496 : ∀ i, 1488 ≤ i → i < 1496 → goodRank i=true := check_join RankAt1488 RankAt1492
theorem RankAt1496To1504 : ∀ i, 1496 ≤ i → i < 1504 → goodRank i=true := check_join RankAt1496 RankAt1500
theorem RankAt1488To1504 : ∀ i, 1488 ≤ i → i < 1504 → goodRank i=true := check_join RankAt1488To1496 RankAt1496To1504
theorem RankAt1472To1504 : ∀ i, 1472 ≤ i → i < 1504 → goodRank i=true := check_join RankAt1472To1488 RankAt1488To1504
theorem RankAt1504To1512 : ∀ i, 1504 ≤ i → i < 1512 → goodRank i=true := check_join RankAt1504 RankAt1508
theorem RankAt1512To1520 : ∀ i, 1512 ≤ i → i < 1520 → goodRank i=true := check_join RankAt1512 RankAt1516
theorem RankAt1504To1520 : ∀ i, 1504 ≤ i → i < 1520 → goodRank i=true := check_join RankAt1504To1512 RankAt1512To1520
theorem RankAt1520To1528 : ∀ i, 1520 ≤ i → i < 1528 → goodRank i=true := check_join RankAt1520 RankAt1524
theorem RankAt1528To1536 : ∀ i, 1528 ≤ i → i < 1536 → goodRank i=true := check_join RankAt1528 RankAt1532
theorem RankAt1520To1536 : ∀ i, 1520 ≤ i → i < 1536 → goodRank i=true := check_join RankAt1520To1528 RankAt1528To1536
theorem RankAt1504To1536 : ∀ i, 1504 ≤ i → i < 1536 → goodRank i=true := check_join RankAt1504To1520 RankAt1520To1536
theorem RankAt1472To1536 : ∀ i, 1472 ≤ i → i < 1536 → goodRank i=true := check_join RankAt1472To1504 RankAt1504To1536
end FiroozCount.BaseLookups15
