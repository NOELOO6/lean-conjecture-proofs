import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2368 : ∀ i, 2368 ≤ i → i < 2372 → goodRank i=true := batchCheck_ok _ 2368 4 (by decide +kernel)
theorem RankAt2372 : ∀ i, 2372 ≤ i → i < 2376 → goodRank i=true := batchCheck_ok _ 2372 4 (by decide +kernel)
theorem RankAt2376 : ∀ i, 2376 ≤ i → i < 2380 → goodRank i=true := batchCheck_ok _ 2376 4 (by decide +kernel)
theorem RankAt2380 : ∀ i, 2380 ≤ i → i < 2384 → goodRank i=true := batchCheck_ok _ 2380 4 (by decide +kernel)
theorem RankAt2384 : ∀ i, 2384 ≤ i → i < 2388 → goodRank i=true := batchCheck_ok _ 2384 4 (by decide +kernel)
theorem RankAt2388 : ∀ i, 2388 ≤ i → i < 2392 → goodRank i=true := batchCheck_ok _ 2388 4 (by decide +kernel)
theorem RankAt2392 : ∀ i, 2392 ≤ i → i < 2396 → goodRank i=true := batchCheck_ok _ 2392 4 (by decide +kernel)
theorem RankAt2396 : ∀ i, 2396 ≤ i → i < 2400 → goodRank i=true := batchCheck_ok _ 2396 4 (by decide +kernel)
theorem RankAt2400 : ∀ i, 2400 ≤ i → i < 2404 → goodRank i=true := batchCheck_ok _ 2400 4 (by decide +kernel)
theorem RankAt2404 : ∀ i, 2404 ≤ i → i < 2408 → goodRank i=true := batchCheck_ok _ 2404 4 (by decide +kernel)
theorem RankAt2408 : ∀ i, 2408 ≤ i → i < 2412 → goodRank i=true := batchCheck_ok _ 2408 4 (by decide +kernel)
theorem RankAt2412 : ∀ i, 2412 ≤ i → i < 2416 → goodRank i=true := batchCheck_ok _ 2412 4 (by decide +kernel)
theorem RankAt2416 : ∀ i, 2416 ≤ i → i < 2420 → goodRank i=true := batchCheck_ok _ 2416 4 (by decide +kernel)
theorem RankAt2420 : ∀ i, 2420 ≤ i → i < 2424 → goodRank i=true := batchCheck_ok _ 2420 4 (by decide +kernel)
theorem RankAt2424 : ∀ i, 2424 ≤ i → i < 2428 → goodRank i=true := batchCheck_ok _ 2424 4 (by decide +kernel)
theorem RankAt2428 : ∀ i, 2428 ≤ i → i < 2432 → goodRank i=true := batchCheck_ok _ 2428 4 (by decide +kernel)
theorem RankAt2368To2376 : ∀ i, 2368 ≤ i → i < 2376 → goodRank i=true := check_join RankAt2368 RankAt2372
theorem RankAt2376To2384 : ∀ i, 2376 ≤ i → i < 2384 → goodRank i=true := check_join RankAt2376 RankAt2380
theorem RankAt2368To2384 : ∀ i, 2368 ≤ i → i < 2384 → goodRank i=true := check_join RankAt2368To2376 RankAt2376To2384
theorem RankAt2384To2392 : ∀ i, 2384 ≤ i → i < 2392 → goodRank i=true := check_join RankAt2384 RankAt2388
theorem RankAt2392To2400 : ∀ i, 2392 ≤ i → i < 2400 → goodRank i=true := check_join RankAt2392 RankAt2396
theorem RankAt2384To2400 : ∀ i, 2384 ≤ i → i < 2400 → goodRank i=true := check_join RankAt2384To2392 RankAt2392To2400
theorem RankAt2368To2400 : ∀ i, 2368 ≤ i → i < 2400 → goodRank i=true := check_join RankAt2368To2384 RankAt2384To2400
theorem RankAt2400To2408 : ∀ i, 2400 ≤ i → i < 2408 → goodRank i=true := check_join RankAt2400 RankAt2404
theorem RankAt2408To2416 : ∀ i, 2408 ≤ i → i < 2416 → goodRank i=true := check_join RankAt2408 RankAt2412
theorem RankAt2400To2416 : ∀ i, 2400 ≤ i → i < 2416 → goodRank i=true := check_join RankAt2400To2408 RankAt2408To2416
theorem RankAt2416To2424 : ∀ i, 2416 ≤ i → i < 2424 → goodRank i=true := check_join RankAt2416 RankAt2420
theorem RankAt2424To2432 : ∀ i, 2424 ≤ i → i < 2432 → goodRank i=true := check_join RankAt2424 RankAt2428
theorem RankAt2416To2432 : ∀ i, 2416 ≤ i → i < 2432 → goodRank i=true := check_join RankAt2416To2424 RankAt2424To2432
theorem RankAt2400To2432 : ∀ i, 2400 ≤ i → i < 2432 → goodRank i=true := check_join RankAt2400To2416 RankAt2416To2432
theorem RankAt2368To2432 : ∀ i, 2368 ≤ i → i < 2432 → goodRank i=true := check_join RankAt2368To2400 RankAt2400To2432
end FiroozCount.BaseLookups15
