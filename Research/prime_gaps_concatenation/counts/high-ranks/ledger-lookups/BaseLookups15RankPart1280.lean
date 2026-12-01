import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1280 : ∀ i, 1280 ≤ i → i < 1284 → goodRank i=true := batchCheck_ok _ 1280 4 (by decide +kernel)
theorem RankAt1284 : ∀ i, 1284 ≤ i → i < 1288 → goodRank i=true := batchCheck_ok _ 1284 4 (by decide +kernel)
theorem RankAt1288 : ∀ i, 1288 ≤ i → i < 1292 → goodRank i=true := batchCheck_ok _ 1288 4 (by decide +kernel)
theorem RankAt1292 : ∀ i, 1292 ≤ i → i < 1296 → goodRank i=true := batchCheck_ok _ 1292 4 (by decide +kernel)
theorem RankAt1296 : ∀ i, 1296 ≤ i → i < 1300 → goodRank i=true := batchCheck_ok _ 1296 4 (by decide +kernel)
theorem RankAt1300 : ∀ i, 1300 ≤ i → i < 1304 → goodRank i=true := batchCheck_ok _ 1300 4 (by decide +kernel)
theorem RankAt1304 : ∀ i, 1304 ≤ i → i < 1308 → goodRank i=true := batchCheck_ok _ 1304 4 (by decide +kernel)
theorem RankAt1308 : ∀ i, 1308 ≤ i → i < 1312 → goodRank i=true := batchCheck_ok _ 1308 4 (by decide +kernel)
theorem RankAt1312 : ∀ i, 1312 ≤ i → i < 1316 → goodRank i=true := batchCheck_ok _ 1312 4 (by decide +kernel)
theorem RankAt1316 : ∀ i, 1316 ≤ i → i < 1320 → goodRank i=true := batchCheck_ok _ 1316 4 (by decide +kernel)
theorem RankAt1320 : ∀ i, 1320 ≤ i → i < 1324 → goodRank i=true := batchCheck_ok _ 1320 4 (by decide +kernel)
theorem RankAt1324 : ∀ i, 1324 ≤ i → i < 1328 → goodRank i=true := batchCheck_ok _ 1324 4 (by decide +kernel)
theorem RankAt1328 : ∀ i, 1328 ≤ i → i < 1332 → goodRank i=true := batchCheck_ok _ 1328 4 (by decide +kernel)
theorem RankAt1332 : ∀ i, 1332 ≤ i → i < 1336 → goodRank i=true := batchCheck_ok _ 1332 4 (by decide +kernel)
theorem RankAt1336 : ∀ i, 1336 ≤ i → i < 1340 → goodRank i=true := batchCheck_ok _ 1336 4 (by decide +kernel)
theorem RankAt1340 : ∀ i, 1340 ≤ i → i < 1344 → goodRank i=true := batchCheck_ok _ 1340 4 (by decide +kernel)
theorem RankAt1280To1288 : ∀ i, 1280 ≤ i → i < 1288 → goodRank i=true := check_join RankAt1280 RankAt1284
theorem RankAt1288To1296 : ∀ i, 1288 ≤ i → i < 1296 → goodRank i=true := check_join RankAt1288 RankAt1292
theorem RankAt1280To1296 : ∀ i, 1280 ≤ i → i < 1296 → goodRank i=true := check_join RankAt1280To1288 RankAt1288To1296
theorem RankAt1296To1304 : ∀ i, 1296 ≤ i → i < 1304 → goodRank i=true := check_join RankAt1296 RankAt1300
theorem RankAt1304To1312 : ∀ i, 1304 ≤ i → i < 1312 → goodRank i=true := check_join RankAt1304 RankAt1308
theorem RankAt1296To1312 : ∀ i, 1296 ≤ i → i < 1312 → goodRank i=true := check_join RankAt1296To1304 RankAt1304To1312
theorem RankAt1280To1312 : ∀ i, 1280 ≤ i → i < 1312 → goodRank i=true := check_join RankAt1280To1296 RankAt1296To1312
theorem RankAt1312To1320 : ∀ i, 1312 ≤ i → i < 1320 → goodRank i=true := check_join RankAt1312 RankAt1316
theorem RankAt1320To1328 : ∀ i, 1320 ≤ i → i < 1328 → goodRank i=true := check_join RankAt1320 RankAt1324
theorem RankAt1312To1328 : ∀ i, 1312 ≤ i → i < 1328 → goodRank i=true := check_join RankAt1312To1320 RankAt1320To1328
theorem RankAt1328To1336 : ∀ i, 1328 ≤ i → i < 1336 → goodRank i=true := check_join RankAt1328 RankAt1332
theorem RankAt1336To1344 : ∀ i, 1336 ≤ i → i < 1344 → goodRank i=true := check_join RankAt1336 RankAt1340
theorem RankAt1328To1344 : ∀ i, 1328 ≤ i → i < 1344 → goodRank i=true := check_join RankAt1328To1336 RankAt1336To1344
theorem RankAt1312To1344 : ∀ i, 1312 ≤ i → i < 1344 → goodRank i=true := check_join RankAt1312To1328 RankAt1328To1344
theorem RankAt1280To1344 : ∀ i, 1280 ≤ i → i < 1344 → goodRank i=true := check_join RankAt1280To1312 RankAt1312To1344
end FiroozCount.BaseLookups15
