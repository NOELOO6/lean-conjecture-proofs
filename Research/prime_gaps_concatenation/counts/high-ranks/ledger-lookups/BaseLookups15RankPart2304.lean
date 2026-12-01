import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2304 : ∀ i, 2304 ≤ i → i < 2308 → goodRank i=true := batchCheck_ok _ 2304 4 (by decide +kernel)
theorem RankAt2308 : ∀ i, 2308 ≤ i → i < 2312 → goodRank i=true := batchCheck_ok _ 2308 4 (by decide +kernel)
theorem RankAt2312 : ∀ i, 2312 ≤ i → i < 2316 → goodRank i=true := batchCheck_ok _ 2312 4 (by decide +kernel)
theorem RankAt2316 : ∀ i, 2316 ≤ i → i < 2320 → goodRank i=true := batchCheck_ok _ 2316 4 (by decide +kernel)
theorem RankAt2320 : ∀ i, 2320 ≤ i → i < 2324 → goodRank i=true := batchCheck_ok _ 2320 4 (by decide +kernel)
theorem RankAt2324 : ∀ i, 2324 ≤ i → i < 2328 → goodRank i=true := batchCheck_ok _ 2324 4 (by decide +kernel)
theorem RankAt2328 : ∀ i, 2328 ≤ i → i < 2332 → goodRank i=true := batchCheck_ok _ 2328 4 (by decide +kernel)
theorem RankAt2332 : ∀ i, 2332 ≤ i → i < 2336 → goodRank i=true := batchCheck_ok _ 2332 4 (by decide +kernel)
theorem RankAt2336 : ∀ i, 2336 ≤ i → i < 2340 → goodRank i=true := batchCheck_ok _ 2336 4 (by decide +kernel)
theorem RankAt2340 : ∀ i, 2340 ≤ i → i < 2344 → goodRank i=true := batchCheck_ok _ 2340 4 (by decide +kernel)
theorem RankAt2344 : ∀ i, 2344 ≤ i → i < 2348 → goodRank i=true := batchCheck_ok _ 2344 4 (by decide +kernel)
theorem RankAt2348 : ∀ i, 2348 ≤ i → i < 2352 → goodRank i=true := batchCheck_ok _ 2348 4 (by decide +kernel)
theorem RankAt2352 : ∀ i, 2352 ≤ i → i < 2356 → goodRank i=true := batchCheck_ok _ 2352 4 (by decide +kernel)
theorem RankAt2356 : ∀ i, 2356 ≤ i → i < 2360 → goodRank i=true := batchCheck_ok _ 2356 4 (by decide +kernel)
theorem RankAt2360 : ∀ i, 2360 ≤ i → i < 2364 → goodRank i=true := batchCheck_ok _ 2360 4 (by decide +kernel)
theorem RankAt2364 : ∀ i, 2364 ≤ i → i < 2368 → goodRank i=true := batchCheck_ok _ 2364 4 (by decide +kernel)
theorem RankAt2304To2312 : ∀ i, 2304 ≤ i → i < 2312 → goodRank i=true := check_join RankAt2304 RankAt2308
theorem RankAt2312To2320 : ∀ i, 2312 ≤ i → i < 2320 → goodRank i=true := check_join RankAt2312 RankAt2316
theorem RankAt2304To2320 : ∀ i, 2304 ≤ i → i < 2320 → goodRank i=true := check_join RankAt2304To2312 RankAt2312To2320
theorem RankAt2320To2328 : ∀ i, 2320 ≤ i → i < 2328 → goodRank i=true := check_join RankAt2320 RankAt2324
theorem RankAt2328To2336 : ∀ i, 2328 ≤ i → i < 2336 → goodRank i=true := check_join RankAt2328 RankAt2332
theorem RankAt2320To2336 : ∀ i, 2320 ≤ i → i < 2336 → goodRank i=true := check_join RankAt2320To2328 RankAt2328To2336
theorem RankAt2304To2336 : ∀ i, 2304 ≤ i → i < 2336 → goodRank i=true := check_join RankAt2304To2320 RankAt2320To2336
theorem RankAt2336To2344 : ∀ i, 2336 ≤ i → i < 2344 → goodRank i=true := check_join RankAt2336 RankAt2340
theorem RankAt2344To2352 : ∀ i, 2344 ≤ i → i < 2352 → goodRank i=true := check_join RankAt2344 RankAt2348
theorem RankAt2336To2352 : ∀ i, 2336 ≤ i → i < 2352 → goodRank i=true := check_join RankAt2336To2344 RankAt2344To2352
theorem RankAt2352To2360 : ∀ i, 2352 ≤ i → i < 2360 → goodRank i=true := check_join RankAt2352 RankAt2356
theorem RankAt2360To2368 : ∀ i, 2360 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2360 RankAt2364
theorem RankAt2352To2368 : ∀ i, 2352 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2352To2360 RankAt2360To2368
theorem RankAt2336To2368 : ∀ i, 2336 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2336To2352 RankAt2352To2368
theorem RankAt2304To2368 : ∀ i, 2304 ≤ i → i < 2368 → goodRank i=true := check_join RankAt2304To2336 RankAt2336To2368
end FiroozCount.BaseLookups15
