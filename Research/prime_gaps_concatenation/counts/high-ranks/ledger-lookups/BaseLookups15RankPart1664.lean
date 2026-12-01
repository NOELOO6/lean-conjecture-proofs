import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1664 : ∀ i, 1664 ≤ i → i < 1668 → goodRank i=true := batchCheck_ok _ 1664 4 (by decide +kernel)
theorem RankAt1668 : ∀ i, 1668 ≤ i → i < 1672 → goodRank i=true := batchCheck_ok _ 1668 4 (by decide +kernel)
theorem RankAt1672 : ∀ i, 1672 ≤ i → i < 1676 → goodRank i=true := batchCheck_ok _ 1672 4 (by decide +kernel)
theorem RankAt1676 : ∀ i, 1676 ≤ i → i < 1680 → goodRank i=true := batchCheck_ok _ 1676 4 (by decide +kernel)
theorem RankAt1680 : ∀ i, 1680 ≤ i → i < 1684 → goodRank i=true := batchCheck_ok _ 1680 4 (by decide +kernel)
theorem RankAt1684 : ∀ i, 1684 ≤ i → i < 1688 → goodRank i=true := batchCheck_ok _ 1684 4 (by decide +kernel)
theorem RankAt1688 : ∀ i, 1688 ≤ i → i < 1692 → goodRank i=true := batchCheck_ok _ 1688 4 (by decide +kernel)
theorem RankAt1692 : ∀ i, 1692 ≤ i → i < 1696 → goodRank i=true := batchCheck_ok _ 1692 4 (by decide +kernel)
theorem RankAt1696 : ∀ i, 1696 ≤ i → i < 1700 → goodRank i=true := batchCheck_ok _ 1696 4 (by decide +kernel)
theorem RankAt1700 : ∀ i, 1700 ≤ i → i < 1704 → goodRank i=true := batchCheck_ok _ 1700 4 (by decide +kernel)
theorem RankAt1704 : ∀ i, 1704 ≤ i → i < 1708 → goodRank i=true := batchCheck_ok _ 1704 4 (by decide +kernel)
theorem RankAt1708 : ∀ i, 1708 ≤ i → i < 1712 → goodRank i=true := batchCheck_ok _ 1708 4 (by decide +kernel)
theorem RankAt1712 : ∀ i, 1712 ≤ i → i < 1716 → goodRank i=true := batchCheck_ok _ 1712 4 (by decide +kernel)
theorem RankAt1716 : ∀ i, 1716 ≤ i → i < 1720 → goodRank i=true := batchCheck_ok _ 1716 4 (by decide +kernel)
theorem RankAt1720 : ∀ i, 1720 ≤ i → i < 1724 → goodRank i=true := batchCheck_ok _ 1720 4 (by decide +kernel)
theorem RankAt1724 : ∀ i, 1724 ≤ i → i < 1728 → goodRank i=true := batchCheck_ok _ 1724 4 (by decide +kernel)
theorem RankAt1664To1672 : ∀ i, 1664 ≤ i → i < 1672 → goodRank i=true := check_join RankAt1664 RankAt1668
theorem RankAt1672To1680 : ∀ i, 1672 ≤ i → i < 1680 → goodRank i=true := check_join RankAt1672 RankAt1676
theorem RankAt1664To1680 : ∀ i, 1664 ≤ i → i < 1680 → goodRank i=true := check_join RankAt1664To1672 RankAt1672To1680
theorem RankAt1680To1688 : ∀ i, 1680 ≤ i → i < 1688 → goodRank i=true := check_join RankAt1680 RankAt1684
theorem RankAt1688To1696 : ∀ i, 1688 ≤ i → i < 1696 → goodRank i=true := check_join RankAt1688 RankAt1692
theorem RankAt1680To1696 : ∀ i, 1680 ≤ i → i < 1696 → goodRank i=true := check_join RankAt1680To1688 RankAt1688To1696
theorem RankAt1664To1696 : ∀ i, 1664 ≤ i → i < 1696 → goodRank i=true := check_join RankAt1664To1680 RankAt1680To1696
theorem RankAt1696To1704 : ∀ i, 1696 ≤ i → i < 1704 → goodRank i=true := check_join RankAt1696 RankAt1700
theorem RankAt1704To1712 : ∀ i, 1704 ≤ i → i < 1712 → goodRank i=true := check_join RankAt1704 RankAt1708
theorem RankAt1696To1712 : ∀ i, 1696 ≤ i → i < 1712 → goodRank i=true := check_join RankAt1696To1704 RankAt1704To1712
theorem RankAt1712To1720 : ∀ i, 1712 ≤ i → i < 1720 → goodRank i=true := check_join RankAt1712 RankAt1716
theorem RankAt1720To1728 : ∀ i, 1720 ≤ i → i < 1728 → goodRank i=true := check_join RankAt1720 RankAt1724
theorem RankAt1712To1728 : ∀ i, 1712 ≤ i → i < 1728 → goodRank i=true := check_join RankAt1712To1720 RankAt1720To1728
theorem RankAt1696To1728 : ∀ i, 1696 ≤ i → i < 1728 → goodRank i=true := check_join RankAt1696To1712 RankAt1712To1728
theorem RankAt1664To1728 : ∀ i, 1664 ≤ i → i < 1728 → goodRank i=true := check_join RankAt1664To1696 RankAt1696To1728
end FiroozCount.BaseLookups15
