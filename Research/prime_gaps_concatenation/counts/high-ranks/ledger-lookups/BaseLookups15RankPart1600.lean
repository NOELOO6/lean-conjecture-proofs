import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1600 : ∀ i, 1600 ≤ i → i < 1604 → goodRank i=true := batchCheck_ok _ 1600 4 (by decide +kernel)
theorem RankAt1604 : ∀ i, 1604 ≤ i → i < 1608 → goodRank i=true := batchCheck_ok _ 1604 4 (by decide +kernel)
theorem RankAt1608 : ∀ i, 1608 ≤ i → i < 1612 → goodRank i=true := batchCheck_ok _ 1608 4 (by decide +kernel)
theorem RankAt1612 : ∀ i, 1612 ≤ i → i < 1616 → goodRank i=true := batchCheck_ok _ 1612 4 (by decide +kernel)
theorem RankAt1616 : ∀ i, 1616 ≤ i → i < 1620 → goodRank i=true := batchCheck_ok _ 1616 4 (by decide +kernel)
theorem RankAt1620 : ∀ i, 1620 ≤ i → i < 1624 → goodRank i=true := batchCheck_ok _ 1620 4 (by decide +kernel)
theorem RankAt1624 : ∀ i, 1624 ≤ i → i < 1628 → goodRank i=true := batchCheck_ok _ 1624 4 (by decide +kernel)
theorem RankAt1628 : ∀ i, 1628 ≤ i → i < 1632 → goodRank i=true := batchCheck_ok _ 1628 4 (by decide +kernel)
theorem RankAt1632 : ∀ i, 1632 ≤ i → i < 1636 → goodRank i=true := batchCheck_ok _ 1632 4 (by decide +kernel)
theorem RankAt1636 : ∀ i, 1636 ≤ i → i < 1640 → goodRank i=true := batchCheck_ok _ 1636 4 (by decide +kernel)
theorem RankAt1640 : ∀ i, 1640 ≤ i → i < 1644 → goodRank i=true := batchCheck_ok _ 1640 4 (by decide +kernel)
theorem RankAt1644 : ∀ i, 1644 ≤ i → i < 1648 → goodRank i=true := batchCheck_ok _ 1644 4 (by decide +kernel)
theorem RankAt1648 : ∀ i, 1648 ≤ i → i < 1652 → goodRank i=true := batchCheck_ok _ 1648 4 (by decide +kernel)
theorem RankAt1652 : ∀ i, 1652 ≤ i → i < 1656 → goodRank i=true := batchCheck_ok _ 1652 4 (by decide +kernel)
theorem RankAt1656 : ∀ i, 1656 ≤ i → i < 1660 → goodRank i=true := batchCheck_ok _ 1656 4 (by decide +kernel)
theorem RankAt1660 : ∀ i, 1660 ≤ i → i < 1664 → goodRank i=true := batchCheck_ok _ 1660 4 (by decide +kernel)
theorem RankAt1600To1608 : ∀ i, 1600 ≤ i → i < 1608 → goodRank i=true := check_join RankAt1600 RankAt1604
theorem RankAt1608To1616 : ∀ i, 1608 ≤ i → i < 1616 → goodRank i=true := check_join RankAt1608 RankAt1612
theorem RankAt1600To1616 : ∀ i, 1600 ≤ i → i < 1616 → goodRank i=true := check_join RankAt1600To1608 RankAt1608To1616
theorem RankAt1616To1624 : ∀ i, 1616 ≤ i → i < 1624 → goodRank i=true := check_join RankAt1616 RankAt1620
theorem RankAt1624To1632 : ∀ i, 1624 ≤ i → i < 1632 → goodRank i=true := check_join RankAt1624 RankAt1628
theorem RankAt1616To1632 : ∀ i, 1616 ≤ i → i < 1632 → goodRank i=true := check_join RankAt1616To1624 RankAt1624To1632
theorem RankAt1600To1632 : ∀ i, 1600 ≤ i → i < 1632 → goodRank i=true := check_join RankAt1600To1616 RankAt1616To1632
theorem RankAt1632To1640 : ∀ i, 1632 ≤ i → i < 1640 → goodRank i=true := check_join RankAt1632 RankAt1636
theorem RankAt1640To1648 : ∀ i, 1640 ≤ i → i < 1648 → goodRank i=true := check_join RankAt1640 RankAt1644
theorem RankAt1632To1648 : ∀ i, 1632 ≤ i → i < 1648 → goodRank i=true := check_join RankAt1632To1640 RankAt1640To1648
theorem RankAt1648To1656 : ∀ i, 1648 ≤ i → i < 1656 → goodRank i=true := check_join RankAt1648 RankAt1652
theorem RankAt1656To1664 : ∀ i, 1656 ≤ i → i < 1664 → goodRank i=true := check_join RankAt1656 RankAt1660
theorem RankAt1648To1664 : ∀ i, 1648 ≤ i → i < 1664 → goodRank i=true := check_join RankAt1648To1656 RankAt1656To1664
theorem RankAt1632To1664 : ∀ i, 1632 ≤ i → i < 1664 → goodRank i=true := check_join RankAt1632To1648 RankAt1648To1664
theorem RankAt1600To1664 : ∀ i, 1600 ≤ i → i < 1664 → goodRank i=true := check_join RankAt1600To1632 RankAt1632To1664
end FiroozCount.BaseLookups15
