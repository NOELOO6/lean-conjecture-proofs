import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2240 : ∀ i, 2240 ≤ i → i < 2244 → goodRank i=true := batchCheck_ok _ 2240 4 (by decide +kernel)
theorem RankAt2244 : ∀ i, 2244 ≤ i → i < 2248 → goodRank i=true := batchCheck_ok _ 2244 4 (by decide +kernel)
theorem RankAt2248 : ∀ i, 2248 ≤ i → i < 2252 → goodRank i=true := batchCheck_ok _ 2248 4 (by decide +kernel)
theorem RankAt2252 : ∀ i, 2252 ≤ i → i < 2256 → goodRank i=true := batchCheck_ok _ 2252 4 (by decide +kernel)
theorem RankAt2256 : ∀ i, 2256 ≤ i → i < 2260 → goodRank i=true := batchCheck_ok _ 2256 4 (by decide +kernel)
theorem RankAt2260 : ∀ i, 2260 ≤ i → i < 2264 → goodRank i=true := batchCheck_ok _ 2260 4 (by decide +kernel)
theorem RankAt2264 : ∀ i, 2264 ≤ i → i < 2268 → goodRank i=true := batchCheck_ok _ 2264 4 (by decide +kernel)
theorem RankAt2268 : ∀ i, 2268 ≤ i → i < 2272 → goodRank i=true := batchCheck_ok _ 2268 4 (by decide +kernel)
theorem RankAt2272 : ∀ i, 2272 ≤ i → i < 2276 → goodRank i=true := batchCheck_ok _ 2272 4 (by decide +kernel)
theorem RankAt2276 : ∀ i, 2276 ≤ i → i < 2280 → goodRank i=true := batchCheck_ok _ 2276 4 (by decide +kernel)
theorem RankAt2280 : ∀ i, 2280 ≤ i → i < 2284 → goodRank i=true := batchCheck_ok _ 2280 4 (by decide +kernel)
theorem RankAt2284 : ∀ i, 2284 ≤ i → i < 2288 → goodRank i=true := batchCheck_ok _ 2284 4 (by decide +kernel)
theorem RankAt2288 : ∀ i, 2288 ≤ i → i < 2292 → goodRank i=true := batchCheck_ok _ 2288 4 (by decide +kernel)
theorem RankAt2292 : ∀ i, 2292 ≤ i → i < 2296 → goodRank i=true := batchCheck_ok _ 2292 4 (by decide +kernel)
theorem RankAt2296 : ∀ i, 2296 ≤ i → i < 2300 → goodRank i=true := batchCheck_ok _ 2296 4 (by decide +kernel)
theorem RankAt2300 : ∀ i, 2300 ≤ i → i < 2304 → goodRank i=true := batchCheck_ok _ 2300 4 (by decide +kernel)
theorem RankAt2240To2248 : ∀ i, 2240 ≤ i → i < 2248 → goodRank i=true := check_join RankAt2240 RankAt2244
theorem RankAt2248To2256 : ∀ i, 2248 ≤ i → i < 2256 → goodRank i=true := check_join RankAt2248 RankAt2252
theorem RankAt2240To2256 : ∀ i, 2240 ≤ i → i < 2256 → goodRank i=true := check_join RankAt2240To2248 RankAt2248To2256
theorem RankAt2256To2264 : ∀ i, 2256 ≤ i → i < 2264 → goodRank i=true := check_join RankAt2256 RankAt2260
theorem RankAt2264To2272 : ∀ i, 2264 ≤ i → i < 2272 → goodRank i=true := check_join RankAt2264 RankAt2268
theorem RankAt2256To2272 : ∀ i, 2256 ≤ i → i < 2272 → goodRank i=true := check_join RankAt2256To2264 RankAt2264To2272
theorem RankAt2240To2272 : ∀ i, 2240 ≤ i → i < 2272 → goodRank i=true := check_join RankAt2240To2256 RankAt2256To2272
theorem RankAt2272To2280 : ∀ i, 2272 ≤ i → i < 2280 → goodRank i=true := check_join RankAt2272 RankAt2276
theorem RankAt2280To2288 : ∀ i, 2280 ≤ i → i < 2288 → goodRank i=true := check_join RankAt2280 RankAt2284
theorem RankAt2272To2288 : ∀ i, 2272 ≤ i → i < 2288 → goodRank i=true := check_join RankAt2272To2280 RankAt2280To2288
theorem RankAt2288To2296 : ∀ i, 2288 ≤ i → i < 2296 → goodRank i=true := check_join RankAt2288 RankAt2292
theorem RankAt2296To2304 : ∀ i, 2296 ≤ i → i < 2304 → goodRank i=true := check_join RankAt2296 RankAt2300
theorem RankAt2288To2304 : ∀ i, 2288 ≤ i → i < 2304 → goodRank i=true := check_join RankAt2288To2296 RankAt2296To2304
theorem RankAt2272To2304 : ∀ i, 2272 ≤ i → i < 2304 → goodRank i=true := check_join RankAt2272To2288 RankAt2288To2304
theorem RankAt2240To2304 : ∀ i, 2240 ≤ i → i < 2304 → goodRank i=true := check_join RankAt2240To2272 RankAt2272To2304
end FiroozCount.BaseLookups15
