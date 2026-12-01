import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt384 : ∀ i, 384 ≤ i → i < 388 → goodRank i=true := batchCheck_ok _ 384 4 (by decide +kernel)
theorem RankAt388 : ∀ i, 388 ≤ i → i < 392 → goodRank i=true := batchCheck_ok _ 388 4 (by decide +kernel)
theorem RankAt392 : ∀ i, 392 ≤ i → i < 396 → goodRank i=true := batchCheck_ok _ 392 4 (by decide +kernel)
theorem RankAt396 : ∀ i, 396 ≤ i → i < 400 → goodRank i=true := batchCheck_ok _ 396 4 (by decide +kernel)
theorem RankAt400 : ∀ i, 400 ≤ i → i < 404 → goodRank i=true := batchCheck_ok _ 400 4 (by decide +kernel)
theorem RankAt404 : ∀ i, 404 ≤ i → i < 408 → goodRank i=true := batchCheck_ok _ 404 4 (by decide +kernel)
theorem RankAt408 : ∀ i, 408 ≤ i → i < 412 → goodRank i=true := batchCheck_ok _ 408 4 (by decide +kernel)
theorem RankAt412 : ∀ i, 412 ≤ i → i < 416 → goodRank i=true := batchCheck_ok _ 412 4 (by decide +kernel)
theorem RankAt416 : ∀ i, 416 ≤ i → i < 420 → goodRank i=true := batchCheck_ok _ 416 4 (by decide +kernel)
theorem RankAt420 : ∀ i, 420 ≤ i → i < 424 → goodRank i=true := batchCheck_ok _ 420 4 (by decide +kernel)
theorem RankAt424 : ∀ i, 424 ≤ i → i < 428 → goodRank i=true := batchCheck_ok _ 424 4 (by decide +kernel)
theorem RankAt428 : ∀ i, 428 ≤ i → i < 432 → goodRank i=true := batchCheck_ok _ 428 4 (by decide +kernel)
theorem RankAt432 : ∀ i, 432 ≤ i → i < 436 → goodRank i=true := batchCheck_ok _ 432 4 (by decide +kernel)
theorem RankAt436 : ∀ i, 436 ≤ i → i < 440 → goodRank i=true := batchCheck_ok _ 436 4 (by decide +kernel)
theorem RankAt440 : ∀ i, 440 ≤ i → i < 444 → goodRank i=true := batchCheck_ok _ 440 4 (by decide +kernel)
theorem RankAt444 : ∀ i, 444 ≤ i → i < 448 → goodRank i=true := batchCheck_ok _ 444 4 (by decide +kernel)
theorem RankAt384To392 : ∀ i, 384 ≤ i → i < 392 → goodRank i=true := check_join RankAt384 RankAt388
theorem RankAt392To400 : ∀ i, 392 ≤ i → i < 400 → goodRank i=true := check_join RankAt392 RankAt396
theorem RankAt384To400 : ∀ i, 384 ≤ i → i < 400 → goodRank i=true := check_join RankAt384To392 RankAt392To400
theorem RankAt400To408 : ∀ i, 400 ≤ i → i < 408 → goodRank i=true := check_join RankAt400 RankAt404
theorem RankAt408To416 : ∀ i, 408 ≤ i → i < 416 → goodRank i=true := check_join RankAt408 RankAt412
theorem RankAt400To416 : ∀ i, 400 ≤ i → i < 416 → goodRank i=true := check_join RankAt400To408 RankAt408To416
theorem RankAt384To416 : ∀ i, 384 ≤ i → i < 416 → goodRank i=true := check_join RankAt384To400 RankAt400To416
theorem RankAt416To424 : ∀ i, 416 ≤ i → i < 424 → goodRank i=true := check_join RankAt416 RankAt420
theorem RankAt424To432 : ∀ i, 424 ≤ i → i < 432 → goodRank i=true := check_join RankAt424 RankAt428
theorem RankAt416To432 : ∀ i, 416 ≤ i → i < 432 → goodRank i=true := check_join RankAt416To424 RankAt424To432
theorem RankAt432To440 : ∀ i, 432 ≤ i → i < 440 → goodRank i=true := check_join RankAt432 RankAt436
theorem RankAt440To448 : ∀ i, 440 ≤ i → i < 448 → goodRank i=true := check_join RankAt440 RankAt444
theorem RankAt432To448 : ∀ i, 432 ≤ i → i < 448 → goodRank i=true := check_join RankAt432To440 RankAt440To448
theorem RankAt416To448 : ∀ i, 416 ≤ i → i < 448 → goodRank i=true := check_join RankAt416To432 RankAt432To448
theorem RankAt384To448 : ∀ i, 384 ≤ i → i < 448 → goodRank i=true := check_join RankAt384To416 RankAt416To448
end FiroozCount.BaseLookups15
