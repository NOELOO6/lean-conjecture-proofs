import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1408 : ∀ i, 1408 ≤ i → i < 1412 → goodRank i=true := batchCheck_ok _ 1408 4 (by decide +kernel)
theorem RankAt1412 : ∀ i, 1412 ≤ i → i < 1416 → goodRank i=true := batchCheck_ok _ 1412 4 (by decide +kernel)
theorem RankAt1416 : ∀ i, 1416 ≤ i → i < 1420 → goodRank i=true := batchCheck_ok _ 1416 4 (by decide +kernel)
theorem RankAt1420 : ∀ i, 1420 ≤ i → i < 1424 → goodRank i=true := batchCheck_ok _ 1420 4 (by decide +kernel)
theorem RankAt1424 : ∀ i, 1424 ≤ i → i < 1428 → goodRank i=true := batchCheck_ok _ 1424 4 (by decide +kernel)
theorem RankAt1428 : ∀ i, 1428 ≤ i → i < 1432 → goodRank i=true := batchCheck_ok _ 1428 4 (by decide +kernel)
theorem RankAt1432 : ∀ i, 1432 ≤ i → i < 1436 → goodRank i=true := batchCheck_ok _ 1432 4 (by decide +kernel)
theorem RankAt1436 : ∀ i, 1436 ≤ i → i < 1440 → goodRank i=true := batchCheck_ok _ 1436 4 (by decide +kernel)
theorem RankAt1440 : ∀ i, 1440 ≤ i → i < 1444 → goodRank i=true := batchCheck_ok _ 1440 4 (by decide +kernel)
theorem RankAt1444 : ∀ i, 1444 ≤ i → i < 1448 → goodRank i=true := batchCheck_ok _ 1444 4 (by decide +kernel)
theorem RankAt1448 : ∀ i, 1448 ≤ i → i < 1452 → goodRank i=true := batchCheck_ok _ 1448 4 (by decide +kernel)
theorem RankAt1452 : ∀ i, 1452 ≤ i → i < 1456 → goodRank i=true := batchCheck_ok _ 1452 4 (by decide +kernel)
theorem RankAt1456 : ∀ i, 1456 ≤ i → i < 1460 → goodRank i=true := batchCheck_ok _ 1456 4 (by decide +kernel)
theorem RankAt1460 : ∀ i, 1460 ≤ i → i < 1464 → goodRank i=true := batchCheck_ok _ 1460 4 (by decide +kernel)
theorem RankAt1464 : ∀ i, 1464 ≤ i → i < 1468 → goodRank i=true := batchCheck_ok _ 1464 4 (by decide +kernel)
theorem RankAt1468 : ∀ i, 1468 ≤ i → i < 1472 → goodRank i=true := batchCheck_ok _ 1468 4 (by decide +kernel)
theorem RankAt1408To1416 : ∀ i, 1408 ≤ i → i < 1416 → goodRank i=true := check_join RankAt1408 RankAt1412
theorem RankAt1416To1424 : ∀ i, 1416 ≤ i → i < 1424 → goodRank i=true := check_join RankAt1416 RankAt1420
theorem RankAt1408To1424 : ∀ i, 1408 ≤ i → i < 1424 → goodRank i=true := check_join RankAt1408To1416 RankAt1416To1424
theorem RankAt1424To1432 : ∀ i, 1424 ≤ i → i < 1432 → goodRank i=true := check_join RankAt1424 RankAt1428
theorem RankAt1432To1440 : ∀ i, 1432 ≤ i → i < 1440 → goodRank i=true := check_join RankAt1432 RankAt1436
theorem RankAt1424To1440 : ∀ i, 1424 ≤ i → i < 1440 → goodRank i=true := check_join RankAt1424To1432 RankAt1432To1440
theorem RankAt1408To1440 : ∀ i, 1408 ≤ i → i < 1440 → goodRank i=true := check_join RankAt1408To1424 RankAt1424To1440
theorem RankAt1440To1448 : ∀ i, 1440 ≤ i → i < 1448 → goodRank i=true := check_join RankAt1440 RankAt1444
theorem RankAt1448To1456 : ∀ i, 1448 ≤ i → i < 1456 → goodRank i=true := check_join RankAt1448 RankAt1452
theorem RankAt1440To1456 : ∀ i, 1440 ≤ i → i < 1456 → goodRank i=true := check_join RankAt1440To1448 RankAt1448To1456
theorem RankAt1456To1464 : ∀ i, 1456 ≤ i → i < 1464 → goodRank i=true := check_join RankAt1456 RankAt1460
theorem RankAt1464To1472 : ∀ i, 1464 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1464 RankAt1468
theorem RankAt1456To1472 : ∀ i, 1456 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1456To1464 RankAt1464To1472
theorem RankAt1440To1472 : ∀ i, 1440 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1440To1456 RankAt1456To1472
theorem RankAt1408To1472 : ∀ i, 1408 ≤ i → i < 1472 → goodRank i=true := check_join RankAt1408To1440 RankAt1440To1472
end FiroozCount.BaseLookups15
