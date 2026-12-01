import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1728 : ∀ i, 1728 ≤ i → i < 1732 → goodRank i=true := batchCheck_ok _ 1728 4 (by decide +kernel)
theorem RankAt1732 : ∀ i, 1732 ≤ i → i < 1736 → goodRank i=true := batchCheck_ok _ 1732 4 (by decide +kernel)
theorem RankAt1736 : ∀ i, 1736 ≤ i → i < 1740 → goodRank i=true := batchCheck_ok _ 1736 4 (by decide +kernel)
theorem RankAt1740 : ∀ i, 1740 ≤ i → i < 1744 → goodRank i=true := batchCheck_ok _ 1740 4 (by decide +kernel)
theorem RankAt1744 : ∀ i, 1744 ≤ i → i < 1748 → goodRank i=true := batchCheck_ok _ 1744 4 (by decide +kernel)
theorem RankAt1748 : ∀ i, 1748 ≤ i → i < 1752 → goodRank i=true := batchCheck_ok _ 1748 4 (by decide +kernel)
theorem RankAt1752 : ∀ i, 1752 ≤ i → i < 1756 → goodRank i=true := batchCheck_ok _ 1752 4 (by decide +kernel)
theorem RankAt1756 : ∀ i, 1756 ≤ i → i < 1760 → goodRank i=true := batchCheck_ok _ 1756 4 (by decide +kernel)
theorem RankAt1760 : ∀ i, 1760 ≤ i → i < 1764 → goodRank i=true := batchCheck_ok _ 1760 4 (by decide +kernel)
theorem RankAt1764 : ∀ i, 1764 ≤ i → i < 1768 → goodRank i=true := batchCheck_ok _ 1764 4 (by decide +kernel)
theorem RankAt1768 : ∀ i, 1768 ≤ i → i < 1772 → goodRank i=true := batchCheck_ok _ 1768 4 (by decide +kernel)
theorem RankAt1772 : ∀ i, 1772 ≤ i → i < 1776 → goodRank i=true := batchCheck_ok _ 1772 4 (by decide +kernel)
theorem RankAt1776 : ∀ i, 1776 ≤ i → i < 1780 → goodRank i=true := batchCheck_ok _ 1776 4 (by decide +kernel)
theorem RankAt1780 : ∀ i, 1780 ≤ i → i < 1784 → goodRank i=true := batchCheck_ok _ 1780 4 (by decide +kernel)
theorem RankAt1784 : ∀ i, 1784 ≤ i → i < 1788 → goodRank i=true := batchCheck_ok _ 1784 4 (by decide +kernel)
theorem RankAt1788 : ∀ i, 1788 ≤ i → i < 1792 → goodRank i=true := batchCheck_ok _ 1788 4 (by decide +kernel)
theorem RankAt1728To1736 : ∀ i, 1728 ≤ i → i < 1736 → goodRank i=true := check_join RankAt1728 RankAt1732
theorem RankAt1736To1744 : ∀ i, 1736 ≤ i → i < 1744 → goodRank i=true := check_join RankAt1736 RankAt1740
theorem RankAt1728To1744 : ∀ i, 1728 ≤ i → i < 1744 → goodRank i=true := check_join RankAt1728To1736 RankAt1736To1744
theorem RankAt1744To1752 : ∀ i, 1744 ≤ i → i < 1752 → goodRank i=true := check_join RankAt1744 RankAt1748
theorem RankAt1752To1760 : ∀ i, 1752 ≤ i → i < 1760 → goodRank i=true := check_join RankAt1752 RankAt1756
theorem RankAt1744To1760 : ∀ i, 1744 ≤ i → i < 1760 → goodRank i=true := check_join RankAt1744To1752 RankAt1752To1760
theorem RankAt1728To1760 : ∀ i, 1728 ≤ i → i < 1760 → goodRank i=true := check_join RankAt1728To1744 RankAt1744To1760
theorem RankAt1760To1768 : ∀ i, 1760 ≤ i → i < 1768 → goodRank i=true := check_join RankAt1760 RankAt1764
theorem RankAt1768To1776 : ∀ i, 1768 ≤ i → i < 1776 → goodRank i=true := check_join RankAt1768 RankAt1772
theorem RankAt1760To1776 : ∀ i, 1760 ≤ i → i < 1776 → goodRank i=true := check_join RankAt1760To1768 RankAt1768To1776
theorem RankAt1776To1784 : ∀ i, 1776 ≤ i → i < 1784 → goodRank i=true := check_join RankAt1776 RankAt1780
theorem RankAt1784To1792 : ∀ i, 1784 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1784 RankAt1788
theorem RankAt1776To1792 : ∀ i, 1776 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1776To1784 RankAt1784To1792
theorem RankAt1760To1792 : ∀ i, 1760 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1760To1776 RankAt1776To1792
theorem RankAt1728To1792 : ∀ i, 1728 ≤ i → i < 1792 → goodRank i=true := check_join RankAt1728To1760 RankAt1760To1792
end FiroozCount.BaseLookups15
