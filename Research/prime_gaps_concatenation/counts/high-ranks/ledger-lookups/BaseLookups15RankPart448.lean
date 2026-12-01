import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt448 : ∀ i, 448 ≤ i → i < 452 → goodRank i=true := batchCheck_ok _ 448 4 (by decide +kernel)
theorem RankAt452 : ∀ i, 452 ≤ i → i < 456 → goodRank i=true := batchCheck_ok _ 452 4 (by decide +kernel)
theorem RankAt456 : ∀ i, 456 ≤ i → i < 460 → goodRank i=true := batchCheck_ok _ 456 4 (by decide +kernel)
theorem RankAt460 : ∀ i, 460 ≤ i → i < 464 → goodRank i=true := batchCheck_ok _ 460 4 (by decide +kernel)
theorem RankAt464 : ∀ i, 464 ≤ i → i < 468 → goodRank i=true := batchCheck_ok _ 464 4 (by decide +kernel)
theorem RankAt468 : ∀ i, 468 ≤ i → i < 472 → goodRank i=true := batchCheck_ok _ 468 4 (by decide +kernel)
theorem RankAt472 : ∀ i, 472 ≤ i → i < 476 → goodRank i=true := batchCheck_ok _ 472 4 (by decide +kernel)
theorem RankAt476 : ∀ i, 476 ≤ i → i < 480 → goodRank i=true := batchCheck_ok _ 476 4 (by decide +kernel)
theorem RankAt480 : ∀ i, 480 ≤ i → i < 484 → goodRank i=true := batchCheck_ok _ 480 4 (by decide +kernel)
theorem RankAt484 : ∀ i, 484 ≤ i → i < 488 → goodRank i=true := batchCheck_ok _ 484 4 (by decide +kernel)
theorem RankAt488 : ∀ i, 488 ≤ i → i < 492 → goodRank i=true := batchCheck_ok _ 488 4 (by decide +kernel)
theorem RankAt492 : ∀ i, 492 ≤ i → i < 496 → goodRank i=true := batchCheck_ok _ 492 4 (by decide +kernel)
theorem RankAt496 : ∀ i, 496 ≤ i → i < 500 → goodRank i=true := batchCheck_ok _ 496 4 (by decide +kernel)
theorem RankAt500 : ∀ i, 500 ≤ i → i < 504 → goodRank i=true := batchCheck_ok _ 500 4 (by decide +kernel)
theorem RankAt504 : ∀ i, 504 ≤ i → i < 508 → goodRank i=true := batchCheck_ok _ 504 4 (by decide +kernel)
theorem RankAt508 : ∀ i, 508 ≤ i → i < 512 → goodRank i=true := batchCheck_ok _ 508 4 (by decide +kernel)
theorem RankAt448To456 : ∀ i, 448 ≤ i → i < 456 → goodRank i=true := check_join RankAt448 RankAt452
theorem RankAt456To464 : ∀ i, 456 ≤ i → i < 464 → goodRank i=true := check_join RankAt456 RankAt460
theorem RankAt448To464 : ∀ i, 448 ≤ i → i < 464 → goodRank i=true := check_join RankAt448To456 RankAt456To464
theorem RankAt464To472 : ∀ i, 464 ≤ i → i < 472 → goodRank i=true := check_join RankAt464 RankAt468
theorem RankAt472To480 : ∀ i, 472 ≤ i → i < 480 → goodRank i=true := check_join RankAt472 RankAt476
theorem RankAt464To480 : ∀ i, 464 ≤ i → i < 480 → goodRank i=true := check_join RankAt464To472 RankAt472To480
theorem RankAt448To480 : ∀ i, 448 ≤ i → i < 480 → goodRank i=true := check_join RankAt448To464 RankAt464To480
theorem RankAt480To488 : ∀ i, 480 ≤ i → i < 488 → goodRank i=true := check_join RankAt480 RankAt484
theorem RankAt488To496 : ∀ i, 488 ≤ i → i < 496 → goodRank i=true := check_join RankAt488 RankAt492
theorem RankAt480To496 : ∀ i, 480 ≤ i → i < 496 → goodRank i=true := check_join RankAt480To488 RankAt488To496
theorem RankAt496To504 : ∀ i, 496 ≤ i → i < 504 → goodRank i=true := check_join RankAt496 RankAt500
theorem RankAt504To512 : ∀ i, 504 ≤ i → i < 512 → goodRank i=true := check_join RankAt504 RankAt508
theorem RankAt496To512 : ∀ i, 496 ≤ i → i < 512 → goodRank i=true := check_join RankAt496To504 RankAt504To512
theorem RankAt480To512 : ∀ i, 480 ≤ i → i < 512 → goodRank i=true := check_join RankAt480To496 RankAt496To512
theorem RankAt448To512 : ∀ i, 448 ≤ i → i < 512 → goodRank i=true := check_join RankAt448To480 RankAt480To512
end FiroozCount.BaseLookups15
