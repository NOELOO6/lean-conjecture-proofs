import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1536 : ∀ i, 1536 ≤ i → i < 1540 → goodRank i=true := batchCheck_ok _ 1536 4 (by decide +kernel)
theorem RankAt1540 : ∀ i, 1540 ≤ i → i < 1544 → goodRank i=true := batchCheck_ok _ 1540 4 (by decide +kernel)
theorem RankAt1544 : ∀ i, 1544 ≤ i → i < 1548 → goodRank i=true := batchCheck_ok _ 1544 4 (by decide +kernel)
theorem RankAt1548 : ∀ i, 1548 ≤ i → i < 1552 → goodRank i=true := batchCheck_ok _ 1548 4 (by decide +kernel)
theorem RankAt1552 : ∀ i, 1552 ≤ i → i < 1556 → goodRank i=true := batchCheck_ok _ 1552 4 (by decide +kernel)
theorem RankAt1556 : ∀ i, 1556 ≤ i → i < 1560 → goodRank i=true := batchCheck_ok _ 1556 4 (by decide +kernel)
theorem RankAt1560 : ∀ i, 1560 ≤ i → i < 1564 → goodRank i=true := batchCheck_ok _ 1560 4 (by decide +kernel)
theorem RankAt1564 : ∀ i, 1564 ≤ i → i < 1568 → goodRank i=true := batchCheck_ok _ 1564 4 (by decide +kernel)
theorem RankAt1568 : ∀ i, 1568 ≤ i → i < 1572 → goodRank i=true := batchCheck_ok _ 1568 4 (by decide +kernel)
theorem RankAt1572 : ∀ i, 1572 ≤ i → i < 1576 → goodRank i=true := batchCheck_ok _ 1572 4 (by decide +kernel)
theorem RankAt1576 : ∀ i, 1576 ≤ i → i < 1580 → goodRank i=true := batchCheck_ok _ 1576 4 (by decide +kernel)
theorem RankAt1580 : ∀ i, 1580 ≤ i → i < 1584 → goodRank i=true := batchCheck_ok _ 1580 4 (by decide +kernel)
theorem RankAt1584 : ∀ i, 1584 ≤ i → i < 1588 → goodRank i=true := batchCheck_ok _ 1584 4 (by decide +kernel)
theorem RankAt1588 : ∀ i, 1588 ≤ i → i < 1592 → goodRank i=true := batchCheck_ok _ 1588 4 (by decide +kernel)
theorem RankAt1592 : ∀ i, 1592 ≤ i → i < 1596 → goodRank i=true := batchCheck_ok _ 1592 4 (by decide +kernel)
theorem RankAt1596 : ∀ i, 1596 ≤ i → i < 1600 → goodRank i=true := batchCheck_ok _ 1596 4 (by decide +kernel)
theorem RankAt1536To1544 : ∀ i, 1536 ≤ i → i < 1544 → goodRank i=true := check_join RankAt1536 RankAt1540
theorem RankAt1544To1552 : ∀ i, 1544 ≤ i → i < 1552 → goodRank i=true := check_join RankAt1544 RankAt1548
theorem RankAt1536To1552 : ∀ i, 1536 ≤ i → i < 1552 → goodRank i=true := check_join RankAt1536To1544 RankAt1544To1552
theorem RankAt1552To1560 : ∀ i, 1552 ≤ i → i < 1560 → goodRank i=true := check_join RankAt1552 RankAt1556
theorem RankAt1560To1568 : ∀ i, 1560 ≤ i → i < 1568 → goodRank i=true := check_join RankAt1560 RankAt1564
theorem RankAt1552To1568 : ∀ i, 1552 ≤ i → i < 1568 → goodRank i=true := check_join RankAt1552To1560 RankAt1560To1568
theorem RankAt1536To1568 : ∀ i, 1536 ≤ i → i < 1568 → goodRank i=true := check_join RankAt1536To1552 RankAt1552To1568
theorem RankAt1568To1576 : ∀ i, 1568 ≤ i → i < 1576 → goodRank i=true := check_join RankAt1568 RankAt1572
theorem RankAt1576To1584 : ∀ i, 1576 ≤ i → i < 1584 → goodRank i=true := check_join RankAt1576 RankAt1580
theorem RankAt1568To1584 : ∀ i, 1568 ≤ i → i < 1584 → goodRank i=true := check_join RankAt1568To1576 RankAt1576To1584
theorem RankAt1584To1592 : ∀ i, 1584 ≤ i → i < 1592 → goodRank i=true := check_join RankAt1584 RankAt1588
theorem RankAt1592To1600 : ∀ i, 1592 ≤ i → i < 1600 → goodRank i=true := check_join RankAt1592 RankAt1596
theorem RankAt1584To1600 : ∀ i, 1584 ≤ i → i < 1600 → goodRank i=true := check_join RankAt1584To1592 RankAt1592To1600
theorem RankAt1568To1600 : ∀ i, 1568 ≤ i → i < 1600 → goodRank i=true := check_join RankAt1568To1584 RankAt1584To1600
theorem RankAt1536To1600 : ∀ i, 1536 ≤ i → i < 1600 → goodRank i=true := check_join RankAt1536To1568 RankAt1568To1600
end FiroozCount.BaseLookups15
