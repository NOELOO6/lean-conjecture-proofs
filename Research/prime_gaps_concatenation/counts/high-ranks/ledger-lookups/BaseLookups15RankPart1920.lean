import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1920 : ∀ i, 1920 ≤ i → i < 1924 → goodRank i=true := batchCheck_ok _ 1920 4 (by decide +kernel)
theorem RankAt1924 : ∀ i, 1924 ≤ i → i < 1928 → goodRank i=true := batchCheck_ok _ 1924 4 (by decide +kernel)
theorem RankAt1928 : ∀ i, 1928 ≤ i → i < 1932 → goodRank i=true := batchCheck_ok _ 1928 4 (by decide +kernel)
theorem RankAt1932 : ∀ i, 1932 ≤ i → i < 1936 → goodRank i=true := batchCheck_ok _ 1932 4 (by decide +kernel)
theorem RankAt1936 : ∀ i, 1936 ≤ i → i < 1940 → goodRank i=true := batchCheck_ok _ 1936 4 (by decide +kernel)
theorem RankAt1940 : ∀ i, 1940 ≤ i → i < 1944 → goodRank i=true := batchCheck_ok _ 1940 4 (by decide +kernel)
theorem RankAt1944 : ∀ i, 1944 ≤ i → i < 1948 → goodRank i=true := batchCheck_ok _ 1944 4 (by decide +kernel)
theorem RankAt1948 : ∀ i, 1948 ≤ i → i < 1952 → goodRank i=true := batchCheck_ok _ 1948 4 (by decide +kernel)
theorem RankAt1952 : ∀ i, 1952 ≤ i → i < 1956 → goodRank i=true := batchCheck_ok _ 1952 4 (by decide +kernel)
theorem RankAt1956 : ∀ i, 1956 ≤ i → i < 1960 → goodRank i=true := batchCheck_ok _ 1956 4 (by decide +kernel)
theorem RankAt1960 : ∀ i, 1960 ≤ i → i < 1964 → goodRank i=true := batchCheck_ok _ 1960 4 (by decide +kernel)
theorem RankAt1964 : ∀ i, 1964 ≤ i → i < 1968 → goodRank i=true := batchCheck_ok _ 1964 4 (by decide +kernel)
theorem RankAt1968 : ∀ i, 1968 ≤ i → i < 1972 → goodRank i=true := batchCheck_ok _ 1968 4 (by decide +kernel)
theorem RankAt1972 : ∀ i, 1972 ≤ i → i < 1976 → goodRank i=true := batchCheck_ok _ 1972 4 (by decide +kernel)
theorem RankAt1976 : ∀ i, 1976 ≤ i → i < 1980 → goodRank i=true := batchCheck_ok _ 1976 4 (by decide +kernel)
theorem RankAt1980 : ∀ i, 1980 ≤ i → i < 1984 → goodRank i=true := batchCheck_ok _ 1980 4 (by decide +kernel)
theorem RankAt1920To1928 : ∀ i, 1920 ≤ i → i < 1928 → goodRank i=true := check_join RankAt1920 RankAt1924
theorem RankAt1928To1936 : ∀ i, 1928 ≤ i → i < 1936 → goodRank i=true := check_join RankAt1928 RankAt1932
theorem RankAt1920To1936 : ∀ i, 1920 ≤ i → i < 1936 → goodRank i=true := check_join RankAt1920To1928 RankAt1928To1936
theorem RankAt1936To1944 : ∀ i, 1936 ≤ i → i < 1944 → goodRank i=true := check_join RankAt1936 RankAt1940
theorem RankAt1944To1952 : ∀ i, 1944 ≤ i → i < 1952 → goodRank i=true := check_join RankAt1944 RankAt1948
theorem RankAt1936To1952 : ∀ i, 1936 ≤ i → i < 1952 → goodRank i=true := check_join RankAt1936To1944 RankAt1944To1952
theorem RankAt1920To1952 : ∀ i, 1920 ≤ i → i < 1952 → goodRank i=true := check_join RankAt1920To1936 RankAt1936To1952
theorem RankAt1952To1960 : ∀ i, 1952 ≤ i → i < 1960 → goodRank i=true := check_join RankAt1952 RankAt1956
theorem RankAt1960To1968 : ∀ i, 1960 ≤ i → i < 1968 → goodRank i=true := check_join RankAt1960 RankAt1964
theorem RankAt1952To1968 : ∀ i, 1952 ≤ i → i < 1968 → goodRank i=true := check_join RankAt1952To1960 RankAt1960To1968
theorem RankAt1968To1976 : ∀ i, 1968 ≤ i → i < 1976 → goodRank i=true := check_join RankAt1968 RankAt1972
theorem RankAt1976To1984 : ∀ i, 1976 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1976 RankAt1980
theorem RankAt1968To1984 : ∀ i, 1968 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1968To1976 RankAt1976To1984
theorem RankAt1952To1984 : ∀ i, 1952 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1952To1968 RankAt1968To1984
theorem RankAt1920To1984 : ∀ i, 1920 ≤ i → i < 1984 → goodRank i=true := check_join RankAt1920To1952 RankAt1952To1984
end FiroozCount.BaseLookups15
