import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2048 : ∀ i, 2048 ≤ i → i < 2052 → goodRank i=true := batchCheck_ok _ 2048 4 (by decide +kernel)
theorem RankAt2052 : ∀ i, 2052 ≤ i → i < 2056 → goodRank i=true := batchCheck_ok _ 2052 4 (by decide +kernel)
theorem RankAt2056 : ∀ i, 2056 ≤ i → i < 2060 → goodRank i=true := batchCheck_ok _ 2056 4 (by decide +kernel)
theorem RankAt2060 : ∀ i, 2060 ≤ i → i < 2064 → goodRank i=true := batchCheck_ok _ 2060 4 (by decide +kernel)
theorem RankAt2064 : ∀ i, 2064 ≤ i → i < 2068 → goodRank i=true := batchCheck_ok _ 2064 4 (by decide +kernel)
theorem RankAt2068 : ∀ i, 2068 ≤ i → i < 2072 → goodRank i=true := batchCheck_ok _ 2068 4 (by decide +kernel)
theorem RankAt2072 : ∀ i, 2072 ≤ i → i < 2076 → goodRank i=true := batchCheck_ok _ 2072 4 (by decide +kernel)
theorem RankAt2076 : ∀ i, 2076 ≤ i → i < 2080 → goodRank i=true := batchCheck_ok _ 2076 4 (by decide +kernel)
theorem RankAt2080 : ∀ i, 2080 ≤ i → i < 2084 → goodRank i=true := batchCheck_ok _ 2080 4 (by decide +kernel)
theorem RankAt2084 : ∀ i, 2084 ≤ i → i < 2088 → goodRank i=true := batchCheck_ok _ 2084 4 (by decide +kernel)
theorem RankAt2088 : ∀ i, 2088 ≤ i → i < 2092 → goodRank i=true := batchCheck_ok _ 2088 4 (by decide +kernel)
theorem RankAt2092 : ∀ i, 2092 ≤ i → i < 2096 → goodRank i=true := batchCheck_ok _ 2092 4 (by decide +kernel)
theorem RankAt2096 : ∀ i, 2096 ≤ i → i < 2100 → goodRank i=true := batchCheck_ok _ 2096 4 (by decide +kernel)
theorem RankAt2100 : ∀ i, 2100 ≤ i → i < 2104 → goodRank i=true := batchCheck_ok _ 2100 4 (by decide +kernel)
theorem RankAt2104 : ∀ i, 2104 ≤ i → i < 2108 → goodRank i=true := batchCheck_ok _ 2104 4 (by decide +kernel)
theorem RankAt2108 : ∀ i, 2108 ≤ i → i < 2112 → goodRank i=true := batchCheck_ok _ 2108 4 (by decide +kernel)
theorem RankAt2048To2056 : ∀ i, 2048 ≤ i → i < 2056 → goodRank i=true := check_join RankAt2048 RankAt2052
theorem RankAt2056To2064 : ∀ i, 2056 ≤ i → i < 2064 → goodRank i=true := check_join RankAt2056 RankAt2060
theorem RankAt2048To2064 : ∀ i, 2048 ≤ i → i < 2064 → goodRank i=true := check_join RankAt2048To2056 RankAt2056To2064
theorem RankAt2064To2072 : ∀ i, 2064 ≤ i → i < 2072 → goodRank i=true := check_join RankAt2064 RankAt2068
theorem RankAt2072To2080 : ∀ i, 2072 ≤ i → i < 2080 → goodRank i=true := check_join RankAt2072 RankAt2076
theorem RankAt2064To2080 : ∀ i, 2064 ≤ i → i < 2080 → goodRank i=true := check_join RankAt2064To2072 RankAt2072To2080
theorem RankAt2048To2080 : ∀ i, 2048 ≤ i → i < 2080 → goodRank i=true := check_join RankAt2048To2064 RankAt2064To2080
theorem RankAt2080To2088 : ∀ i, 2080 ≤ i → i < 2088 → goodRank i=true := check_join RankAt2080 RankAt2084
theorem RankAt2088To2096 : ∀ i, 2088 ≤ i → i < 2096 → goodRank i=true := check_join RankAt2088 RankAt2092
theorem RankAt2080To2096 : ∀ i, 2080 ≤ i → i < 2096 → goodRank i=true := check_join RankAt2080To2088 RankAt2088To2096
theorem RankAt2096To2104 : ∀ i, 2096 ≤ i → i < 2104 → goodRank i=true := check_join RankAt2096 RankAt2100
theorem RankAt2104To2112 : ∀ i, 2104 ≤ i → i < 2112 → goodRank i=true := check_join RankAt2104 RankAt2108
theorem RankAt2096To2112 : ∀ i, 2096 ≤ i → i < 2112 → goodRank i=true := check_join RankAt2096To2104 RankAt2104To2112
theorem RankAt2080To2112 : ∀ i, 2080 ≤ i → i < 2112 → goodRank i=true := check_join RankAt2080To2096 RankAt2096To2112
theorem RankAt2048To2112 : ∀ i, 2048 ≤ i → i < 2112 → goodRank i=true := check_join RankAt2048To2080 RankAt2080To2112
end FiroozCount.BaseLookups15
