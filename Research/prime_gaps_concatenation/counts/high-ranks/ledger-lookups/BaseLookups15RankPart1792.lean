import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1792 : ∀ i, 1792 ≤ i → i < 1796 → goodRank i=true := batchCheck_ok _ 1792 4 (by decide +kernel)
theorem RankAt1796 : ∀ i, 1796 ≤ i → i < 1800 → goodRank i=true := batchCheck_ok _ 1796 4 (by decide +kernel)
theorem RankAt1800 : ∀ i, 1800 ≤ i → i < 1804 → goodRank i=true := batchCheck_ok _ 1800 4 (by decide +kernel)
theorem RankAt1804 : ∀ i, 1804 ≤ i → i < 1808 → goodRank i=true := batchCheck_ok _ 1804 4 (by decide +kernel)
theorem RankAt1808 : ∀ i, 1808 ≤ i → i < 1812 → goodRank i=true := batchCheck_ok _ 1808 4 (by decide +kernel)
theorem RankAt1812 : ∀ i, 1812 ≤ i → i < 1816 → goodRank i=true := batchCheck_ok _ 1812 4 (by decide +kernel)
theorem RankAt1816 : ∀ i, 1816 ≤ i → i < 1820 → goodRank i=true := batchCheck_ok _ 1816 4 (by decide +kernel)
theorem RankAt1820 : ∀ i, 1820 ≤ i → i < 1824 → goodRank i=true := batchCheck_ok _ 1820 4 (by decide +kernel)
theorem RankAt1824 : ∀ i, 1824 ≤ i → i < 1828 → goodRank i=true := batchCheck_ok _ 1824 4 (by decide +kernel)
theorem RankAt1828 : ∀ i, 1828 ≤ i → i < 1832 → goodRank i=true := batchCheck_ok _ 1828 4 (by decide +kernel)
theorem RankAt1832 : ∀ i, 1832 ≤ i → i < 1836 → goodRank i=true := batchCheck_ok _ 1832 4 (by decide +kernel)
theorem RankAt1836 : ∀ i, 1836 ≤ i → i < 1840 → goodRank i=true := batchCheck_ok _ 1836 4 (by decide +kernel)
theorem RankAt1840 : ∀ i, 1840 ≤ i → i < 1844 → goodRank i=true := batchCheck_ok _ 1840 4 (by decide +kernel)
theorem RankAt1844 : ∀ i, 1844 ≤ i → i < 1848 → goodRank i=true := batchCheck_ok _ 1844 4 (by decide +kernel)
theorem RankAt1848 : ∀ i, 1848 ≤ i → i < 1852 → goodRank i=true := batchCheck_ok _ 1848 4 (by decide +kernel)
theorem RankAt1852 : ∀ i, 1852 ≤ i → i < 1856 → goodRank i=true := batchCheck_ok _ 1852 4 (by decide +kernel)
theorem RankAt1792To1800 : ∀ i, 1792 ≤ i → i < 1800 → goodRank i=true := check_join RankAt1792 RankAt1796
theorem RankAt1800To1808 : ∀ i, 1800 ≤ i → i < 1808 → goodRank i=true := check_join RankAt1800 RankAt1804
theorem RankAt1792To1808 : ∀ i, 1792 ≤ i → i < 1808 → goodRank i=true := check_join RankAt1792To1800 RankAt1800To1808
theorem RankAt1808To1816 : ∀ i, 1808 ≤ i → i < 1816 → goodRank i=true := check_join RankAt1808 RankAt1812
theorem RankAt1816To1824 : ∀ i, 1816 ≤ i → i < 1824 → goodRank i=true := check_join RankAt1816 RankAt1820
theorem RankAt1808To1824 : ∀ i, 1808 ≤ i → i < 1824 → goodRank i=true := check_join RankAt1808To1816 RankAt1816To1824
theorem RankAt1792To1824 : ∀ i, 1792 ≤ i → i < 1824 → goodRank i=true := check_join RankAt1792To1808 RankAt1808To1824
theorem RankAt1824To1832 : ∀ i, 1824 ≤ i → i < 1832 → goodRank i=true := check_join RankAt1824 RankAt1828
theorem RankAt1832To1840 : ∀ i, 1832 ≤ i → i < 1840 → goodRank i=true := check_join RankAt1832 RankAt1836
theorem RankAt1824To1840 : ∀ i, 1824 ≤ i → i < 1840 → goodRank i=true := check_join RankAt1824To1832 RankAt1832To1840
theorem RankAt1840To1848 : ∀ i, 1840 ≤ i → i < 1848 → goodRank i=true := check_join RankAt1840 RankAt1844
theorem RankAt1848To1856 : ∀ i, 1848 ≤ i → i < 1856 → goodRank i=true := check_join RankAt1848 RankAt1852
theorem RankAt1840To1856 : ∀ i, 1840 ≤ i → i < 1856 → goodRank i=true := check_join RankAt1840To1848 RankAt1848To1856
theorem RankAt1824To1856 : ∀ i, 1824 ≤ i → i < 1856 → goodRank i=true := check_join RankAt1824To1840 RankAt1840To1856
theorem RankAt1792To1856 : ∀ i, 1792 ≤ i → i < 1856 → goodRank i=true := check_join RankAt1792To1824 RankAt1824To1856
end FiroozCount.BaseLookups15
