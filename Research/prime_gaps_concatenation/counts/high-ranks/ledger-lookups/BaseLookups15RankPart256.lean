import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt256 : ∀ i, 256 ≤ i → i < 260 → goodRank i=true := batchCheck_ok _ 256 4 (by decide +kernel)
theorem RankAt260 : ∀ i, 260 ≤ i → i < 264 → goodRank i=true := batchCheck_ok _ 260 4 (by decide +kernel)
theorem RankAt264 : ∀ i, 264 ≤ i → i < 268 → goodRank i=true := batchCheck_ok _ 264 4 (by decide +kernel)
theorem RankAt268 : ∀ i, 268 ≤ i → i < 272 → goodRank i=true := batchCheck_ok _ 268 4 (by decide +kernel)
theorem RankAt272 : ∀ i, 272 ≤ i → i < 276 → goodRank i=true := batchCheck_ok _ 272 4 (by decide +kernel)
theorem RankAt276 : ∀ i, 276 ≤ i → i < 280 → goodRank i=true := batchCheck_ok _ 276 4 (by decide +kernel)
theorem RankAt280 : ∀ i, 280 ≤ i → i < 284 → goodRank i=true := batchCheck_ok _ 280 4 (by decide +kernel)
theorem RankAt284 : ∀ i, 284 ≤ i → i < 288 → goodRank i=true := batchCheck_ok _ 284 4 (by decide +kernel)
theorem RankAt288 : ∀ i, 288 ≤ i → i < 292 → goodRank i=true := batchCheck_ok _ 288 4 (by decide +kernel)
theorem RankAt292 : ∀ i, 292 ≤ i → i < 296 → goodRank i=true := batchCheck_ok _ 292 4 (by decide +kernel)
theorem RankAt296 : ∀ i, 296 ≤ i → i < 300 → goodRank i=true := batchCheck_ok _ 296 4 (by decide +kernel)
theorem RankAt300 : ∀ i, 300 ≤ i → i < 304 → goodRank i=true := batchCheck_ok _ 300 4 (by decide +kernel)
theorem RankAt304 : ∀ i, 304 ≤ i → i < 308 → goodRank i=true := batchCheck_ok _ 304 4 (by decide +kernel)
theorem RankAt308 : ∀ i, 308 ≤ i → i < 312 → goodRank i=true := batchCheck_ok _ 308 4 (by decide +kernel)
theorem RankAt312 : ∀ i, 312 ≤ i → i < 316 → goodRank i=true := batchCheck_ok _ 312 4 (by decide +kernel)
theorem RankAt316 : ∀ i, 316 ≤ i → i < 320 → goodRank i=true := batchCheck_ok _ 316 4 (by decide +kernel)
theorem RankAt256To264 : ∀ i, 256 ≤ i → i < 264 → goodRank i=true := check_join RankAt256 RankAt260
theorem RankAt264To272 : ∀ i, 264 ≤ i → i < 272 → goodRank i=true := check_join RankAt264 RankAt268
theorem RankAt256To272 : ∀ i, 256 ≤ i → i < 272 → goodRank i=true := check_join RankAt256To264 RankAt264To272
theorem RankAt272To280 : ∀ i, 272 ≤ i → i < 280 → goodRank i=true := check_join RankAt272 RankAt276
theorem RankAt280To288 : ∀ i, 280 ≤ i → i < 288 → goodRank i=true := check_join RankAt280 RankAt284
theorem RankAt272To288 : ∀ i, 272 ≤ i → i < 288 → goodRank i=true := check_join RankAt272To280 RankAt280To288
theorem RankAt256To288 : ∀ i, 256 ≤ i → i < 288 → goodRank i=true := check_join RankAt256To272 RankAt272To288
theorem RankAt288To296 : ∀ i, 288 ≤ i → i < 296 → goodRank i=true := check_join RankAt288 RankAt292
theorem RankAt296To304 : ∀ i, 296 ≤ i → i < 304 → goodRank i=true := check_join RankAt296 RankAt300
theorem RankAt288To304 : ∀ i, 288 ≤ i → i < 304 → goodRank i=true := check_join RankAt288To296 RankAt296To304
theorem RankAt304To312 : ∀ i, 304 ≤ i → i < 312 → goodRank i=true := check_join RankAt304 RankAt308
theorem RankAt312To320 : ∀ i, 312 ≤ i → i < 320 → goodRank i=true := check_join RankAt312 RankAt316
theorem RankAt304To320 : ∀ i, 304 ≤ i → i < 320 → goodRank i=true := check_join RankAt304To312 RankAt312To320
theorem RankAt288To320 : ∀ i, 288 ≤ i → i < 320 → goodRank i=true := check_join RankAt288To304 RankAt304To320
theorem RankAt256To320 : ∀ i, 256 ≤ i → i < 320 → goodRank i=true := check_join RankAt256To288 RankAt288To320
end FiroozCount.BaseLookups15
