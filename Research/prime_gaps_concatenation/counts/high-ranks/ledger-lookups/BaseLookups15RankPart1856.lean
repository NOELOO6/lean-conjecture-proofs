import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1856 : ∀ i, 1856 ≤ i → i < 1860 → goodRank i=true := batchCheck_ok _ 1856 4 (by decide +kernel)
theorem RankAt1860 : ∀ i, 1860 ≤ i → i < 1864 → goodRank i=true := batchCheck_ok _ 1860 4 (by decide +kernel)
theorem RankAt1864 : ∀ i, 1864 ≤ i → i < 1868 → goodRank i=true := batchCheck_ok _ 1864 4 (by decide +kernel)
theorem RankAt1868 : ∀ i, 1868 ≤ i → i < 1872 → goodRank i=true := batchCheck_ok _ 1868 4 (by decide +kernel)
theorem RankAt1872 : ∀ i, 1872 ≤ i → i < 1876 → goodRank i=true := batchCheck_ok _ 1872 4 (by decide +kernel)
theorem RankAt1876 : ∀ i, 1876 ≤ i → i < 1880 → goodRank i=true := batchCheck_ok _ 1876 4 (by decide +kernel)
theorem RankAt1880 : ∀ i, 1880 ≤ i → i < 1884 → goodRank i=true := batchCheck_ok _ 1880 4 (by decide +kernel)
theorem RankAt1884 : ∀ i, 1884 ≤ i → i < 1888 → goodRank i=true := batchCheck_ok _ 1884 4 (by decide +kernel)
theorem RankAt1888 : ∀ i, 1888 ≤ i → i < 1892 → goodRank i=true := batchCheck_ok _ 1888 4 (by decide +kernel)
theorem RankAt1892 : ∀ i, 1892 ≤ i → i < 1896 → goodRank i=true := batchCheck_ok _ 1892 4 (by decide +kernel)
theorem RankAt1896 : ∀ i, 1896 ≤ i → i < 1900 → goodRank i=true := batchCheck_ok _ 1896 4 (by decide +kernel)
theorem RankAt1900 : ∀ i, 1900 ≤ i → i < 1904 → goodRank i=true := batchCheck_ok _ 1900 4 (by decide +kernel)
theorem RankAt1904 : ∀ i, 1904 ≤ i → i < 1908 → goodRank i=true := batchCheck_ok _ 1904 4 (by decide +kernel)
theorem RankAt1908 : ∀ i, 1908 ≤ i → i < 1912 → goodRank i=true := batchCheck_ok _ 1908 4 (by decide +kernel)
theorem RankAt1912 : ∀ i, 1912 ≤ i → i < 1916 → goodRank i=true := batchCheck_ok _ 1912 4 (by decide +kernel)
theorem RankAt1916 : ∀ i, 1916 ≤ i → i < 1920 → goodRank i=true := batchCheck_ok _ 1916 4 (by decide +kernel)
theorem RankAt1856To1864 : ∀ i, 1856 ≤ i → i < 1864 → goodRank i=true := check_join RankAt1856 RankAt1860
theorem RankAt1864To1872 : ∀ i, 1864 ≤ i → i < 1872 → goodRank i=true := check_join RankAt1864 RankAt1868
theorem RankAt1856To1872 : ∀ i, 1856 ≤ i → i < 1872 → goodRank i=true := check_join RankAt1856To1864 RankAt1864To1872
theorem RankAt1872To1880 : ∀ i, 1872 ≤ i → i < 1880 → goodRank i=true := check_join RankAt1872 RankAt1876
theorem RankAt1880To1888 : ∀ i, 1880 ≤ i → i < 1888 → goodRank i=true := check_join RankAt1880 RankAt1884
theorem RankAt1872To1888 : ∀ i, 1872 ≤ i → i < 1888 → goodRank i=true := check_join RankAt1872To1880 RankAt1880To1888
theorem RankAt1856To1888 : ∀ i, 1856 ≤ i → i < 1888 → goodRank i=true := check_join RankAt1856To1872 RankAt1872To1888
theorem RankAt1888To1896 : ∀ i, 1888 ≤ i → i < 1896 → goodRank i=true := check_join RankAt1888 RankAt1892
theorem RankAt1896To1904 : ∀ i, 1896 ≤ i → i < 1904 → goodRank i=true := check_join RankAt1896 RankAt1900
theorem RankAt1888To1904 : ∀ i, 1888 ≤ i → i < 1904 → goodRank i=true := check_join RankAt1888To1896 RankAt1896To1904
theorem RankAt1904To1912 : ∀ i, 1904 ≤ i → i < 1912 → goodRank i=true := check_join RankAt1904 RankAt1908
theorem RankAt1912To1920 : ∀ i, 1912 ≤ i → i < 1920 → goodRank i=true := check_join RankAt1912 RankAt1916
theorem RankAt1904To1920 : ∀ i, 1904 ≤ i → i < 1920 → goodRank i=true := check_join RankAt1904To1912 RankAt1912To1920
theorem RankAt1888To1920 : ∀ i, 1888 ≤ i → i < 1920 → goodRank i=true := check_join RankAt1888To1904 RankAt1904To1920
theorem RankAt1856To1920 : ∀ i, 1856 ≤ i → i < 1920 → goodRank i=true := check_join RankAt1856To1888 RankAt1888To1920
end FiroozCount.BaseLookups15
