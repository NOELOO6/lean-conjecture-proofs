import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt320 : ∀ i, 320 ≤ i → i < 324 → goodRank i=true := batchCheck_ok _ 320 4 (by decide +kernel)
theorem RankAt324 : ∀ i, 324 ≤ i → i < 328 → goodRank i=true := batchCheck_ok _ 324 4 (by decide +kernel)
theorem RankAt328 : ∀ i, 328 ≤ i → i < 332 → goodRank i=true := batchCheck_ok _ 328 4 (by decide +kernel)
theorem RankAt332 : ∀ i, 332 ≤ i → i < 336 → goodRank i=true := batchCheck_ok _ 332 4 (by decide +kernel)
theorem RankAt336 : ∀ i, 336 ≤ i → i < 340 → goodRank i=true := batchCheck_ok _ 336 4 (by decide +kernel)
theorem RankAt340 : ∀ i, 340 ≤ i → i < 344 → goodRank i=true := batchCheck_ok _ 340 4 (by decide +kernel)
theorem RankAt344 : ∀ i, 344 ≤ i → i < 348 → goodRank i=true := batchCheck_ok _ 344 4 (by decide +kernel)
theorem RankAt348 : ∀ i, 348 ≤ i → i < 352 → goodRank i=true := batchCheck_ok _ 348 4 (by decide +kernel)
theorem RankAt352 : ∀ i, 352 ≤ i → i < 356 → goodRank i=true := batchCheck_ok _ 352 4 (by decide +kernel)
theorem RankAt356 : ∀ i, 356 ≤ i → i < 360 → goodRank i=true := batchCheck_ok _ 356 4 (by decide +kernel)
theorem RankAt360 : ∀ i, 360 ≤ i → i < 364 → goodRank i=true := batchCheck_ok _ 360 4 (by decide +kernel)
theorem RankAt364 : ∀ i, 364 ≤ i → i < 368 → goodRank i=true := batchCheck_ok _ 364 4 (by decide +kernel)
theorem RankAt368 : ∀ i, 368 ≤ i → i < 372 → goodRank i=true := batchCheck_ok _ 368 4 (by decide +kernel)
theorem RankAt372 : ∀ i, 372 ≤ i → i < 376 → goodRank i=true := batchCheck_ok _ 372 4 (by decide +kernel)
theorem RankAt376 : ∀ i, 376 ≤ i → i < 380 → goodRank i=true := batchCheck_ok _ 376 4 (by decide +kernel)
theorem RankAt380 : ∀ i, 380 ≤ i → i < 384 → goodRank i=true := batchCheck_ok _ 380 4 (by decide +kernel)
theorem RankAt320To328 : ∀ i, 320 ≤ i → i < 328 → goodRank i=true := check_join RankAt320 RankAt324
theorem RankAt328To336 : ∀ i, 328 ≤ i → i < 336 → goodRank i=true := check_join RankAt328 RankAt332
theorem RankAt320To336 : ∀ i, 320 ≤ i → i < 336 → goodRank i=true := check_join RankAt320To328 RankAt328To336
theorem RankAt336To344 : ∀ i, 336 ≤ i → i < 344 → goodRank i=true := check_join RankAt336 RankAt340
theorem RankAt344To352 : ∀ i, 344 ≤ i → i < 352 → goodRank i=true := check_join RankAt344 RankAt348
theorem RankAt336To352 : ∀ i, 336 ≤ i → i < 352 → goodRank i=true := check_join RankAt336To344 RankAt344To352
theorem RankAt320To352 : ∀ i, 320 ≤ i → i < 352 → goodRank i=true := check_join RankAt320To336 RankAt336To352
theorem RankAt352To360 : ∀ i, 352 ≤ i → i < 360 → goodRank i=true := check_join RankAt352 RankAt356
theorem RankAt360To368 : ∀ i, 360 ≤ i → i < 368 → goodRank i=true := check_join RankAt360 RankAt364
theorem RankAt352To368 : ∀ i, 352 ≤ i → i < 368 → goodRank i=true := check_join RankAt352To360 RankAt360To368
theorem RankAt368To376 : ∀ i, 368 ≤ i → i < 376 → goodRank i=true := check_join RankAt368 RankAt372
theorem RankAt376To384 : ∀ i, 376 ≤ i → i < 384 → goodRank i=true := check_join RankAt376 RankAt380
theorem RankAt368To384 : ∀ i, 368 ≤ i → i < 384 → goodRank i=true := check_join RankAt368To376 RankAt376To384
theorem RankAt352To384 : ∀ i, 352 ≤ i → i < 384 → goodRank i=true := check_join RankAt352To368 RankAt368To384
theorem RankAt320To384 : ∀ i, 320 ≤ i → i < 384 → goodRank i=true := check_join RankAt320To352 RankAt352To384
end FiroozCount.BaseLookups15
