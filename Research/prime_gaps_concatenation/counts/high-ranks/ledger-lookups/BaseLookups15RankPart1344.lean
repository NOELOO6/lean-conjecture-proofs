import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1344 : ∀ i, 1344 ≤ i → i < 1348 → goodRank i=true := batchCheck_ok _ 1344 4 (by decide +kernel)
theorem RankAt1348 : ∀ i, 1348 ≤ i → i < 1352 → goodRank i=true := batchCheck_ok _ 1348 4 (by decide +kernel)
theorem RankAt1352 : ∀ i, 1352 ≤ i → i < 1356 → goodRank i=true := batchCheck_ok _ 1352 4 (by decide +kernel)
theorem RankAt1356 : ∀ i, 1356 ≤ i → i < 1360 → goodRank i=true := batchCheck_ok _ 1356 4 (by decide +kernel)
theorem RankAt1360 : ∀ i, 1360 ≤ i → i < 1364 → goodRank i=true := batchCheck_ok _ 1360 4 (by decide +kernel)
theorem RankAt1364 : ∀ i, 1364 ≤ i → i < 1368 → goodRank i=true := batchCheck_ok _ 1364 4 (by decide +kernel)
theorem RankAt1368 : ∀ i, 1368 ≤ i → i < 1372 → goodRank i=true := batchCheck_ok _ 1368 4 (by decide +kernel)
theorem RankAt1372 : ∀ i, 1372 ≤ i → i < 1376 → goodRank i=true := batchCheck_ok _ 1372 4 (by decide +kernel)
theorem RankAt1376 : ∀ i, 1376 ≤ i → i < 1380 → goodRank i=true := batchCheck_ok _ 1376 4 (by decide +kernel)
theorem RankAt1380 : ∀ i, 1380 ≤ i → i < 1384 → goodRank i=true := batchCheck_ok _ 1380 4 (by decide +kernel)
theorem RankAt1384 : ∀ i, 1384 ≤ i → i < 1388 → goodRank i=true := batchCheck_ok _ 1384 4 (by decide +kernel)
theorem RankAt1388 : ∀ i, 1388 ≤ i → i < 1392 → goodRank i=true := batchCheck_ok _ 1388 4 (by decide +kernel)
theorem RankAt1392 : ∀ i, 1392 ≤ i → i < 1396 → goodRank i=true := batchCheck_ok _ 1392 4 (by decide +kernel)
theorem RankAt1396 : ∀ i, 1396 ≤ i → i < 1400 → goodRank i=true := batchCheck_ok _ 1396 4 (by decide +kernel)
theorem RankAt1400 : ∀ i, 1400 ≤ i → i < 1404 → goodRank i=true := batchCheck_ok _ 1400 4 (by decide +kernel)
theorem RankAt1404 : ∀ i, 1404 ≤ i → i < 1408 → goodRank i=true := batchCheck_ok _ 1404 4 (by decide +kernel)
theorem RankAt1344To1352 : ∀ i, 1344 ≤ i → i < 1352 → goodRank i=true := check_join RankAt1344 RankAt1348
theorem RankAt1352To1360 : ∀ i, 1352 ≤ i → i < 1360 → goodRank i=true := check_join RankAt1352 RankAt1356
theorem RankAt1344To1360 : ∀ i, 1344 ≤ i → i < 1360 → goodRank i=true := check_join RankAt1344To1352 RankAt1352To1360
theorem RankAt1360To1368 : ∀ i, 1360 ≤ i → i < 1368 → goodRank i=true := check_join RankAt1360 RankAt1364
theorem RankAt1368To1376 : ∀ i, 1368 ≤ i → i < 1376 → goodRank i=true := check_join RankAt1368 RankAt1372
theorem RankAt1360To1376 : ∀ i, 1360 ≤ i → i < 1376 → goodRank i=true := check_join RankAt1360To1368 RankAt1368To1376
theorem RankAt1344To1376 : ∀ i, 1344 ≤ i → i < 1376 → goodRank i=true := check_join RankAt1344To1360 RankAt1360To1376
theorem RankAt1376To1384 : ∀ i, 1376 ≤ i → i < 1384 → goodRank i=true := check_join RankAt1376 RankAt1380
theorem RankAt1384To1392 : ∀ i, 1384 ≤ i → i < 1392 → goodRank i=true := check_join RankAt1384 RankAt1388
theorem RankAt1376To1392 : ∀ i, 1376 ≤ i → i < 1392 → goodRank i=true := check_join RankAt1376To1384 RankAt1384To1392
theorem RankAt1392To1400 : ∀ i, 1392 ≤ i → i < 1400 → goodRank i=true := check_join RankAt1392 RankAt1396
theorem RankAt1400To1408 : ∀ i, 1400 ≤ i → i < 1408 → goodRank i=true := check_join RankAt1400 RankAt1404
theorem RankAt1392To1408 : ∀ i, 1392 ≤ i → i < 1408 → goodRank i=true := check_join RankAt1392To1400 RankAt1400To1408
theorem RankAt1376To1408 : ∀ i, 1376 ≤ i → i < 1408 → goodRank i=true := check_join RankAt1376To1392 RankAt1392To1408
theorem RankAt1344To1408 : ∀ i, 1344 ≤ i → i < 1408 → goodRank i=true := check_join RankAt1344To1376 RankAt1376To1408
end FiroozCount.BaseLookups15
